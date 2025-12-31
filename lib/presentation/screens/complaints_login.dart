import 'package:car_app/presentation/screens/complaints_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/navigation.dart';
import '../../core/utils/snackbar_utils.dart';
import '../components/custom_textfield.dart';
import '../providers/auth_provider.dart';

class ComplaintsLogin extends StatelessWidget {
  ComplaintsLogin({super.key});

    final TextEditingController _pnidController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
                        
                          navigateTo(context, ComplaintsDashboard());
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size.fromHeight(40)
                      ),
                      child: Text('Logg Inn'),
                    ),
          ],
        ),
      ),
    );
  }
}