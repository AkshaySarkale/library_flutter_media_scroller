import 'package:flutter/material.dart';

class MediaAction {
  final IconData icon;
  final VoidCallback onTap;
  final String? label;
  final Color? color;
  final Color? iconColor;
  final bool enabled;
  final int? badgeCount;
  final String? tooltip;
  final Object? heroTag;

  const MediaAction({
    required this.icon,
    required this.onTap,
    this.label,
    this.color,
    this.iconColor,
    this.enabled = true,
    this.badgeCount,
    this.tooltip,
    this.heroTag,
  });
}
