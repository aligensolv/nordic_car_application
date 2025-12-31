import 'dart:ui';

import 'package:car_app/domain/entities/issue_data.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/machine_issue_control_screen.dart';
import '../services/issue_service.dart';
import '../services/user_service.dart';

class CurrentIssuesTab extends StatelessWidget {
  final Map levelToLabel = {
    1: 'High',
    2: 'Medium',
    3: 'Low',
  };

  final Map levelToColors = {
    1: Colors.red,
    2: Colors.amber,
    3: Colors.blueGrey,
  };

  final TextEditingController pnidController = TextEditingController();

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

  void loginAsUser(BuildContext context,IssueData issue) async{
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: CircularProgressIndicator(),
      ),
    );

    final authProvider = context.read<AuthProvider>();

    try{
      await authProvider.login(pnid: pnidController.text, password: passwordController.text, remember: false);

      if(authProvider.error == null){
        Navigator.pop(context);
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => MachineIssueControlScreen(issue: issue),
          ),
        );
      }else{
        Navigator.pop(context);
        _showErrorPopup(context, 'Feil PNID eller passord.');
      }
    }catch(e){
      Navigator.pop(context);
      _showErrorPopup(context, e.toString());
    }
    
    // .then((value){
      
    // }).catchError((onError){
    //   Navigator.pop(context);
    //   _showErrorPopup(context, onError.toString());
    // });
  }


  void showLoginDialog(BuildContext context, IssueData issue) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return BackdropFilter(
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
                          "Automat Login",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: TextFormField(
                          controller: pnidController,
                          decoration: InputDecoration(
                            labelText: 'Username',
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (val){
                            if(val != null){
                              if(val.isEmpty){
                                return "Please enter username";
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
                            labelText: 'Password',
                            prefixIcon: Icon(Icons.lock),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (val){
                            if(val != null){
                              if(val.isEmpty){
                                return "Please Enter password";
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
                                loginAsUser(context,issue);
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            minimumSize: Size(double.infinity, 40),
                          ),
                          child:Text(
                            'Continue'.toUpperCase(),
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
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: IssueService.getAllCurrentIssues(),
      builder: (BuildContext context, AsyncSnapshot<List> snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(snapshot.hasError){
          return Center(
            child: Text(snapshot.error.toString(),style: TextStyle(
              fontSize: 20
            ),),
          );
        }

        if(snapshot.data != null){
          if(snapshot.data!.isEmpty){
            return Center(
              child: Text(
                'Ikke noe klage nå',style: TextStyle(
                fontSize: 20
              ),
              ),
            );
          }

          List<IssueData> machineIssues = snapshot.data!.map((issue){
            return IssueData(
              title: issue['title'].toString(),
              description: issue['description'] ?? '',
              createdAt: issue['created_at'] ?? '',
              status: 'incomplete',
              notes: issue['notes'],
              zone: issue['zone'],
              zoneLocation: issue['zoneLocation'],
              serial: issue['serial'],
              id: issue['_id'],
              category: issue['category'] ?? '',
              importanceLevel: issue['importanceLevel'] ?? 3,
              problem: issue['problem'] ?? '',
                publisher: issue['publisher'] ?? 'unknown',
                statusText: issue['statusText']

            );
          }).toList();

          return ListView.builder(
            itemCount: machineIssues.length,
            itemBuilder: (context, index) {
              final issue = machineIssues[index];
              return GestureDetector(
                onTap: () {
                  try{
                    showLoginDialog(context,issue);
                  }catch(error){

                  }
                },
                child: Card(
                  margin: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                  elevation: 2,
                  color: levelToColors[issue.importanceLevel],
                  child: ListTile(
                    title: Text(issue.title,style: TextStyle(
                        color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),),
                    subtitle: Text(issue.description,style: TextStyle(color: Colors.white)),
                    trailing: Text(issue.createdAt,style: TextStyle(color: Colors.white)),
                    leading: Icon(Icons.report_problem,color: Colors.white,),
                  ),
                ),
              );
            },
          );
        }

        return Container();
      },
    );
  }
}

