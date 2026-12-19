import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Chat message. User messages are green on the right; AI messages white on the left.
class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.isMe, this.text, this.child});

  final bool isMe;
  final String? text;
  final Widget? child; // e.g. text + a product suggestion card

  @override
  Widget build(BuildContext context) {
    const r = Radius.circular(22);
    const tail = Radius.circular(6);
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        child: Container(
          padding: child != null
              ? const EdgeInsets.all(12)
              : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isMe ? context.colors.primary : context.colors.surface,
            borderRadius: BorderRadius.only(
              topLeft: r,
              topRight: r,
              bottomLeft: isMe ? r : tail,
              bottomRight: isMe ? tail : r,
            ),
          ),
          child:
              child ??
              Text(
                text ?? '',
                style: context.text.body.copyWith(
                  color: isMe ? context.colors.onPrimary : context.colors.text,
                ),
              ),
        ),
      ),
    );
  }
}

/// Outlined quick-reply chip under AI messages.
class SuggestionChip extends StatelessWidget {
  const SuggestionChip({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        minimumSize: const Size(0, 40),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        side: BorderSide(color: context.colors.border),
        textStyle: context.text.labelMuted,
        foregroundColor: context.colors.text,
      ),
      child: Text(label),
    );
  }
}
