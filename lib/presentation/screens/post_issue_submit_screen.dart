import 'dart:math';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';

import '../../core/helpers/theme_helper.dart';
import '../../data/models/issue.dart';
import '../services/issue_service.dart';
import '../services/machine_service.dart';
import 'machine_issue.dart';

class PostIssueSubmitScreen extends StatefulWidget {
  final Machine machine;
  PostIssueSubmitScreen({super.key,required this.machine});

  @override
  State<PostIssueSubmitScreen> createState() => _PostIssueSubmitScreenState();
}

class _PostIssueSubmitScreenState extends State<PostIssueSubmitScreen> {
  List<Map> problems = [];

  String _selectedManual = '';
  void parseProblems(){
    for(int i = 0;i < widget.machine.categories.length; i++){
      for(int j = 0;j < (widget.machine.categories[i]['problems'] as List).length;j++){
        problems.add({
          'problem': widget.machine.categories[i]['problems'][j],
          'category': widget.machine.categories[i]['name'],
          'importance': widget.machine.categories[i]['importanceLevel'],
        });
      }
    }

    print(problems);
  }

  @override
  void initState() {
    parseProblems();
    super.initState();
  }

  List<int> _selectedIndex = [];
  List<String> _selectedProblem = [];
  bool _somethingElse = false;

  void _showSuccessPopup(BuildContext context) {
    showAnimatedDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Takk, problemet er sendt'),
          content: Text(
            'Klikk OK for å avslutte',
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
                        (Route<dynamic> route) => false);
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

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Problem',
                style: TextStyle(
                  fontSize: 20
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: (){
                    setState(() {
                      _somethingElse = !_somethingElse;
                      _selectedProblem.clear();
                      _selectedIndex.clear();
                    });
                  },
                  child: Text(_somethingElse ? "Velg problem" : 'Noe annet',style: TextStyle(
                    color: Colors.blue
                  ),),
                ),
              ),
              if(!_somethingElse)
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),

                itemCount: problems.length,
                itemBuilder: (context,index){
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        if(_selectedIndex.contains(index)){
                          _selectedIndex.remove(index);
                        }else{
                          _selectedIndex.add(index);
                        }
                        if(!_selectedProblem.contains(problems[index]['problem'])){
                          _selectedProblem.add(problems[index]['problem']);
                        }
                      });
                    },
                      child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          margin: EdgeInsets.only(bottom: 8.0),
                          width: 360,
                          height: 70,
                          padding: EdgeInsets.all(8.0),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _selectedIndex.contains(index) ? Colors.green : Colors.grey,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(problems[index]['problem'],style: TextStyle(
                            color: _selectedIndex.contains(index)  ? Colors.white : null,
                            fontSize: 16
                          ),),
                        ),
                      )
                  );
                },
              ),

              if(_somethingElse)
                TextField(
                  maxLines: 5,
                  onChanged: (value){
                    _selectedManual = value;
                  },
                  decoration: InputDecoration(
                    labelText: 'Problemdetaljer',
                    hintText: 'Problemdetaljer',
                    border: OutlineInputBorder(

                    )
                  ),
                ),

              SizedBox(height: 12,),
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton.icon(
                  onPressed: () async{
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => Center(
                        child: CircularProgressIndicator(),
                      ),
                    );

                    try{
                      Issue issue = Issue(
                          category: _somethingElse ? 'Else' : _selectedIndex.map((e) => problems[e]['category']).toSet().join(','),
                          machineId: widget.machine.id,
                          problem: _somethingElse ? _selectedManual : _selectedProblem.join(','),
                          importanceLevel: _somethingElse ? 2 : (_selectedIndex.map((e) => problems[e]['importance']).toList()).reduce((a,b){
                            return max<int>(a, b);
                          }),
                          boardNumber: '',
                          notes: ''
                      );

                      print(issue.toJson());
                      String? pnid = context.read<AuthProvider>().user!.pnid;
                      await IssueService.uploadIssue(issue, pnid);

                      Navigator.pop(context);

                      _showSuccessPopup(context);
                    }catch(error){
                      _showErrorPopup(context, error.toString());
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    primary: ThemeHelper.primaryColor, // Button background color
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: Icon(Icons.upload,size: 30,color: Colors.white,),
                  label: Text('Sende inn',style: TextStyle(
                    color: Colors.white,
                    fontSize: 18
                  ),),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
