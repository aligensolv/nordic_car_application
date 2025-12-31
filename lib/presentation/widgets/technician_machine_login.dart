import 'dart:ui';

import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/core/utils/snackbar_utils.dart';
import 'package:car_app/data/repositories/remote/auth_repository_impl.dart';
import 'package:car_app/domain/repositories/remote/auth_repository.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/screens/technician_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/machine_issue.dart';
import '../services/user_service.dart';


class TechnicianMachineLoginScreen extends StatefulWidget {
  @override
  State<TechnicianMachineLoginScreen> createState() => _TechnicianMachineLoginScreenState();
}

class _TechnicianMachineLoginScreenState extends State<TechnicianMachineLoginScreen> {
  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool loading = false;


  void _showErrorPopup(BuildContext context, dynamic error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Feil'),
        content: Text('En feil oppstod: $error'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackdropFilter(
      filter: new ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
      child: Container(
        margin: EdgeInsets.only(top: 100),
        alignment: Alignment.topCenter,
        child: Material(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
          child: Container(
            width: 300,
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "Automat Logg in",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextFormField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        labelText: 'Brukernavn',
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val){
                        if(val != null){
                          if(val.isEmpty){
                            return "Vennligst skriv inn brukernavn";
                          }
                        }

                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                        labelText: 'Passord',
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (val){
                        if(val != null){
                          if(val.isEmpty){
                            return "Skriv inn passord";
                          }
                        }

                        return null;
                      },
                      obscureText: true,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton(
                      onPressed: () {
                        if(_formKey.currentState != null){
                          if(_formKey.currentState!.validate()){
                            loginAsUser(context);
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        minimumSize: Size(double.infinity, 40),
                      ),
                      child:Text(
                        'Fortsette'.toUpperCase(),
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
    );
  }

  void loginAsUser(BuildContext context) async{
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: CircularProgressIndicator(),
      ),
    );

    await context.read<AuthProvider>().loginTechnician(
      username: usernameController.text,
      password: passwordController.text
    ).then((value){
      navigateTo(context, TechnicianDashboard());
      // navigateTo(context, MachineIssue());
    })
    .catchError((onError){
      SnackbarUtils.showSnackbar(context, onError.toString());
    });


  }
}
