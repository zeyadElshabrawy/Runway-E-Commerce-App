import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashSvg extends StatefulWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final Duration duration;

  const SplashSvg({
    super.key,
    this.assetPath = 'assets/logo/line.svg',
    this.width = 250,
    this.height = 250,
    this.duration = const Duration(milliseconds: 1500),
  });

  @override
  State<SplashSvg> createState() => _SplashSvgState();
}

class _SplashSvgState extends State<SplashSvg> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: _animation.value,
            child: child,
          ),
        );
      },
      child: SvgPicture.asset(
        widget.assetPath,
        width: widget.width,
        height: widget.height,
        fit: BoxFit.contain,
      ),
    );
  }
}