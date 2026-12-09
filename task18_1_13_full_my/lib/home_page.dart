import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'main.dart';

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  String userId = '1';
  final TextEditingController _controller = TextEditingController(text: '1');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(
      fetchUserProvider(
        userId: userId,
        intValue: 1,
        boolValue: true,
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9E2D8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.hub_outlined,
                      color: Color(0xFF51483F),
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'STUDIO / RIVERPOD',
                    style: TextStyle(
                      color: Color(0xFF81796F),
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 42),
              const Text(
                'Userexplorer.',
                style: TextStyle(
                  color: Color(0xFF292722),
                  fontSize: 38,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.4,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Find and load user information with Riverpod.',
                style: TextStyle(
                  color: Color(0xFF898176),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'USER ID',
                style: TextStyle(
                  color: Color(0xFF81796F),
                  fontSize: 10,
                  letterSpacing: 1.7,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        hintText: 'Enter user ID',
                        prefixIcon: Icon(
                          Icons.person_outline,
                          color: Color(0xFF9A9287),
                        ),
                      ),
                      onSubmitted: _loadUser,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 54,
                    child: FilledButton(
                      onPressed: () => _loadUser(_controller.text),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFD97745),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: const Icon(Icons.arrow_forward_rounded),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFEFC),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFFEDE8DF)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'PROFILE',
                            style: TextStyle(
                              color: Color(0xFF81796F),
                              fontSize: 10,
                              letterSpacing: 1.8,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF4E9E1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'ID  $userId',
                              style: const TextStyle(
                                color: Color(0xFFB7653E),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: user.when(
                          data: (data) => _UserDetails(
                            name: data.name,
                            email: data.email,
                          ),
                          error: (error, stackTrace) => _MessageState(
                            icon: Icons.cloud_off_outlined,
                            title: 'Could not load user',
                            message: 'Check the ID and your internet connection.',
                          ),
                          loading: () => const _MessageState(
                            icon: Icons.hourglass_top_rounded,
                            title: 'Loading profile',
                            message: 'Getting user information...',
                            loading: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'FLUTTER EXPERIMENTS',
                    style: TextStyle(
                      color: Color(0xFF9A9287),
                      fontSize: 9,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '18.13',
                    style: TextStyle(
                      color: Color(0xFF9A9287),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _loadUser(String value) {
    final id = value.trim();
    if (id.isEmpty) return;

    setState(() {
      userId = id;
    });
  }
}

class _UserDetails extends StatelessWidget {
  final String name;
  final String email;

  const _UserDetails({
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            color: const Color(0xFFEDE8DF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.person_outline_rounded,
            color: Color(0xFFD97745),
            size: 32,
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'FULL NAME',
          style: TextStyle(
            color: Color(0xFF9A9287),
            fontSize: 10,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          name,
          style: const TextStyle(
            color: Color(0xFF292722),
            fontSize: 21,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'EMAIL ADDRESS',
          style: TextStyle(
            color: Color(0xFF9A9287),
            fontSize: 10,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          email,
          style: const TextStyle(
            color: Color(0xFF51483F),
            fontSize: 14,
          ),
        ),
        const Spacer(),
        const Divider(color: Color(0xFFEDE8DF)),
        const SizedBox(height: 10),
        const Row(
          children: [
            Icon(
              Icons.verified_outlined,
              color: Color(0xFF8B9A78),
              size: 17,
            ),
            SizedBox(width: 8),
            Text(
              'Data received successfully',
              style: TextStyle(
                color: Color(0xFF81796F),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MessageState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final bool loading;

  const _MessageState({
    required this.icon,
    required this.title,
    required this.message,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (loading)
            const SizedBox(
              width: 30,
              height: 30,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Color(0xFFD97745),
              ),
            )
          else
            Icon(icon, size: 34, color: const Color(0xFFD97745)),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF292722),
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF898176),
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
