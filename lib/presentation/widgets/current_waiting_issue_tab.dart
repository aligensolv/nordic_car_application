import 'package:car_app/domain/entities/issue_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/issue_provider.dart';
import '../screens/waiting_machine_issue_control_screen.dart';
import '../services/issue_service.dart';


class CurrentWaitingIssuesTab extends StatefulWidget {
  @override
  State<CurrentWaitingIssuesTab> createState() => _CurrentWaitingIssuesTabState();
}

class _CurrentWaitingIssuesTabState extends State<CurrentWaitingIssuesTab> {
  final Map levelToLabel = {
    1: 'Høy',
    2: 'Medium',
    3: 'Lav',
  };

  final Map levelToColors = {
    1: Colors.red,
    2: Colors.amber,
    3: Colors.blueGrey,
  };

  void initializeWaitingIssues() async{
    await context.read<IssueProvider>().getWaitingIssues();
  }

  @override
  void initState() {
    super.initState();
    initializeWaitingIssues();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<IssueProvider>(
      builder: (BuildContext context, IssueProvider issueProvider, Widget? child) {
        if(issueProvider.loading){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(issueProvider.error != null){
          return Center(
            child: Text(issueProvider.error.toString(),style: TextStyle(
                fontSize: 20
            ),),
          );
        }

        if(issueProvider.waitingIssues.isEmpty){
            return Center(
              child: Text(
                'Ingen venteproblemer ennå',style: TextStyle(
                  fontSize: 20
              ),
              ),
            );
          }

          List<IssueData> machineIssues = issueProvider.waitingIssues.map((issue){
            return IssueData.fromJson(issue);
          }).toList();

          return ListView.builder(
            itemCount: machineIssues.length,
            itemBuilder: (context, index) {
              final issue = machineIssues[index];
              return GestureDetector(
                onTap: () {
                  // Navigate to MachineIssueControlScreen when clicked
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => WaitingMachineIssueControlScreen(issue: issue),
                    ),
                  );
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
                    subtitle: Text(issue.description + '\n\n' + '${issue.statusText == '' ? issue.statusText : 'status: ' + issue.statusText}' + '${issue.statusText == '' ? '' : '\n'}' + 'forlegger: ${issue.publisher}',style: TextStyle(color: Colors.white)),
                    trailing: Text(issue.createdAt,style: TextStyle(color: Colors.white)),
                    leading: Icon(Icons.report_problem,color: Colors.white,),
                  ),
                ),
              );
            },
          );
        

        return Container();
      },
    );
  }
}

