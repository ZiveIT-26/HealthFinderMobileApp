import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../features/ai_chat/data/chat_cache_repository.dart';
import '../../features/ai_chat/data/models/chat_cache.dart';
import 'chat_api.dart';
import 'chat_errors.dart';
import 'chat_models.dart';

class Message {
  final bool isUser;
  String text;
  List<Doctor> doctors;

  /// Shown when the reply failed ([chatErrorText]); null if it did not.
  String? error;

  /// Set when the assistant asked where to search during this reply.
  LocationRequest? locationRequest;

  /// Local ids of [doctors] in the chat cache, in the same order, once the
  /// reply is saved; the clinic details page opens by them. Null until then
  /// (the reply is still streaming, or nothing is saved when signed out).
  List<String>? clinicIds;
  Message({required this.isUser, this.text = '', this.doctors = const []});

  factory Message.fromHistory(HistoryMessage history) => Message(
        isUser: history.isUser,
        text: history.content,
        doctors: history.doctors,
      );

  factory Message.fromCached(ChatMessage cached) {
    final doctors = cached.clinics
        .map(
          (clinic) => Doctor.fromJson({
            'name': clinic.name,
            'speciality': clinic.speciality,
            'address': clinic.address,
            'url': clinic.url,
            'phone': clinic.phone,
            'email': clinic.email,
            'additionalInfo': clinic.additionalInfo,
          }),
        )
        .toList();
    return Message(
      isUser: cached.role == MessageRole.user,
      text: cached.text,
      doctors: doctors,
    )..clinicIds = [
        for (final clinic in cached.clinics)
          if (clinic.id != null) clinic.id!,
      ];
  }
}

enum LocationRequestStatus {
  /// Waiting for the user's choice.
  pending,

  /// The choice is being read (GPS) or sent.
  sending,
  shared,
  declined,

  /// The server stopped waiting: timed out, or the reply has ended.
  expired,
}

/// The assistant's question "where should I search?" inside a reply.
class LocationRequest {
  LocationRequest({
    required this.requestId,
    this.reason,
    required this.textOffset,
    required this.remember,
    this.change = false,
  });

  final String requestId;
  final String? reason;

  /// "Remember for this chat" on the card: the choice then answers the next
  /// searches of this chat without asking.
  bool remember;

  /// The user asked to search somewhere else (see [LocationRequestEvent.change]).
  final bool change;

  /// Answered with the choice remembered for this chat, without the card.
  bool automatic = false;

  /// Length of the reply text when the question came: the text before it is
  /// shown above the card, the text after the answer below it.
  final int textOffset;
  LocationRequestStatus status = LocationRequestStatus.pending;

  /// What was shared, for the line that replaces the question.
  SharedLocationSource? sharedSource;

  /// Shown to the user only, e.g. the home address with the street.
  String? sharedLabel;

  bool get isOpen =>
      status == LocationRequestStatus.pending ||
      status == LocationRequestStatus.sending;
}

class ChatController extends ChangeNotifier {
  ChatController(this._api);
  final ChatApi _api;

  final List<Message> messages = [];
  String? _sessionId; // remembered for follow-up messages
  bool loading = false;
  StreamSubscription<ChatEvent>? _sub;

  /// Where to search for the rest of this chat, or null to ask each time.
  /// The server asks again for every reply; with a remembered choice the
  /// app answers by itself, with a fresh position. Cleared by [clear].
  LocationChoice? rememberedLocation;

  /// Initial state of "Remember for this chat" on a new card (a setting).
  bool rememberByDefault = true;

  /// Local copy of the chat, for offline reading and the clinic details
  /// page. Set by the chat screen when signed in; null saves nothing.
  ChatCacheRepository? cache;

  /// Refreshes the server list in the local cache. The history drawer keeps
  /// showing cached chats if the network is unavailable.
  Future<void> refreshSessions() async {
    try {
      final sessions = await _api.fetchSessions();
      final cache = this.cache;
      if (cache != null) {
        await cache.saveChatList([
          for (final session in sessions)
            (
              sessionId: session.id,
              title: session.title,
              createdAt: session.createdAt,
            ),
        ]);
      }
    } catch (error) {
      debugPrint('Could not refresh chat history: $error');
    }
  }

  /// Opens a saved chat, preferring the server history and falling back to
  /// the local copy when offline.
  Future<void> openSession(Chat saved) async {
    final token = ++_operationToken;
    await _sub?.cancel();
    if (token != _operationToken) return;
    _sub = null;
    loading = true;
    _sessionId = saved.sessionId;
    rememberedLocation = null;
    messages.clear();

    final cache = this.cache;
    var hasCachedHistory = false;
    if (cache != null && saved.historyLoaded) {
      try {
        await _saving;
        final cached = await cache.watchMessages(saved.id).first;
        if (token != _operationToken) return;
        messages.addAll(cached.map(Message.fromCached));
        hasCachedHistory = true;
      } catch (error) {
        debugPrint('Could not read cached chat history: $error');
      }
    }
    notifyListeners();

    try {
      final history = await _api.fetchHistory(saved.sessionId);
      if (token != _operationToken) return;

      messages
        ..clear()
        ..addAll(history.map(Message.fromHistory));

      if (cache != null) {
        try {
          await cache.replaceHistory(
            saved.sessionId,
            history
                .map(
                  (message) => ChatMessage(
                    role: message.isUser
                        ? MessageRole.user
                        : MessageRole.assistant,
                    text: message.content,
                    clinics: message.doctors.map(cachedClinicOf).toList(),
                  ),
                )
                .toList(),
          );
          final cached = await cache.watchMessages(saved.id).first;
          if (token != _operationToken) return;
          messages
            ..clear()
            ..addAll(cached.map(Message.fromCached));
        } catch (error) {
          debugPrint('Could not cache chat history: $error');
        }
      }
    } catch (error, stackTrace) {
      debugPrint('Could not load chat history: $error');
      if (!hasCachedHistory) {
        loading = false;
        notifyListeners();
        Error.throwWithStackTrace(error, stackTrace);
      }
    }

    loading = false;
    notifyListeners();
  }

  /// The last cache write; the next one waits for it, so the messages are
  /// stored in their order.
  Future<void> _saving = Future.value();
  bool _disposed = false;
  int _operationToken = 0;

  /// Answers [request] with the remembered [choice] (reads the position,
  /// the home address). Set by the chat screen; without it the card is shown.
  Future<void> Function(LocationRequest request, LocationChoice choice)?
      answerRemembered;

  /// The user's compact profile for the assistant, read before every message
  /// so it is always current; null sends none. Set by the chat screen, which
  /// checks the consent. A failure sends the message without the profile.
  Future<String?> Function()? userProfile;

  Future<void> send(String prompt, {double? lat, double? lon}) async {
    final token = ++_operationToken;
    await _sub?.cancel();
    if (token != _operationToken) return;

    messages.add(Message(isUser: true, text: prompt));
    final reply = Message(isUser: false); // filled in as tokens arrive
    messages.add(reply);
    loading = true;
    notifyListeners(); // tells the UI to redraw

    try {
      final start = await _api.startChat(
        prompt,
        sessionId: _sessionId,
        lat: lat,
        lon: lon,
        userProfileCompact: await _readUserProfile(),
      );
      if (token != _operationToken) return;
      final sessionId = start.sessionId;
      if (_sessionId != sessionId) _save((cache) => cache.startChat(sessionId));
      _sessionId = sessionId;
      _save(
        (cache) => cache.appendMessage(
          sessionId,
          ChatMessage(role: MessageRole.user, text: prompt),
        ),
      );

      _sub = _api.stream(start.streamId).listen(
        (event) {
          if (token != _operationToken) return;
          switch (event) {
            case TokenEvent(:final text):
              reply.text += text;
            case DoctorsEvent(:final doctors):
              reply.doctors = doctors;
            case ErrorEvent(:final message):
              _fail(reply, ChatStreamError(message));
            case LocationRequestEvent(
                :final requestId,
                :final reason,
                :final change,
              ):
              final request = reply.locationRequest = LocationRequest(
                requestId: requestId,
                reason: reason,
                textOffset: reply.text.length,
                remember: rememberedLocation != null || rememberByDefault,
                change: change,
              );
              final choice = rememberedLocation;
              final answer = answerRemembered;
              if (!change && choice != null && answer != null) {
                request.automatic = true;
                unawaited(answer(request, choice));
              }
            case HeartbeatEvent():
              return; // nothing to redraw
          }
          notifyListeners();
        },
        onError: (Object e) {
          if (token != _operationToken) return;
          _fail(reply, e);
          _expireLocationRequest(reply);
          loading = false;
          notifyListeners();
        },
        onDone: () {
          if (token != _operationToken) return;
          _expireLocationRequest(reply);
          loading = false;
          notifyListeners();
          // A failed reply is not stored; the next history load fixes it.
          if (reply.error == null) _saveReply(sessionId, reply);
        },
      );
    } catch (e) {
      if (token != _operationToken) return;
      _fail(reply, e);
      loading = false;
      notifyListeners();
    }
  }

  Future<String?> _readUserProfile() async {
    final read = userProfile;
    if (read == null) return null;
    try {
      return await read();
    } catch (error) {
      debugPrint('Could not read the user profile: $error');
      return null;
    }
  }

  /// Runs [write] on the cache after the previous write. A failed write is
  /// logged and does not affect the chat. Null when nothing was written.
  Future<T?> _save<T>(Future<T> Function(ChatCacheRepository cache) write) {
    final cache = this.cache;
    if (cache == null) return Future.value();
    final result = _saving.then((_) => write(cache)).then<T?>(
      (value) => value,
      onError: (Object error) {
        debugPrint('Could not save the chat: $error');
        return null;
      },
    );
    _saving = result;
    return result;
  }

  /// Stores the finished [reply] with its doctors, then gives the doctor
  /// cards their clinic ids.
  Future<void> _saveReply(String sessionId, Message reply) async {
    if (reply.text.isEmpty && reply.doctors.isEmpty) return;
    final doctors = reply.doctors;
    final ids = await _save(
      (cache) => cache.appendMessage(
        sessionId,
        ChatMessage(
          role: MessageRole.assistant,
          text: reply.text,
          clinics: [for (final doctor in doctors) cachedClinicOf(doctor)],
        ),
      ),
    );
    if (ids == null || ids.length != doctors.length || _disposed) return;
    reply.clinicIds = ids;
    notifyListeners();
  }

  /// Shows a readable error under [reply]; the details go to the debug log.
  void _fail(Message reply, Object error) {
    debugPrint('Chat request failed: $error');
    reply.error = chatErrorText;
  }

  /// Asks the last question again after its reply failed.
  Future<void> retry() async {
    if (loading || messages.length < 2) return;
    final failed = messages.last;
    final question = messages[messages.length - 2];
    if (failed.isUser || failed.error == null || !question.isUser) return;

    messages.removeRange(messages.length - 2, messages.length);
    await send(question.text);
  }

  /// Marks [request] as being handled (e.g. while the GPS is read), so the
  /// card cannot be tapped twice. Returns false if it is no longer open.
  bool beginLocationAnswer(LocationRequest request) {
    if (request.status != LocationRequestStatus.pending) return false;
    request.status = LocationRequestStatus.sending;
    notifyListeners();
    return true;
  }

  /// Gives the card back to the user, e.g. after the permission was denied.
  void cancelLocationAnswer(LocationRequest request) {
    if (request.status != LocationRequestStatus.sending) return;
    request.status = LocationRequestStatus.pending;
    // An automatic answer that failed: the user chooses on the card.
    request.automatic = false;
    notifyListeners();
  }

  /// "Remember for this chat" on the card of [request].
  void setRemember(LocationRequest request, bool value) {
    request.remember = value;
    notifyListeners();
  }

  /// Changes the choice for the next searches of this chat (null: ask).
  void setRememberedLocation(LocationChoice? choice) {
    rememberedLocation = choice;
    notifyListeners();
  }

  /// Sends the user's choice for [request]; the reply then continues.
  /// [shownLabel] is what the card shows afterwards, on this device only.
  /// [choice] is what the user picked, remembered when [LocationRequest.remember]
  /// is on; it can differ from [answer] (the current position was not
  /// available, so the home address was sent).
  ///
  /// Returns false when the server no longer waits for it. Other errors
  /// (no connection) are rethrown and the card can be used again.
  Future<bool> answerLocation(
    LocationRequest request,
    LocationAnswer answer, {
    String? shownLabel,
    LocationChoice? choice,
  }) async {
    if (!request.isOpen) return false;
    request.status = LocationRequestStatus.sending;
    notifyListeners();

    try {
      await _api.answerLocation(request.requestId, answer);
    } on LocationRequestExpired {
      request.status = LocationRequestStatus.expired;
      notifyListeners();
      return false;
    } catch (_) {
      request.status = LocationRequestStatus.pending;
      notifyListeners();
      rethrow;
    }

    switch (answer) {
      case LocationShared(:final source):
        request.status = LocationRequestStatus.shared;
        request.sharedSource = source;
        request.sharedLabel = shownLabel;
      case LocationDeclined():
        request.status = LocationRequestStatus.declined;
    }
    final picked = choice ??
        switch (answer) {
          LocationShared(source: SharedLocationSource.current) =>
            LocationChoice.current,
          LocationShared(source: SharedLocationSource.home) =>
            LocationChoice.home,
          LocationDeclined() => LocationChoice.none,
        };
    rememberedLocation = request.remember ? picked : null;
    notifyListeners();
    return true;
  }

  void _expireLocationRequest(Message reply) {
    final request = reply.locationRequest;
    if (request != null && request.isOpen) {
      request.status = LocationRequestStatus.expired;
    }
  }

  void clear() {
    _operationToken++;
    _sub?.cancel();
    _sub = null;
    messages.clear();
    // A new chat is a new server session: its location is asked again.
    _sessionId = null;
    rememberedLocation = null;
    loading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _sub?.cancel();
    super.dispose();
  }
}

/// What the cache keeps of a doctor from the chat stream.
CachedClinic cachedClinicOf(Doctor doctor) => CachedClinic(
      name: doctor.name,
      speciality: doctor.speciality,
      address: doctor.address,
      url: doctor.url,
      phone: doctor.phone,
      email: doctor.email,
      additionalInfo: doctor.additionalInfo,
    );