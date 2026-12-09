import 'dart:developer';

import 'package:task12_5/bloc/user_bloc.dart';
import 'package:task12_5/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserBloc, UserState>(
      listener: (context, state) {
        log(state.toString());
        if (state is UserLoadedState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Users loaded')),
          );
        }
      },
      builder: (context, state) {
        if (state is UserEmptyState) {
          return const _MessageView(
            icon: Icons.people_outline_rounded,
            title: 'Your list is empty',
            message: 'Tap “Load users” to see the directory.',
          );
        }

        if (state is UserLoadingState) {
          return const _MessageView(
            loading: true,
            title: 'Loading users…',
            message: 'Please wait a moment.',
          );
        }

        if (state is UserLoadedState) {
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            itemCount: state.loadedUser.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final user = state.loadedUser[index];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF263B80).withOpacity(0.07),
                      blurRadius: 16,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: const Color(0xFFE9EDFF),
                      child: Text(
                        user.name.isEmpty ? '?' : user.name[0].toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xFF4057B2),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF202641),
                            ),
                          ),
                          const SizedBox(height: 8),
                          _UserDetail(
                            icon: Icons.alternate_email_rounded,
                            text: user.email ?? 'No email',
                          ),
                          const SizedBox(height: 5),
                          _UserDetail(
                            icon: Icons.phone_outlined,
                            text: user.phone ?? 'No phone',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '#${user.id}',
                      style: const TextStyle(
                        color: Color(0xFF8991AE),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }

        if (state is UserErrorState) {
          return const _MessageView(
            icon: Icons.cloud_off_rounded,
            title: 'Could not load users',
            message: 'Check your connection and try again.',
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class _UserDetail extends StatelessWidget {
  const _UserDetail({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: 15, color: const Color(0xFF8991AE)),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Color(0xFF68708D), fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
}

class _MessageView extends StatelessWidget {
  const _MessageView({
    this.icon,
    this.loading = false,
    required this.title,
    required this.message,
  });

  final IconData? icon;
  final bool loading;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (loading)
                const CircularProgressIndicator(color: Color(0xFF4057B2))
              else
                Icon(icon, size: 48, color: const Color(0xFF8991AE)),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF202641),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF68708D)),
              ),
            ],
          ),
        ),
      );
}
