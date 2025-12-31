import 'dart:io';

import 'package:art_sweetalert/art_sweetalert.dart';
import 'package:car_app/core/helpers/theme_helper.dart';
import 'package:car_app/presentation/components/custom_text.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/providers/complaints_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/utils/snackbar_utils.dart';
import '../../data/models/Complaint.dart';

class AcceptedComplaintDetails extends StatefulWidget {
  final Complaint complaint;
  const AcceptedComplaintDetails({Key? key, required this.complaint}) : super(key: key);

  @override
  State<AcceptedComplaintDetails> createState() => _AcceptedComplaintDetailsState();
}

class _AcceptedComplaintDetailsState extends State<AcceptedComplaintDetails> {
  bool _didViolate = false;
  String? _reason;
  File? _image;
  bool _isProblemSolved = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 20),
            HeadlineText('REKdetaljer'),
            SizedBox(height: 20),
            CheckboxListTile(
              title: NormalText('Ble illagt overtredet?'),
              value: _didViolate,
              onChanged: (value) {
                setState(() {
                  _didViolate = value!;
                });
              },
            ),
            if (_didViolate)
            InkWell(
      onTap: () async {
                  final image = await ImagePicker().pickImage(source: ImageSource.camera);

                  if (image != null) {
                    setState(() {
                      _image = File(image.path);
                    });
                  }
                },
      child: Container(
        width: 240,
        height: 240,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        child: _image != null ? Image.file(_image!, fit: BoxFit.cover) : GestureDetector(
          onTap: () async {
                  final image = await ImagePicker().pickImage(source: ImageSource.camera);

                  if (image != null) {
                    setState(() {
                      _image = File(image.path);
                    });
                  }
                },
          child: Center(
            child: Icon(Icons.camera_alt, size: 80, color: Colors.grey),
          ),
        ),
      ),
    )

            else
              Container(
                margin: const EdgeInsets.only(top: 16),
                child: TextFormField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: 'Hvorfor ikke?',
                    labelStyle: TextStyle(
                      color: Colors.black38
                    ),
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _reason = value;
                    });
                  },
                  initialValue: _reason,
                ),
              ),
            SizedBox(height: 16),
            CheckboxListTile(
              title: NormalText('Ble problemet løst?'),
              value: _isProblemSolved,
              onChanged: (value) {
                setState(() {
                  _isProblemSolved = value!;
                });
              },
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () async{
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return const AlertDialog(
                      content: CircularProgressIndicator(),
                    );
                  },
                );

                final complaintProvider = context.read<ComplaintsProvider>();
                final authProvider = context.read<AuthProvider>();

                await complaintProvider.completeComplaint(
                  complaintId: widget.complaint.id, 
                  userId: authProvider.user!.id,
                  violationImage: _image?.path,
                  wasSolved: _isProblemSolved,
                  wasViolated: _didViolate,
                  not_violated_reason: _reason
                ).whenComplete(() => Navigator.pop(context));



                    await context.read<ComplaintsProvider>().getCurrentComplaints();
                      await context.read<ComplaintsProvider>().getMyCompletedComplaints(
                        userId: context.read<AuthProvider>().user!.id
                      );
                      await context.read<ComplaintsProvider>().getMyAcceptedComplaints(
                        userId: context.read<AuthProvider>().user!.id
                      );
                      Navigator.pop(context, true);
              },
              child: Text('Fullfør'),
            ),
          ],
        ),
      ),
    );
  }

}
