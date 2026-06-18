import 'package:flutter/material.dart';
import '../enums.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String? label;
  final String? tooltip;
  final VoidCallback onTap;
  final Animation<double> animation;
  final ExpandDirection direction;
  final AnimationType animationType;
  final double offset;
  final bool enabled;
  final int? badgeCount;

  final Color? backgroundColor;
  final Color? iconColor;
  final Color? labelBackgroundColor;
  final TextStyle? labelTextStyle;
  final Color? badgeColor;
  final TextStyle? badgeTextStyle;
  final double elevation;
  final double size;
  final ShapeBorder? shape;
  final Object? heroTag;

  const ActionButton({
    super.key,
    required this.icon,
    this.label,
    this.tooltip,
    required this.onTap,
    required this.animation,
    required this.direction,
    required this.animationType,
    required this.offset,
    this.enabled = true,
    this.badgeCount,
    this.backgroundColor,
    this.iconColor,
    this.labelBackgroundColor,
    this.labelTextStyle,
    this.badgeColor,
    this.badgeTextStyle,
    this.elevation = 6.0,
    this.size = 40.0,
    this.shape,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final double value = animation.value;
        if (value == 0) return const SizedBox.shrink();

        Widget content = SizedBox(
          width: size,
          height: size,
          child: FloatingActionButton(
            heroTag: heroTag,
            onPressed: enabled ? onTap : null,
            backgroundColor: enabled
                ? (backgroundColor ?? Theme.of(context).colorScheme.secondary)
                : (backgroundColor ?? Theme.of(context).colorScheme.secondary).withOpacity(0.5),
            foregroundColor: enabled ? iconColor : (iconColor ?? Colors.white).withOpacity(0.5),
            elevation: enabled ? elevation : 0,
            shape: shape ?? const CircleBorder(),
            child: Icon(icon, size: size * 0.5),
          ),
        );

        // Apply Tooltip
        if (tooltip != null) {
          content = Tooltip(
            message: tooltip!,
            child: content,
          );
        }

        // Apply Badge
        if (badgeCount != null && badgeCount! > 0) {
          content = Stack(
            clipBehavior: Clip.none,
            children: [
              content,
              Positioned(
                right: -4,
                top: -4,
                child: _buildBadge(context),
              ),
            ],
          );
        }

        // Combine with Label
        if (label != null) {
          content = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (direction == ExpandDirection.up || direction == ExpandDirection.down) ...[
                _buildLabel(context, value),
                const SizedBox(width: 12),
              ],
              content,
              if (direction == ExpandDirection.left || direction == ExpandDirection.right) ...[
                const SizedBox(width: 12),
                _buildLabel(context, value),
              ]
            ],
          );
        }

        // Wrap with Semantics for Accessibility
        content = Semantics(
          label: label ?? tooltip ?? "Action Button",
          enabled: enabled,
          button: true,
          onTap: enabled ? onTap : null,
          child: content,
        );

        return _applyAnimation(content, value);
      },
    );
  }

  Widget _buildBadge(BuildContext context) {
    String badgeText = badgeCount! > 99 ? "99+" : badgeCount.toString();
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: badgeColor ?? Colors.red,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      child: Center(
        child: Text(
          badgeText,
          style: badgeTextStyle ?? const TextStyle(
            color: Colors.white,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, double value) {
    return Opacity(
      opacity: value.clamp(0.0, 1.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: (labelBackgroundColor ?? Colors.black87).withOpacity(enabled ? 1.0 : 0.5),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            if (enabled)
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
          ],
        ),
        child: Text(
          label!,
          style: (labelTextStyle ?? const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500))
              .copyWith(color: (labelTextStyle?.color ?? Colors.white).withOpacity(enabled ? 1.0 : 0.6)),
        ),
      ),
    );
  }

  Widget _applyAnimation(Widget child, double value) {
    Widget animatedChild = child;
    final double clampedOpacity = value.clamp(0.0, 1.0);

    if (animationType == AnimationType.fade || animationType == AnimationType.slideScale) {
      animatedChild = Opacity(opacity: clampedOpacity, child: animatedChild);
    } else if (animationType == AnimationType.slide) {
      animatedChild = Opacity(opacity: clampedOpacity, child: animatedChild);
    }

    if (animationType == AnimationType.scale || animationType == AnimationType.slideScale) {
      animatedChild = Transform.scale(scale: value, child: animatedChild);
    }

    if (animationType == AnimationType.slide || animationType == AnimationType.slideScale) {
      Offset translation;
      switch (direction) {
        case ExpandDirection.up:
          translation = Offset(0, -offset * value);
          break;
        case ExpandDirection.down:
          translation = Offset(0, offset * value);
          break;
        case ExpandDirection.left:
          translation = Offset(-offset * value, 0);
          break;
        case ExpandDirection.right:
          translation = Offset(offset * value, 0);
          break;
      }
      animatedChild = Transform.translate(offset: translation, child: animatedChild);
    } else {
      Offset finalOffset;
      switch (direction) {
        case ExpandDirection.up: finalOffset = Offset(0, -offset); break;
        case ExpandDirection.down: finalOffset = Offset(0, offset); break;
        case ExpandDirection.left: finalOffset = Offset(-offset, 0); break;
        case ExpandDirection.right: finalOffset = Offset(offset, 0); break;
      }
      animatedChild = Transform.translate(offset: finalOffset, child: animatedChild);
    }

    return animatedChild;
  }
}
