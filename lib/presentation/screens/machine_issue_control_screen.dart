import 'package:car_app/domain/entities/issue_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';

import '../../core/helpers/theme_helper.dart';
import '../services/issue_service.dart';
import 'machine_issue.dart';
import 'notification_issue_solve_data.dart'; // Import the screen for solving the issue

class MachineIssueControlScreen extends StatelessWidget {
  final IssueData issue;

  MachineIssueControlScreen({required this.issue});

  final Map levelToLabel = {
    1: 'High',
    2: 'Medium',
    3: 'Low',
  };

  final Map levelToColors = {
    1: Colors.red,
    2: Colors.amber,
    3: Colors.green,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 20,
            ),
            Image.asset('assets/bil.png',width: 200,height: 200,),
            SizedBox(
              height: 20,
            ),
            Text(
              'Feil på automat',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '${issue.serial}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              '${issue.description}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Container(
              alignment: Alignment.centerLeft,
                child: Text('Issue Category: ${issue.category}',style: TextStyle(fontSize: 18),)),
            SizedBox(height: 10),
            Container(
                alignment: Alignment.centerLeft,
                child: Text('Problem: ${issue.problem}',style: TextStyle(fontSize: 18),)),
            SizedBox(height: 10),

            Container(
                alignment: Alignment.centerLeft,
                child: Text('Importance: ${levelToLabel[issue.importanceLevel]}',style: TextStyle(fontSize: 18,color: levelToColors[issue.importanceLevel]),)),
            SizedBox(height: 10),
            Container(
              alignment: Alignment.centerRight,
              child: Text(
                '${issue.createdAt}',
                style: TextStyle(
                    fontSize: 18, color: ThemeHelper.primaryColor),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Har du fikset automaten?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Navigate to NotificationIssueSolveData screen
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            NotificationIssueSolveData(issueData: issue),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white),
                  child: Text('Ja'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    _showReasonDialog(
                        context); // Show the reason dialog for "No" option
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white),
                  child: Text('Nei'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSuccessPopup(BuildContext context) {
    showAnimatedDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Omdirigeringsproblem'),
          content: Text(
            'Feilen er sendt',
            style: TextStyle(backgroundColor: ThemeHelper.primaryColor),
          ),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.pop(context);

                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) => MachineIssue()),
                        (route) => false
                );
              },
              child: Text(
                'OK',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
      animationType: DialogTransitionType.scale,
      curve: Curves.fastOutSlowIn,
      duration: Duration(milliseconds: 300),
    );
  }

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

  // Function to show a dialog for entering details when "No" is selected
  void _showReasonDialog(BuildContext context) {
    TextEditingController reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Hva skjedde?'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Noe ord på hva som ble gjort'),
              SizedBox(height: 10),
              TextField(
                controller: reasonController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Detaljer..',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
              },
              child: Text(
                'Avbryt',
                style: TextStyle(color: Colors.red),
              ),
            ),
            TextButton(
              onPressed: () async {
                if (reasonController.text.isNotEmpty) {
                  try {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => Center(
                        child: CircularProgressIndicator(),
                      ),
                    );

                    await IssueService.notifyExternalSource(
                        reasonController.text, issue.id);
                    Navigator.pop(context);

                    _showSuccessPopup(context);
                  } catch (error) {
                    _showErrorPopup(context, error.toString());
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Skriv noe ord på detaljer først')));
                }
              },
              child: Text(
                'Ferdig',
                style: TextStyle(color: ThemeHelper.primaryColor),
              ),
            ),
          ],
        );
      },
    );
  }
}
