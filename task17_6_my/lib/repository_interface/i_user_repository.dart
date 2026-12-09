import 'package:task17_6_my/entities/user.dart';

abstract class IUserRepository {
  Future<User?> getUser(int id);
}