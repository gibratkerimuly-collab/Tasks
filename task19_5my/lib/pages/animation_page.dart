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
          'STUDIO / 05',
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
  late final Animation<BorderRadius?> borderRadius;
  late final Animation<Color?> colorContainer;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    final animationCurve = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );

    borderRadius = BorderRadiusTween(
      begin: BorderRadius.circular(8),
      end: BorderRadius.circular(52),
    ).animate(animationCurve);

    colorContainer = ColorTween(
      begin: const Color(0xFFD97745),
      end: const Color(0xFFB96D58),
    ).animate(animationCurve);

    // The shape and color change automatically and repeat forever.
    controller.repeat(reverse: true);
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
                return Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    color: colorContainer.value,
                    borderRadius: borderRadius.value,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x268C5038),
                        blurRadius: 22,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          'Shape meets color.',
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
          'A soft transition between form and tone.',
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
          '19.5',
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
