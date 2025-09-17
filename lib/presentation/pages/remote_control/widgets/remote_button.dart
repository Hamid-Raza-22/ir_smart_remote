import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RemoteButton extends StatefulWidget {
  final IconData? icon;
  final String? label;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final VoidCallback? onLongPressEnd;
  final Color? color;
  final double size;
  final bool isCircular;

  const RemoteButton({
    Key? key,
    this.icon,
    this.label,
    required this.onPressed,
    this.onLongPress,
    this.onLongPressEnd,
    this.color,
    this.size = 50,
    this.isCircular = false,
  }) : super(key: key);

  @override
  _RemoteButtonState createState() => _RemoteButtonState();
}

class _RemoteButtonState extends State<RemoteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
    HapticFeedback.lightImpact();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onTap: widget.onPressed,
      onLongPress: widget.onLongPress,
      onLongPressEnd: (_) => widget.onLongPressEnd?.call(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: _isPressed
                    ? (widget.color ?? Theme.of(context).primaryColor)
                    .withOpacity(0.8)
                    : (widget.color ?? Theme.of(context).primaryColor)
                    .withOpacity(0.1),
                shape: widget.isCircular ? BoxShape.circle : BoxShape.rectangle,
                borderRadius: widget.isCircular ? null : BorderRadius.circular(12),
                border: Border.all(
                  color: widget.color ?? Theme.of(context).primaryColor,
                  width: 2,
                ),
              ),
              child: Center(
                child: widget.icon != null
                    ? Icon(
                  widget.icon,
                  size: widget.size * 0.5,
                  color: _isPressed
                      ? Colors.white
                      : (widget.color ?? Theme.of(context).primaryColor),
                )
                    : Text(
                  widget.label ?? '',
                  style: TextStyle(
                    fontSize: widget.size * 0.3,
                    fontWeight: FontWeight.bold,
                    color: _isPressed
                        ? Colors.white
                        : (widget.color ?? Theme.of(context).primaryColor),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}// TODO Implement this library.