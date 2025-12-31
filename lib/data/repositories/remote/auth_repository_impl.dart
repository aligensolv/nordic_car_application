import 'dart:convert';

import 'package:car_app/core/constants/endpoints.dart';
import 'package:car_app/core/helpers/api_helper.dart';
import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/data/repositories/local/cache_repository_impl.dart';

import '../../../domain/repositories/remote/auth_repository.dart';
import '../../models/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<User> login({required String pnid, required String password, bool remember = true}) async{
    Map data = await ApiHelper.postData(AUTH_ENDPOINT, {
      'pnid': pnid,
      'password': password
    });

    if (remember) {
      await CacheRepositoryImpl.instance.set('token', data['token']);
    }


    final user = User(
      id: data['user']['_id'],
      name: data['user']['name'],
      role: UserRole.user,
      pnid: data['user']['pnid'],
    );

        await CacheRepositoryImpl.instance.set('user', jsonEncode(user.toJson()));

    return user;
  }
}