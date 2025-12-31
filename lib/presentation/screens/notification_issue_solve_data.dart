import 'dart:io';

import 'package:car_app/domain/entities/issue_data.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/helpers/theme_helper.dart';
import '../services/issue_service.dart';
import 'machine_issue.dart'; // Import the image_picker package

class NotificationIssueSolveData extends StatefulWidget {
  final IssueData issueData;

  const NotificationIssueSolveData({super.key, required this.issueData});

  @override
  _NotificationIssueSolveDataState createState() =>
      _NotificationIssueSolveDataState();
}

class _NotificationIssueSolveDataState
    extends State<NotificationIssueSolveData> {
  TextEditingController detailsController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  final picker = ImagePicker(); // Create an instance of ImagePicker
  XFile? _image;

  bool hasNotes = false;

  bool hasErrors = false;


  Future _getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    setState(() {
      _image = pickedFile;
    });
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

  void _showSuccessPopup(BuildContext context) {
    showAnimatedDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Send'),
          content: Text(
            'Automatstatusen er sendt',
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

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Detaljer',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              TextField(
                controller: detailsController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Skrive noe ord på hva har skjedd...',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Legge til bilde',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: _getImage, // Open the image picker when tapped
                child: Container(
                  color: Colors.grey[200],
                  child: Center(
                    child: _image == null
                        ? Text('Trykk for å ta bilde')
                        : Image.file(File(_image!.path)),
                  ),
                  width: double.infinity,
                  height: 200.0,
                ),
              ),
              SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Har du fikset P-automat?',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Checkbox(
                      value: hasErrors,
                      onChanged: (value) {
                        setState(() {
                          hasErrors = !hasErrors;
                        });
                      }),
                ],
              ),
              SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Noe vil du si mer?',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Checkbox(
                      value: hasNotes,
                      onChanged: (value) {
                        setState(() {
                          hasNotes = !hasNotes;
                        });
                      }),
                ],
              ),
              if (hasNotes)
                Text(
                  'Notater',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              SizedBox(height: 10),
              if (hasNotes)
                TextField(
                  controller: notesController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: 'Skriv inn flere merknader (valgfritt)...',
                    border: OutlineInputBorder(),
                  ),
                ),
              SizedBox(height: 20),
              Container(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    if(_image == null){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please Capture Image First'))
                      );

                      return;
                    }

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => Center(
                        child: CircularProgressIndicator(),
                      ),
                    );

                    // Implement sending the report with details, notes, and the image
                    String details = detailsController.text;
                    String notes = notesController.text;

                    Map<String, String> data = {
                      'details': details,
                      'pnid': context.read<AuthProvider>().user!.pnid
                    };


                    if (hasNotes) {
                      data.addAll({'notes': notes});
                    }

                    try {
                      await IssueService.uploadMachineIssueFixReport(
                          widget.issueData, _image!.path, data);

                      Navigator.pop(context);

                      _showSuccessPopup(context);
                    } catch (error) {
                      Navigator.pop(context);
                      _showErrorPopup(context, error.toString());
                    }
                    // Perform further actions here, such as sending the report
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                  ),
                  label: Text('Send'),
                  icon: Icon(Icons.upload_file),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
