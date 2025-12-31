// import 'dart:io';
//
// import 'package:car_app/models/issue_data.dart';
// import 'package:car_app/screens/LoginScreen.dart';
//
// import 'package:car_app/services/issue_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../helpers/theme_helper.dart'; // Import the image_picker package
//
// class TechNotificationIssueSolveData extends StatefulWidget {
//   final IssueData issueData;
//
//   const TechNotificationIssueSolveData({super.key, required this.issueData});
//
//   @override
//   _NotificationIssueSolveDataState createState() =>
//       _NotificationIssueSolveDataState();
// }
//
// class _NotificationIssueSolveDataState
//     extends State<TechNotificationIssueSolveData> {
//   TextEditingController detailsController = TextEditingController();
//   TextEditingController notesController = TextEditingController();
//   final picker = ImagePicker(); // Create an instance of ImagePicker
//   XFile? _image;
//
//   bool hasNotes = false;
//
//   bool hasErrors = false;
//
//
//   Future _getImage() async {
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);
//
//     setState(() {
//       _image = pickedFile;
//     });
//   }
//
//   void _showErrorPopup(BuildContext context, dynamic error) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Feil'),
//         content: Text('En feil oppstod: $error'),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context); // Close the dialog
//             },
//             child: Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _showSuccessPopup(BuildContext context) {
//     showAnimatedDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text('Send'),
//           content: Text(
//             'Automatstatusen er sendt',
//             style: TextStyle(backgroundColor: ThemeHelper.primaryColor),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () async {
//                 Navigator.pop(context);
//
//                 Navigator.pushAndRemoveUntil(
//                     context,
//                     MaterialPageRoute(
//                         builder: (BuildContext context) => SignInScreen()),
//                         (route) => false
//                 );
//               },
//               child: Text(
//                 'OK',
//                 style: TextStyle(color: Colors.black),
//               ),
//             ),
//           ],
//         );
//       },
//       animationType: DialogTransitionType.scale,
//       curve: Curves.fastOutSlowIn,
//       duration: Duration(milliseconds: 300),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: SingleChildScrollView(
//           padding: EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: 20),
//               Text(
//                 'Legge til bilde',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 10),
//               GestureDetector(
//                 onTap: _getImage, // Open the image picker when tapped
//                 child: Container(
//                   color: Colors.grey[200],
//                   child: Center(
//                     child: _image == null
//                         ? Text('Trykk for å ta bilde')
//                         : Image.file(File(_image!.path)),
//                   ),
//                   width: double.infinity,
//                   height: 200.0,
//                 ),
//               ),
//               SizedBox(height: 20),
//               Container(
//                 alignment: Alignment.centerRight,
//                 child: ElevatedButton.icon(
//                   onPressed: () async {
//                     if(_image == null){
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Please Capture Image First'))
//                       );
//
//                       return;
//                     }
//                     showDialog(
//                       context: context,
//                       barrierDismissible: false,
//                       builder: (context) => Center(
//                         child: CircularProgressIndicator(),
//                       ),
//                     );
//
//                     SharedPreferences shared = await SharedPreferences.getInstance();
//                     Map<String, String> data = {
//                       'token': shared.getString('token') ?? '',
//                       'role': 'technician'
//                     };
//
//                     try {
//                       await IssueService.uploadMachineIssueFixReport(
//                           widget.issueData, _image!.path, data);
//
//                       Navigator.pop(context);
//
//                       _showSuccessPopup(context);
//                     } catch (error) {
//                       Navigator.pop(context);
//                       _showErrorPopup(context, error.toString());
//                     }
//                     // Perform further actions here, such as sending the report
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.amber,
//                   ),
//                   label: Text('Send'),
//                   icon: Icon(Icons.upload_file),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
