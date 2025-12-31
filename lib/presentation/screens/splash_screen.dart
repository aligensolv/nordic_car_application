import 'dart:async';

import 'package:car_app/core/extensions/number_sizedbox.dart';
import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/data/models/user.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/screens/LoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'MainScreen.dart';
import 'technician_dashboard.dart';


class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    initializeTimer();
  }

  void initializeTimer() async {
    final authProvider = context.read<AuthProvider>();
    perror(authProvider.user);

    Timer(const Duration(seconds: 2),(){
      if(authProvider.token != null){
        if(authProvider.user?.role == UserRole.user){
          navigateReplacement(context, MainScreen());
        }else if(authProvider.user?.role == UserRole.technician){
          navigateReplacement(context, TechnicianDashboard());
        }else{
          navigateReplacement(context, SignInScreen());
        }
      }else{
        navigateReplacement(context, SignInScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white60,
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/splash.png'),
            16.h,
            Text('En del av Gensolv.no', style: TextStyle(fontSize: 20),)
          ],
        ),
      ),
    );
  }
}
