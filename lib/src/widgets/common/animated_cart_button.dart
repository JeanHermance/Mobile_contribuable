import 'package:flutter/material.dart';

class AnimatedBadgeButton extends StatefulWidget {
  final IconData icon;
  final int badgeCount;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? badgeColor;
  final double iconSize;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Duration animationDuration;
  final Duration badgeAnimationDuration;
  final Curve animationCurve;
  final Curve badgeAnimationCurve;

  const AnimatedBadgeButton({
    super.key,
    required this.icon,
    this.badgeCount = 0,
    this.onPressed,
    this.backgroundColor,
    this.iconColor = Colors.white,
    this.badgeColor,
    this.iconSize = 28.0,
    this.padding = const EdgeInsets.all(12),
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.animationDuration = const Duration(milliseconds: 200),
    this.badgeAnimationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
    this.badgeAnimationCurve = Curves.elasticOut,
  });

  @override
  State<AnimatedBadgeButton> createState() => _AnimatedBadgeButtonState();
}

class _AnimatedBadgeButtonState extends State<AnimatedBadgeButton>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handlePress() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    
    if (widget.onPressed != null) {
      widget.onPressed!();
    }
  }

  Color get _defaultBackgroundColor => widget.backgroundColor ?? Colors.white;
  
  Color get _defaultBadgeColor => widget.badgeColor ?? const Color(0xFFE74C3C);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _defaultBackgroundColor.withOpacity(0.25),
                  _defaultBackgroundColor.withOpacity(0.15),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: widget.borderRadius,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: widget.borderRadius,
                onTap: _handlePress,
                child: Padding(
                  padding: widget.padding!,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        widget.icon,
                        color: widget.iconColor,
                        size: widget.iconSize,
                      ),
                      // Badge avec animation
                      if (widget.badgeCount > 0)
                        Positioned(
                          right: -6,
                          top: -6,
                          child: AnimatedContainer(
                            duration: widget.badgeAnimationDuration,
                            curve: widget.badgeAnimationCurve,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  _defaultBadgeColor,
                                  _defaultBadgeColor.withOpacity(0.8),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: _defaultBadgeColor.withOpacity(0.3),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                            ),
                            child: Text(
                              widget.badgeCount > 99 ? '99+' : '${widget.badgeCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}