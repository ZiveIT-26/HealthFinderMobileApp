import 'dart:async';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/auth/auth_controller.dart';
import '../../../core/data/repositories.dart';
import '../../../core/location/location_service.dart';
import '../../../core/location/show_location_problem.dart';
import '../../../core/network/chat_api.dart';
import '../../../core/network/chat_controller.dart';
import '../../../core/network/chat_models.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/storage/consent.dart';
import '../../../core/storage/settings_scope.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../medical_card/data/user_profile_compact.dart';
import '../../../l10n/app_localizations.dart';
import '../../profile/data/models/personal_info.dart';
import '../../profile/presentation/widgets/settings_controls.dart';
import '../data/models/chat_cache.dart';
import '../models/chat_prompt_request.dart';
import '../widgets/voice_input_contoller.dart';

/// Everything the AI chat screen does, without its layout: sending,
/// voice input, the assistant's location question, the location line of
/// the header. Shared by the standard and the granny variant, which differ
/// only in `build` (docs/granny-mode.md: no copied logic).
///
/// In React terms this is a custom hook: the state lives in the screen's
/// `State`, the screen reads [chat], [voice], [input] and [home] and calls
/// the methods below.
mixin AiChatScreenLogic<T extends StatefulWidget> on State<T> {
  late final ChatController chat;

  /// Scroll of the message list; follows the streamed tokens.
  final scroll = ScrollController();

  /// Text field of the composer. The screen owns it so that voice input can
  /// write into it.
  final input = TextEditingController();

  /// Dictation with the phone's built-in speech recognition.
  final voice = VoiceInputController(
    // localeId: 'en_US', // set it if the app isn't English-only
    // onDeviceOnly: true, // keep audio on the phone (see notes in chat)
  );

  /// Answers the assistant's "where should I search?".
  final _location = const LocationService();

  /// The saved home address, the fallback when the current position is not
  /// available. Kept up to date while the chat is open.
  FallbackLocation? home;
  StreamSubscription<PersonalInfo>? _homeSub;

  /// Set in [didChangeDependencies]; read when a message is sent.
  Repositories? _repositories;

  /// A question sent from Home with the route (`ChatPromptRequest`); the
  /// screen passes its widget's value. Sent once per request.
  ChatPromptRequest? get initialPrompt;
  ChatPromptRequest? _sentPrompt;

  @override
  void initState() {
    super.initState();
    chat = ChatController(
      ChatApi(
        dotenv.get('BACKEND_URL'),
        clientFactory: authController.createClient,
      ),
    );
    chat.addListener(_scrollToBottom);
    chat.answerRemembered = _answerRemembered;
    chat.userProfile = _userProfile;
    _sendInitialPrompt();
  }

  @override
  void didUpdateWidget(covariant T oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The chat tab is kept alive: a new question from Home arrives here.
    _sendInitialPrompt();
  }

  /// Sends [initialPrompt] after the first frame, once per request (each
  /// request is a new object, so the same question can be sent again).
  void _sendInitialPrompt() {
    final request = initialPrompt;
    if (request == null || identical(request, _sentPrompt)) return;
    _sentPrompt = request;
    final prompt = request.prompt.trim();
    if (prompt.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      newChat();
      send(prompt);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Settings → Privacy: the initial state of "Remember for this chat".
    chat.rememberByDefault = SettingsScope.of(context).chatLocationRemember;
    final repositories = _repositories = RepositoriesScope.of(context);
    // Saves the chat for offline reading and the clinic details page.
    chat.cache = repositories.currentUser.isSignedIn
        ? repositories.chatCache
        : null;
    if (_homeSub == null && repositories.currentUser.isSignedIn) {
      _homeSub = repositories.personalInfo.watch().listen(
        (info) => setState(() => home = info.fallbackLocation),
      );
    }
  }

  @override
  void dispose() {
    _homeSub?.cancel();
    chat.removeListener(_scrollToBottom);
    chat.dispose();
    voice.dispose();
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  /// Runs on every notifyListeners(), so the view follows streaming tokens.
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scroll.hasClients) return;
      scroll.jumpTo(scroll.position.maxScrollExtent);
    });
  }

  /// The compact profile from the personal info and the medical card, sent
  /// with every message. Only when signed in and with the "Share medical
  /// card with AI" consent (Settings → Privacy, needs the chat consent too).
  Future<String?> _userProfile() async {
    final repositories = _repositories;
    if (repositories == null || !repositories.currentUser.isSignedIn) {
      return null;
    }
    final consents = repositories.consents;
    if (!await consents.isValid(ConsentType.aiChat) ||
        !await consents.isValid(ConsentType.aiContext)) {
      return null;
    }
    return buildUserProfileCompact(
      info: await repositories.personalInfo.get(),
      medical: await repositories.medicalCard.get(),
      today: DateTime.now(),
    );
  }

  void send(String text) {
    // A suggestion can be tapped while recording.
    if (voice.isListening) voice.stop();
    chat.send(text);
  }

  void newChat() {
    if (voice.isListening) voice.stop();
    chat.clear();
  }

  /// Null when there is nothing to clear or a reply is streaming: the
  /// "New chat" button is disabled then.
  VoidCallback? get newChatOrNull =>
      chat.messages.isEmpty || chat.loading ? null : newChat;

  /// Saved chats, newest first, for the history.
  Stream<List<Chat>> get savedChats =>
      RepositoriesScope.of(context).chatCache.watchChats();

  void refreshChatHistory() {
    unawaited(chat.refreshSessions());
  }

  void openChat(Chat saved) {
    unawaited(_openChat(saved));
  }

  Future<void> _openChat(Chat saved) async {
    try {
      await chat.openSession(saved);
    } catch (error) {
      debugPrint('Could not open chat: $error');
      if (!mounted) return;
      showAppSnackBar(context, AppLocalizations.of(context).errorGeneric);
    }
  }

  Future<void> toggleVoice() async {
    final ok = await voice.toggle(input);
    if (ok || !mounted) return;

    showAppSnackBar(
      context,
      AppLocalizations.of(context).chatVoiceUnavailable,
    );
  }

  // ---------------------------------------------------------------------------
  // Location question of the assistant
  // ---------------------------------------------------------------------------

  /// "Use my current location". Without permission or GPS, the home address
  /// is used instead when one is saved (the fallback).
  Future<void> shareCurrentLocation(LocationRequest request) async {
    if (!chat.beginLocationAnswer(request)) return;

    final result = await _location.currentPosition();
    if (!mounted) return;

    switch (result) {
      case PositionFound(:final latitude, :final longitude):
        final names = await _location.placeNames(latitude, longitude);
        await _answerLocation(
          request,
          LocationShared(
            source: SharedLocationSource.current,
            latitude: latitude,
            longitude: longitude,
            area: names?.area,
          ),
          shownLabel: names?.area,
        );
      case PositionFailed(:final problem):
        final home = this.home;
        if (home == null) {
          chat.cancelLocationAnswer(request);
          showLocationProblem(context, problem, _location);
          return;
        }
        showLocationProblem(
          context,
          problem,
          _location,
          extra: AppLocalizations.of(context).chatHomeUsedInstead,
        );
        // Remembered as "current": the next search tries the position again.
        await _shareHome(request, home, choice: LocationChoice.current);
    }
  }

  /// "Home · …": the saved home address.
  void shareHome(LocationRequest request) {
    final home = this.home;
    if (home == null) return;
    if (chat.beginLocationAnswer(request)) _shareHome(request, home);
  }

  Future<void> _shareHome(
    LocationRequest request,
    FallbackLocation home, {
    LocationChoice choice = LocationChoice.home,
  }) async {
    // Only the town goes to the assistant, not the saved street address.
    final names = await _location.placeNames(home.latitude, home.longitude);
    if (!mounted) return;
    await _answerLocation(
      request,
      LocationShared(
        source: SharedLocationSource.home,
        latitude: home.latitude,
        longitude: home.longitude,
        area: names?.area,
      ),
      shownLabel: home.label,
      choice: choice,
    );
  }

  /// No home address yet: set it on the map, then share it right away.
  Future<void> setHomeAndShare(LocationRequest request) async {
    final home = await context.push<FallbackLocation>(AppRoutes.homeLocation);
    if (home == null || !mounted || !request.isOpen) return;
    if (!chat.beginLocationAnswer(request)) return;
    await _shareHome(request, home);
  }

  Future<void> declineLocation(LocationRequest request) =>
      _answerLocation(request, const LocationDeclined());

  /// A choice remembered for this chat answers the next request by itself,
  /// with a fresh position or the current home address.
  Future<void> _answerRemembered(
    LocationRequest request,
    LocationChoice choice,
  ) async {
    switch (choice) {
      case LocationChoice.current:
        await shareCurrentLocation(request);
      case LocationChoice.home:
        final home = this.home;
        if (home == null) {
          // The home address was removed meanwhile: ask on the card.
          request.automatic = false;
          chat.setRememberedLocation(null);
          return;
        }
        if (chat.beginLocationAnswer(request)) await _shareHome(request, home);
      case LocationChoice.none:
        await declineLocation(request);
    }
  }

  /// The header's subtitle: where the assistant searches in this chat. Null
  /// (title only) until the user first answered the location question.
  String? locationSubtitle() {
    final l10n = AppLocalizations.of(context);
    final requests = chat.messages
        .map((m) => m.locationRequest)
        .whereType<LocationRequest>();
    switch (chat.rememberedLocation) {
      case null:
        final answered = requests.any(
          (r) =>
              r.status == LocationRequestStatus.shared ||
              r.status == LocationRequestStatus.declined,
        );
        return answered ? l10n.chatLocationAskEachTime : null;
      case LocationChoice.current:
        // The town of the latest position, when one was read.
        final town = requests
            .where(
              (r) =>
                  r.status == LocationRequestStatus.shared &&
                  r.sharedSource == SharedLocationSource.current,
            )
            .map((r) => r.sharedLabel)
            .lastOrNull;
        return [l10n.chatLocationCurrent, ?town].join(' · ');
      case LocationChoice.home:
        // The street would not fit; the card and the sheet show it.
        return l10n.chatLocationNearHome;
      case LocationChoice.none:
        return l10n.chatLocationNone;
    }
  }

  /// The header's location line: where to search for the rest of the chat.
  Future<void> changeRememberedLocation() async {
    final l10n = AppLocalizations.of(context);
    final home = this.home;
    final picked = await showOptionsSheet<LocationChoice?>(
      context: context,
      title: l10n.chatLocationSheetTitle,
      options: [
        SheetOption(LocationChoice.current, l10n.chatLocationMyCurrent),
        if (home != null)
          SheetOption(LocationChoice.home, l10n.chatLocationHomeOption(home.label)),
        SheetOption(LocationChoice.none, l10n.chatLocationNone),
        SheetOption(null, l10n.chatLocationAskMe),
      ],
      selected: chat.rememberedLocation,
      note: l10n.chatLocationSheetNote,
    );
    if (picked != null) chat.setRememberedLocation(picked.value);
  }

  Future<void> _answerLocation(
    LocationRequest request,
    LocationAnswer answer, {
    String? shownLabel,
    LocationChoice? choice,
  }) async {
    try {
      await chat.answerLocation(
        request,
        answer,
        shownLabel: shownLabel,
        choice: choice,
      );
    } catch (error) {
      debugPrint('Could not send the location answer: $error');
      if (!mounted) return;
      showAppSnackBar(context, AppLocalizations.of(context).errorGeneric);
    }
  }
}
