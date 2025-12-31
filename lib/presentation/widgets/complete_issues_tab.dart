import 'package:car_app/domain/entities/issue_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/issue_provider.dart';
import '../services/issue_service.dart';


class CompletedIssuesTab extends StatefulWidget {
  @override
  State<CompletedIssuesTab> createState() => _CompletedIssuesTabState();
}

class _CompletedIssuesTabState extends State<CompletedIssuesTab> {
  void initializeCompletedIssues() async{
    await context.read<IssueProvider>().getCompletedIssues();
  }

  @override
  void initState() {
    super.initState();
    initializeCompletedIssues();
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

        if(issueProvider.completedIssues.isEmpty){
            return Center(
              child: Text(
                  'Ingen fullførte utgaver',
                style: TextStyle(
                  fontSize: 20
                ),
              ),
            );
          }

          List<IssueData> machineIssues = issueProvider.completedIssues.map((issue){
            return IssueData.fromJson(issue);
          }).toList();

          return ListView.builder(
            itemCount: machineIssues.length,
            itemBuilder: (context, index) {
              final issue = machineIssues[index];
              return GestureDetector(
                onTap:  (){
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Den Automaten er fikset ferdig '))
                  );
                },
                child: Card(
                  margin: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
                  elevation: 2,
                  color: Colors.green,
                  child: ListTile(
                    title: Text(issue.title,style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                    ),),
                    subtitle: Text(issue.description,style: TextStyle(color: Colors.white)),
                    trailing: Text(issue.createdAt,style: TextStyle(color: Colors.white)),
                    leading: Icon(Icons.verified ,color: Colors.white,),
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

