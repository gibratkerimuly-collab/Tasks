import 'package:task12_4/bloc/user_bloc.dart';
import 'package:task12_4/bloc/user_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final UserBloc userBloc = BlocProvider.of<UserBloc>(context);
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => userBloc.add(UserLoadEvent()),
            icon: const Icon(Icons.download_rounded),
            label: const Text('Load users'),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: const Color(0xFF4057B2),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => userBloc.add(UserClearEvent()),
            icon: const Icon(Icons.delete_outline_rounded),
            label: const Text('Clear list'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFB64052),
              side: const BorderSide(color: Color(0xFFE7B8BF)),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
