import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:library_flutter_media_scroller/src/widgets/actionbutton.dart';
import 'enums.dart';
import 'model/mediaaction.dart';

class MediaScrollerController extends ChangeNotifier {
  bool _isOpen = false;
  bool get isOpen => _isOpen;
  VoidCallback? _toggleCallback;
  VoidCallback? _openCallback;
  VoidCallback? _closeCallback;

  void open() => _openCallback?.call();
  void close() => _closeCallback?.call();
  void toggle() => _toggleCallback?.call();

  void _updateState(bool isOpen) {
    if (_isOpen == isOpen) return;
    _isOpen = isOpen;
    notifyListeners();
  }
}

class MediaScroller extends StatefulWidget {
  final List<MediaAction> actions;
  final MediaScrollerController? controller;
  final VoidCallback? onMenuOpened;
  final VoidCallback? onMenuClosed;
  final ValueChanged<bool>? onMenuToggle;
  final ExpandDirection expandDirection;
  final AnimationType animationType;
  final MediaScrollerPosition position;
  final bool closeOnActionTap;
  final Duration duration;
  final Curve curve;
  final Color? mainButtonColor;
  final Color? mainIconColor;
  final Color? actionButtonColor;
  final Color? actionIconColor;
  final Color? labelBackgroundColor;
  final TextStyle? labelTextStyle;
  final Color? badgeColor;
  final TextStyle? badgeTextStyle;
  final double elevation;
  final HapticType hapticType;
  final double spacing;
  final double mainButtonSize;
  final double actionButtonSize;
  final ShapeBorder? mainButtonShape;
  final ShapeBorder? actionButtonShape;

  const MediaScroller({
    super.key,
    required this.actions,
    this.controller,
    this.onMenuOpened,
    this.onMenuClosed,
    this.onMenuToggle,
    this.expandDirection = ExpandDirection.up,
    this.animationType = AnimationType.slideScale,
    this.position = MediaScrollerPosition.bottomRight,
    this.closeOnActionTap = true,
    this.duration = const Duration(milliseconds: 400),
    this.curve = Curves.fastOutSlowIn,
    this.mainButtonColor,
    this.mainIconColor,
    this.actionButtonColor,
    this.actionIconColor,
    this.labelBackgroundColor,
    this.labelTextStyle,
    this.badgeColor,
    this.badgeTextStyle,
    this.elevation = 6.0,
    this.hapticType = HapticType.medium,
    this.spacing = 70.0,
    this.mainButtonSize = 56.0,
    this.actionButtonSize = 40.0,
    this.mainButtonShape,
    this.actionButtonShape,
  }) : assert(actions.length > 0, 'At least one action is required.');

  @override
  State<MediaScroller> createState() => _MediaScrollerState();
}

class _MediaScrollerState extends State<MediaScroller> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    _bindController();
  }

  void _bindController() {
    if (widget.controller != null) {
      widget.controller!._toggleCallback = _toggleMenu;
      widget.controller!._openCallback = _openMenu;
      widget.controller!._closeCallback = _closeMenu;
      
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.controller!._updateState(_isOpen);
        }
      });
    }
  }

  @override
  void didUpdateWidget(MediaScroller oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _bindController();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openMenu() {
    if (!_isOpen) {
      _controller.forward();
      _isOpen = true;
      widget.onMenuOpened?.call();
      widget.onMenuToggle?.call(true);
      widget.controller?._updateState(true);
      setState(() {});
    }
  }

  void _closeMenu() {
    if (_isOpen) {
      _controller.reverse();
      _isOpen = false;
      widget.onMenuClosed?.call();
      widget.onMenuToggle?.call(false);
      widget.controller?._updateState(false);
      setState(() {});
    }
  }

  void _toggleMenu() {
    _provideHapticFeedback();
    if (_isOpen) {
      _closeMenu();
    } else {
      _openMenu();
    }
  }

  void _provideHapticFeedback() {
    switch (widget.hapticType) {
      case HapticType.light:
        HapticFeedback.lightImpact();
        break;
      case HapticType.medium:
        HapticFeedback.mediumImpact();
        break;
      case HapticType.heavy:
        HapticFeedback.heavyImpact();
        break;
      case HapticType.none:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Tap outside to close
        if (_isOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: _closeMenu,
              behavior: HitTestBehavior.translucent,
              child: Container(color: Colors.transparent),
            ),
          ),
        
        Align(
          alignment: _getAlignment(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: _buildMenuContent(),
          ),
        ),
      ],
    );
  }

  Alignment _getAlignment() {
    switch (widget.position) {
      case MediaScrollerPosition.bottomRight:
        return Alignment.bottomRight;
      case MediaScrollerPosition.bottomLeft:
        return Alignment.bottomLeft;
      case MediaScrollerPosition.topRight:
        return Alignment.topRight;
      case MediaScrollerPosition.topLeft:
        return Alignment.topLeft;
    }
  }

  Widget _buildMenuContent() {
    final List<Widget> actionButtons = [];

    for (int i = 0; i < widget.actions.length; i++) {
      final action = widget.actions[i];
      
      // Calculate staggered intervals
      final double start = (i / widget.actions.length) * 0.4;
      final double end = 1.0;
      
      final animation = CurvedAnimation(
        parent: _controller,
        curve: Interval(start, end, curve: widget.curve),
      );

      actionButtons.add(
        ActionButton(
          heroTag: action.heroTag ?? 'media_scroller_action_$i',
          icon: action.icon,
          label: action.label,
          tooltip: action.tooltip,
          enabled: action.enabled,
          badgeCount: action.badgeCount,
          onTap: () {
            if (action.enabled) {
              _provideHapticFeedback();
              action.onTap();
              if (widget.closeOnActionTap) {
                _closeMenu();
              }
            }
          },
          animation: animation,
          direction: widget.expandDirection,
          animationType: widget.animationType,
          offset: (i + 1) * widget.spacing,
          backgroundColor: action.color ?? widget.actionButtonColor,
          iconColor: action.iconColor ?? widget.actionIconColor,
          labelBackgroundColor: widget.labelBackgroundColor,
          labelTextStyle: widget.labelTextStyle,
          badgeColor: widget.badgeColor,
          badgeTextStyle: widget.badgeTextStyle,
          elevation: widget.elevation,
          size: widget.actionButtonSize,
          shape: widget.actionButtonShape,
        ),
      );
    }

    final mainButton = SizedBox(
      width: widget.mainButtonSize,
      height: widget.mainButtonSize,
      child: FloatingActionButton(
        heroTag: 'media_scroller_main_fab',
        onPressed: _toggleMenu,
        backgroundColor: widget.mainButtonColor ?? Theme.of(context).primaryColor,
        foregroundColor: widget.mainIconColor ?? Colors.white,
        elevation: widget.elevation,
        shape: widget.mainButtonShape ?? const CircleBorder(),
        child: AnimatedIcon(
          icon: AnimatedIcons.menu_close,
          progress: _expandAnimation,
          semanticLabel: _isOpen ? "Close menu" : "Open menu",
        ),
      ),
    );

    return Semantics(
      label: "Media Scroller Menu",
      container: true,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Ignore interaction with buttons when menu is closed
          IgnorePointer(
            ignoring: !_isOpen,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: actionButtons,
            ),
          ),
          mainButton,
        ],
      ),
    );
  }
}
