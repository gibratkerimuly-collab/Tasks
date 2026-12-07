import 'package:task12_4/model/user.dart';

abstract class UserState {}

class UserEmptyState extends UserState {}
class UserLoadingState extends UserState {}
class UserLoadedState extends UserState {
  final List<User> loadedUser;
  UserLoadedState({
    required this.loadedUser,
  });
}

class UserErrorState extends UserState {}
