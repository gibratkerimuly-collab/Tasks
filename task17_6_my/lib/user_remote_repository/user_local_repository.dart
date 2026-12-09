import 'package:task17_6_my/entities/user.dart';
import 'package:task17_6_my/repository_interface/i_user_repository.dart';

class LocalUserRepository implements IUserRepository {
  @override
  Future<User?> getUser(int id) async {
    return User(id: id);
  }
}