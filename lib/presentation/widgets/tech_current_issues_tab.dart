import 'package:car_app/domain/entities/issue_data.dart';
import 'package:flutter/material.dart';

import '../screens/tech_machine_issue_control_screen.dart';
import '../services/issue_service.dart';



class TechCurrentIssuesTab extends StatelessWidget {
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
                createdAt: issue['date'] ?? '',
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
                  // Navigate to MachineIssueControlScreen when clicked
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => TechMachineIssueControlScreen(issue: issue),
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
        }

        return Container();
      },
    );
  }
}

