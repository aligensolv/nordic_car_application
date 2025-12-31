import 'package:car_app/core/helpers/theme_helper.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/issue_notification_data.dart';
import '../services/issue_service.dart';

class NotificationsTab extends StatefulWidget {
  @override
  State<NotificationsTab> createState() => _NotificationsTabState();
}

class _NotificationsTabState extends State<NotificationsTab> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: IssueService.getAllNotifications(),
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(snapshot.hasError){
          return Center(
            child: Text(snapshot.error.toString(),style: TextStyle(
              fontSize: 18
            ),),
          );
        }

        if(snapshot.data != null){
          List<IssueNotificationData> issues = (snapshot.data as List).map((notification){
            return IssueNotificationData(
                title: notification['title'],
                body: notification['body'],
                date: notification['created_at'],
                type: notification['notification_type']
            );
          }).toList().reversed.toList();

          if(issues.isEmpty){
            return Center(
              child: Text('Ingen varsel ennå',style: TextStyle(
                  fontSize: 20
              ),),
            );
          }

          return ListView.builder(
            itemCount: issues.length,
            itemBuilder: (context, index) {
              final issue = issues[index];
              return ListTile(
                title: Text(issue.title),
                subtitle: Text(issue.body),
                trailing: Text(issue.date),
                leading: _getNotificationIcon(issue.type),
                onTap: () {

                },
              );
            },
          );
        }

        return Container();
      },
    );
  }
  
  _getNotificationIcon(String type) {
    if(type == 'issue') {
      return Icon(Icons.report_problem, color: const Color.fromARGB(255, 185, 139, 0));
    } else if(type == 'activation') {
      return Icon(Icons.power, color: Colors.green);
    }else if(type == 'important'){
      return Icon(Icons.report_problem, color: Colors.red);
    }else if(type == 'normal'){
      return Icon(Icons.notifications, color: ThemeHelper.primaryColor);
    }
  }
}