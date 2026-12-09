import 'package:flutter/material.dart';
import 'package:task17_6_my/entities/user.dart';
import 'package:task17_6_my/user_remote_repository/user_remote_repository.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final TextEditingController controller = TextEditingController(text: '0');
  User? user;
  bool isLoading = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _getUser() async {
    setState(() => isLoading = true);

    final result = await UserRemoteRepository()
        .getUser(int.tryParse(controller.text) ?? 0);

    if (!mounted) return;
    setState(() {
      user = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('USER FINDER'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'FLUTTER EXPERIMENTS  /  17.6',
                    style: TextStyle(
                      color: Color(0xFFB9654B),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.8,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Find a user,\\nkeep it simple.',
                    style: TextStyle(
                      color: Color(0xFF302D29),
                      fontSize: 38,
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Enter an ID to get user information.',
                    style: TextStyle(color: Color(0xFF8A8177), fontSize: 14),
                  ),
                  const SizedBox(height: 26),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFCF7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'USER ID',
                          style: TextStyle(
                            color: Color(0xFF302D29),
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.7,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Type the user number below.',
                          style: TextStyle(
                            color: Color(0xFF8A8177),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          controller: controller,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Enter user ID',
                            hintStyle: const TextStyle(
                              color: Color(0xFF8A8177),
                              fontSize: 13,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFF7F3ED),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFE7DED2),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFE7DED2),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFB9654B),
                                width: 1.4,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : _getUser,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB9654B),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'GET USER',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 13),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFCF7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'RESULT',
                          style: TextStyle(
                            color: Color(0xFFB9654B),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.7,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (user == null)
                          const Text(
                            'No data yet',
                            style: TextStyle(
                              color: Color(0xFF8A8177),
                              fontSize: 13,
                            ),
                          )
                        else ...[
                          Text(
                            'ID: ${user!.id}',
                            style: const TextStyle(
                              color: Color(0xFF302D29),
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Name: ${user!.name}',
                            style: const TextStyle(
                              color: Color(0xFF8A8177),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Center(
                    child: Text(
                      'TASK 17.6  •  USER REPOSITORY',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF8A8177),
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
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
  }
}
