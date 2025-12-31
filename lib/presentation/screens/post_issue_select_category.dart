// import 'package:car_app/screens/post_issue_submit_screen.dart';
// import 'package:car_app/services/machine_service.dart';
// import 'package:flutter/material.dart';
//
// class PostIssueSelectCategory extends StatefulWidget {
//   final Machine machine;
//   const PostIssueSelectCategory({super.key,required this.machine});
//
//   @override
//   State<PostIssueSelectCategory> createState() => _PostIssueSelectCategoryState();
// }
//
// class _PostIssueSelectCategoryState extends State<PostIssueSelectCategory> {
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Select Issue Category',style: TextStyle(
//                 fontSize: 20
//               ),),
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: widget.machine.categories.length,
//                   itemBuilder: (context,index){
//                     final category = widget.machine.categories[index];
//                     return Container(
//                       margin: EdgeInsets.symmetric(vertical: 6.0),
//                       child: ListTile(
//                         onTap: (){
//                           Navigator.of(context).push(
//                               MaterialPageRoute(builder: (context) => PostIssueSubmitScreen(machine: widget.machine,category: category))
//                           );
//                         },
//                         contentPadding: EdgeInsets.all(8.0),
//                         tileColor: Colors.blue,
//                         trailing: Icon(Icons.arrow_forward_ios,),
//                         title: Text(category['name']),
//                       ),
//                     );
//                   }
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
