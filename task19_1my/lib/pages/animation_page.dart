import 'package:flutter/material.dart';

class AnimationPage extends StatelessWidget {
  const AnimationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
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
          'STUDIO / 01',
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

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    rotation = Tween<double>(
      begin: 0.0,
      end: 2.0,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOutCubic,
      ),
    );

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void replayAnimation() {
    controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 280,
          height: 280,
          decoration: BoxDecoration(
            color: const Color(0xFFEDE8DF),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: rotation.value,
                  child: child,
                );
              },
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  color: const Color(0xFFD97745),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33A85B35),
                      blurRadius: 22,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          'A little motion goes a long way.',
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
          'A simple study of rotation and movement.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF898176),
            fontSize: 13,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: replayAnimation,
          icon: const Icon(Icons.refresh_rounded, size: 17),
          label: const Text('Play again'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF51483F),
            side: const BorderSide(color: Color(0xFFD8D0C5)),
            padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 13),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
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
          '19.1',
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
