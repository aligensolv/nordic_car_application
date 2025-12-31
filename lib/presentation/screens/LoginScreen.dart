import 'package:car_app/core/extensions/number_sizedbox.dart';
import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/core/utils/snackbar_utils.dart';
import 'package:car_app/data/models/user.dart';
import 'package:car_app/presentation/components/custom_button.dart';
import 'package:car_app/presentation/components/custom_textfield.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/screens/complaints_login.dart';
import 'package:car_app/presentation/screens/complaints_screen.dart';
import 'package:car_app/presentation/screens/select_login_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/helpers/theme_helper.dart';
import '../services/user_service.dart';
import '../widgets/technician_machine_login.dart';
import 'MainScreen.dart';
import 'notifications_screen.dart';
import 'technician_dashboard.dart';

class SignInScreen extends StatelessWidget {
  final TextEditingController _pnidController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    void navigateToMachineLogin(BuildContext context) {
      navigateTo(context, SelectLoginType());
    }

    return Scaffold(

      body: Container(
        color: Colors.white60,
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Badge(
                    child: IconButton(
                      onPressed: (){
                        navigateTo(context, NotificationsScreen());
                      },
                      icon: Icon(Icons.notifications,size: 40,color: ThemeHelper.primaryColor,),
                    ),
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.1,),
                  Container(
                    height: 250,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/splash.png',
                        ), // Replace this with your logo SVG file
                        filterQuality: FilterQuality.high,
                        fit: BoxFit.cover
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  CustomTextField(
                    controller: _pnidController,
                    labelText: 'Pn ID',
                  ),
                  SizedBox(height: 16),
                  CustomTextField(
                    controller: _passwordController,
                    labelText: 'Passord',
                    obscureText: true,
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () async{
                  final authProvider = context.read<AuthProvider>();
                      
                        await authProvider.login(
                          pnid: _pnidController.text, 
                          password: _passwordController.text
                        );
                      
                        if(authProvider.error != null){
                          SnackbarUtils.showSnackbar(context, authProvider.error!, type: SnackBarType.failure);
                          return;
                        }
                      
                        navigateTo(context, MainScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size.fromHeight(40)
                    ),
                    child: Text('Logg Inn'),
                  ),
                  SizedBox(height: 12,),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 3,
                        ),
                      ),
                      SizedBox(width: 4,),
                      Text('Eller',style: TextStyle(
                        fontSize: 18
                      ),),
                      SizedBox(width: 4,),
                      Expanded(
                        child: Divider(
                          thickness: 3,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 12,),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: (){
                            navigateToMachineLogin(context);
                          },
                          child: Text('P-Automat'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            minimumSize: Size(double.infinity, 40),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.0,),
                      Expanded(
                        child: ElevatedButton(
                                        onPressed: (){
                                          navigateTo(context, ComplaintsLogin());
                                        },
                                        child: Text('Rek', style: TextStyle(
                                          color: Colors.black
                                        ),),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: ThemeHelper.secondaryColor
                                        ),
                                      ),
                      )
                    ],
                  )

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
