import 'package:flutter/material.dart';

import '../../core/helpers/theme_helper.dart';
import '../services/notification_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: Container(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12.0,),
              Text('Notifications', style: TextStyle(fontSize: 24),),
              SizedBox(height: 12.0,),
              Expanded(
                child: FutureBuilder(
                  future: NotificationService.getAllNotifications(),
                  builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                      
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('Something went wrong'),
                      );
                    }
                      
                    if (snapshot.data != null) {
                      return ListView.builder(
                        padding: EdgeInsets.all(0),
                        itemCount: snapshot.data.length,
                        itemBuilder: (context, index) {
                          final notification = (snapshot.data as List).reversed.toList()[index];
                          return _buildNotificationItem(
                            title: notification['title'],
                            message: notification['body'],
                            time: notification['created_at'],
                          );
                        },
                      );
                    }
                      
                    return Container();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildNotificationItem({
  required String title,
  required String message,
  required String time,
}) {
  return Container(
    margin: EdgeInsets.only(bottom: 12.0),
    child: ListTile(
      tileColor: Colors.black12,
      contentPadding: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      leading: Icon(
        Icons.notifications_none_outlined,
        size: 36.0,
        color: ThemeHelper.primaryColor,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16.0,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8.0),
          Text(
            message,
            style: TextStyle(fontSize: 14.0),
          ),
          SizedBox(height: 8.0),
          Text(
            time,
            style: TextStyle(fontSize: 12.0, color: Colors.grey),
          ),
        ],
      ),
    ),
  );
}
