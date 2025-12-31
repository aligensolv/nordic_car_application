import 'package:car_app/domain/entities/issue_data.dart';
import 'package:car_app/presentation/providers/issue_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../screens/tech_machine_issue_control_screen.dart';
import '../services/issue_service.dart';


class CurrentVerifiedIssuesTab extends StatefulWidget {
  @override
  State<CurrentVerifiedIssuesTab> createState() => _CurrentVerifiedIssuesTabState();
}

class _CurrentVerifiedIssuesTabState extends State<CurrentVerifiedIssuesTab> {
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

  void initializeVerifiedIssues() async{
    await context.read<IssueProvider>().getVerifiedIssues();
  }

  @override
  void initState() {
    super.initState();
    initializeVerifiedIssues();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: IssueService.getAllCurrentVerifiedIssues(),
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
                'Ingen bekreftede problemer ennå',style: TextStyle(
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

