import 'package:flutter/material.dart';

import '../../shared/widgets/brand_lockup.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.child,
    this.minDuration = const Duration(milliseconds: 900),
  });

  final Widget child;
  final Duration minDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  );
  late final Animation<double> _fade = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  late final Animation<double> _scale = Tween<double>(
    begin: 0.94,
    end: 1.0,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

  var _showMain = false;

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    await Future.wait<void>([
      _controller.forward(),
      Future<void>.delayed(widget.minDuration),
    ]);
    if (!mounted) return;
    setState(() => _showMain = true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_showMain) return widget.child;

    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F1EC),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.kitchen_rounded,
                    size: 42,
                    color: Color(0xFF1F8A70),
                  ),
                ),
                const SizedBox(height: 14),
                const BrandLockup(compact: true),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
