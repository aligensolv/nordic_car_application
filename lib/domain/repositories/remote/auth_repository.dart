import '../../../data/models/user.dart';
abstract class AuthRepository {
  Future<User> login({required String pnid, required String password, bool remember = true});
}