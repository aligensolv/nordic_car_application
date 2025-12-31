import 'dart:convert';

import 'package:car_app/core/helpers/api_helper.dart';
import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/data/repositories/remote/auth_repository_impl.dart';
import 'package:flutter/material.dart';

import '../../data/models/user.dart';
import '../../data/repositories/local/cache_repository_impl.dart';

class AuthProvider extends ChangeNotifier {
  String? token;
  bool loading = false;
  String? error;
  User? user;

  final AuthRepositoryImpl _authRepository = AuthRepositoryImpl();

  static AuthProvider? _instance;

  // Private constructor to prevent external instantiation
  AuthProvider._();

  // Singleton instance getter
  static AuthProvider get instance {
    _instance ??= AuthProvider._();
    return _instance!;
  }

  Future<void> initialize() async {
    String? encoded_user = await CacheRepositoryImpl.instance.get('user');

    if(encoded_user != null){
      user = User.fromJson(jsonDecode(encoded_user));
    }

    String? encoded_token = await CacheRepositoryImpl.instance.get('token');
    token = encoded_token;

    notifyListeners();
  }

  Future<void> login({ required String pnid, required String password, bool remember = true }) async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      User user_data = await _authRepository.login(pnid: pnid, password: password, remember: remember);
      user = user_data;
      notifyListeners();
    }catch(e){
      print(e.toString());
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> loginTechnician({ username, password }) async{
    try{
      loading = true;
      error = null;
      notifyListeners();

      Map response = await ApiHelper.postData('managers/technicians/login', {
        'username': username,
        'password': password
      });

      pwarnings(response);

      await CacheRepositoryImpl.instance.set('token', response['token']);
      User data = User(
        id: response['technician']['_id'],
        name: response['technician']['name'],
        pnid: response['technician']['username'],
        role: UserRole.technician
      );

      await CacheRepositoryImpl.instance.set('user', jsonEncode(user!.toJson()));

      user = data;
      token = response['token'];
    notifyListeners();
    }catch(e){
      print(e.toString());
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }
  
  Future<void> logout() async {
    await CacheRepositoryImpl.instance.remove('token');
    await CacheRepositoryImpl.instance.remove('user');
    token = null;
    user = null;
    notifyListeners();
  }


  @override
  void dispose() {
    loading = false;
    super.dispose();
  }
}

