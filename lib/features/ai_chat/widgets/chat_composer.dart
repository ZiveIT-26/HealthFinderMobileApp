import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/design_scale.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../l10n/app_localizations.dart';

class ChatComposer extends StatefulWidget {
  const ChatComposer({
    super.key,
    required this.onSend,
    this.controller,
    this.focusNode,
    this.enabled = true,
    this.hintText,
    this.listeningHintText,
    this.minLines = 1,
    this.maxLines = 5,
    this.leading,
    this.onVoiceTap,
    this.isListening = false,
    this.padding = const EdgeInsets.fromLTRB(
      AppSpacing.screen,
      AppSpacing.s,
      AppSpacing.screen,
      AppSpacing.m,
    ),
  });

  final ValueChanged<String> onSend;
  final TextEditingController? controller;
  final FocusNode? focusNode;

  /// Set to false while waiting for a response, for example.
  final bool enabled;

  /// Defaults to the localized "Type your health question...".
  final String? hintText;

  /// Hint shown while [isListening] is true.
  final String? listeningHintText;

  final int minLines;
  final int maxLines;
  final Widget? leading;
  final VoidCallback? onVoiceTap;
  final bool isListening;
  final EdgeInsetsGeometry padding;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  static const _buttonSize = 36.0;
  static const _fieldRadius = AppRadius.field;

  late final bool _ownsController = widget.controller == null;
  late final bool _ownsFocusNode = widget.focusNode == null;
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();
  late final FocusNode _focusNode = widget.focusNode ?? FocusNode();

  @override
  void dispose() {
    if (_ownsController) _controller.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty || !widget.enabled) return;

    widget.onSend(text);
    _controller.clear();
    _focusNode.requestFocus(); // keep the keyboard open
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: widget.padding,
      child: ListenableBuilder(
        listenable: _focusNode,
        builder: (context, child) {
          final focused = _focusNode.hasFocus;
          // White field with an outline, darker on focus (as Figma
          // "Input / Field"): 46 high, 5 px around the 36 px buttons.
          return AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: FieldStyle.actionPadding,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(_fieldRadius),
            ),
            // Outline painted on top, so its width never shifts the layout.
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_fieldRadius),
              border: Border.all(
                width: focused ? 2 : 1.5,
                color: focused ? AppColors.actionPurple : AppColors.fieldBorder,
              ),
            ),
            child: child,
          );
        },
        child: Row(
          // Buttons stay at the bottom while the text grows to several lines.
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: AppSpacing.xxs,
          children: [
            if (widget.leading != null) widget.leading!,
            Expanded(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: _buttonSize),
                // Typed text keeps its real size, like the messages.
                child: UnscaledText(
                  child: Focus(
                    onKeyEvent: (_, event) {
                      if (event is KeyDownEvent &&
                          (event.logicalKey == LogicalKeyboardKey.enter ||
                              event.logicalKey ==
                                  LogicalKeyboardKey.numpadEnter)) {
                        if (HardwareKeyboard.instance.isShiftPressed) {
                          return KeyEventResult.ignored;
                        }
                        _submit();
                        return KeyEventResult.handled;
                      }
                      return KeyEventResult.ignored;
                    },
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      enabled: widget.enabled,
                      minLines: widget.minLines,
                      maxLines: widget.maxLines,
                      keyboardType: TextInputType.multiline,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _submit(),
                      textCapitalization: TextCapitalization.sentences,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: AppColors.actionPurple,
                      style: AppTextStyles.body.copyWith(color: AppColors.ink),
                      decoration: InputDecoration(
                        hintText: widget.isListening
                            ? (widget.listeningHintText ??
                                  l10n.chatComposerListening)
                            : (widget.hintText ?? l10n.chatComposerHint),
                        hintStyle: AppTextStyles.body.copyWith(
                          color: AppColors.secondaryText.withValues(
                            alpha: 0.75,
                          ),
                        ),
                        // The box around paints the field; the input itself stays
                        // fully transparent in every state (the app theme fills
                        // fields white).
                        filled: false,
                        fillColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        isDense: true,
                        // One 20 px line + 8 + 8 = the 36 px button height.
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.s,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Send button (always visible, enabled only when there is text).
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _controller,
              builder: (context, value, _) {
                final hasText = value.text.trim().isNotEmpty;
                return _ActionButton(
                  icon: const AppIcon(AppIcons.send),
                  tooltip: l10n.commonSend,
                  style: _ActionStyle.primary,
                  onTap: widget.enabled && hasText ? _submit : null,
                );
              },
            ),
            // Voice button (white; solid purple with stop icon while recording).
            if (widget.onVoiceTap != null)
              _ActionButton(
                icon: widget.isListening
                    ? const Icon(Icons.stop_rounded)
                    : const AppIcon(AppIcons.mic),
                tooltip: widget.isListening
                    ? l10n.chatComposerStopRecording
                    : l10n.chatComposerVoiceInput,
                style: widget.isListening
                    ? _ActionStyle.primary
                    : _ActionStyle.secondary,
                onTap: widget.enabled ? widget.onVoiceTap : null,
              ),
          ],
        ),
      ),
    );
  }
}

enum _ActionStyle { primary, secondary }

/// Square icon button on the right side of the composer.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    required this.style,
  });

  /// [Icon] or AppIcon; color and size come from the button.
  final Widget icon;
  final String tooltip;
  final VoidCallback? onTap;
  final _ActionStyle style;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.control);
    final isPrimary = style == _ActionStyle.primary;
    // Soft purple, not white: the field itself is white now (same as the
    // Home voice button).
    final background = isPrimary
        ? AppColors.actionPurple
        : AppColors.purpleSoft;
    final foreground = isPrimary
        ? AppColors.textOnAction
        : AppColors.actionPurple;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      opacity: onTap != null ? 1 : 0.5,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: background,
          borderRadius: radius,
          child: InkWell(
            borderRadius: radius,
            splashColor: isPrimary
                ? AppColors.actionPurplePressed
                : AppColors.actionPurple.withValues(alpha: 0.12),
            onTap: onTap,
            child: SizedBox.square(
              dimension: 36,
              child: IconTheme(
                data: IconThemeData(size: 20, color: foreground),
                child: icon,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
