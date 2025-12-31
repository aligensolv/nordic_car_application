import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/helpers/theme_helper.dart';


class TermsAndConditionsScreen extends StatefulWidget {
  @override
  State<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  String _device = "";

  final platform = const MethodChannel('unique_id');

  Future<String> getAndroidId() async {
    try {
      final String androidId = await platform.invokeMethod('getAndroidId');
      return androidId;
    } catch (e) {
      print("Error: $e");
      return "";
    }
  }

  void fetchDeviceId() async {
    String id = await getAndroidId();
    setState(() {
      _device = id;
    });
  }


  @override
  void initState() {
    super.initState();
    fetchDeviceId();
    getAndroidId();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFFF3F4F8),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Card(
              elevation: 5.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/splash.png',
                        width: 240,
                        height: 240,
                      ),
                    ),
                    Text(
                      'App navn',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: ThemeHelper.primaryColor,
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'Sjekk',
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.grey,
                      ),
                    ),
                    Divider(),
                    Text(
                      'Versjon',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: ThemeHelper.primaryColor,
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      '1.9.1 beta',
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.grey,
                      ),
                    ),
                    Divider(),
                    Text(
                      'Bruker-ID',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: ThemeHelper.primaryColor,
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      context.read<AuthProvider>().user!.pnid,
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.grey,
                      ),
                    ),
                    Divider(),
                    Text(
                      'Enhets-ID (Not Linked)',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: ThemeHelper.primaryColor,
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      _device,
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Colors.grey,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: _device))
                                .then((value) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Enhets-ID kopiert')));
                            });
                          },
                          child: Text('Kopiere',style: TextStyle(
                            color: ThemeHelper.secondaryColor
                          ),),
                        ),


                        TextButton(
                          onPressed: () {
                            
                          },
                          child: Text('Link',style: TextStyle(
                            color: ThemeHelper.primaryColor
                          ),),
                        )
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 120.0),
                    Container(
                      alignment: Alignment.center,
                      child: Text(
                        '© 2023 en del av Gensolv.no',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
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
}
