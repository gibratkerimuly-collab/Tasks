import 'package:task15_2/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Counter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF4F6FC),
        foregroundColor: const Color(0xFF252B4A),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 420),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF34478F), Color(0xFF6578DF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF34478F).withOpacity(0.22),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.calculate_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'YOUR COUNT',
                  style: TextStyle(
                    color: Color(0xFFDCE3FF),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 12),
                const _CounterText(),
                const SizedBox(height: 8),
                const Text(
                  'Tap + to increase the number',
                  style: TextStyle(color: Color(0xFFDCE3FF), fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 12, right: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton.extended(
              onPressed: () => context
                  .read<CounterBloc>()
                  .add(const CounterEvent.increment()),
              tooltip: 'Increment',
              backgroundColor: const Color(0xFF5367D5),
              foregroundColor: Colors.white,
              elevation: 4,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add one'),
            ),
            const SizedBox(height: 12),
            FloatingActionButton.small(
              onPressed: () =>
                  context.read<CounterBloc>().add(const CounterEvent.reset()),
              tooltip: 'Reset',
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF5367D5),
              elevation: 2,
              child: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class _CounterText extends StatelessWidget {
  const _CounterText();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterBloc, CounterState>(
      builder: (context, state) => state.when(
        initial: () => const Text(
          '0',
          style: TextStyle(
            color: Colors.white,
            fontSize: 76,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: 25),
          child: CircularProgressIndicator(color: Colors.white),
        ),
        loaded: (counter) => Text(
          '$counter',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 76,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
      ),
    );
  }
}
