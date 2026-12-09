import 'dart:math';

import 'package:flutter/material.dart';

class AnimationPage extends StatelessWidget {
  const AnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF7F4EE),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PageHeader(),
              Spacer(),
              Center(child: AnimationWidget()),
              Spacer(),
              _PageFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageHeader extends StatelessWidget {
  const _PageHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: const Color(0xFFE9E2D8),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(
            Icons.motion_photos_on_outlined,
            size: 19,
            color: Color(0xFF51483F),
          ),
        ),
        const SizedBox(width: 11),
        const Text(
          'STUDIO / 04',
          style: TextStyle(
            color: Color(0xFF81796F),
            fontSize: 11,
            letterSpacing: 2.1,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class AnimationWidget extends StatefulWidget {
  const AnimationWidget({super.key});

  @override
  State<AnimationWidget> createState() => _AnimationWidgetState();
}

class _AnimationWidgetState extends State<AnimationWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<double> rotation;
  late final Animation<double> opacity;
  late final Animation<double> moveDown;
  late final Animation<double> scale;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );

    rotation = Tween<double>(begin: 0.0, end: 2 * pi).animate(
      CurvedAnimation(parent: controller, curve: Curves.bounceOut),
    );

    opacity = Tween<double>(begin: 0.1, end: 1.0).animate(controller);
    moveDown = Tween<double>(begin: 0.0, end: 200.0).animate(controller);
    scale = Tween<double>(begin: 0.0, end: 1.0).animate(controller);

    // Starts automatically and repeats continuously.
    controller.repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 280,
          height: 300,
          child: Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE8DF),
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              AnimatedBuilder(
                animation: controller,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD97745),
                    borderRadius: BorderRadius.circular(23),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x33A85B35),
                        blurRadius: 22,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                ),
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, moveDown.value),
                    child: Transform.rotate(
                      angle: rotation.value,
                      child: Opacity(
                        opacity: opacity.value,
                        child: Transform.scale(
                          scale: scale.value,
                          child: child,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Motion in four dimensions.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF292722),
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Rotation, opacity, position and scale.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF898176),
            fontSize: 13,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _PageFooter extends StatelessWidget {
  const _PageFooter();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'FLUTTER EXPERIMENTS',
          style: TextStyle(
            color: Color(0xFF9A9287),
            fontSize: 9,
            letterSpacing: 1.7,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          '19.4',
          style: TextStyle(
            color: Color(0xFF9A9287),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
