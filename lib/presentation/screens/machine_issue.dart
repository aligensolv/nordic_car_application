import 'package:flutter/material.dart';

import '../widgets/complete_issues_tab.dart';
import '../widgets/current_issues_tab.dart';
import '../widgets/notifications_tab.dart';
import 'post_issue_screen.dart';

class MachineIssue extends StatelessWidget {
  final int? initialIndex;

  const MachineIssue({super.key, this.initialIndex});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Number of tabs
      initialIndex: initialIndex ?? 0,
      child: Scaffold(
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => PostIssueScreen())
            );
          },
          backgroundColor: Colors.amber,
          shape: CircleBorder(),
          child: Icon(Icons.add,size: 30,color: Colors.white.withOpacity(0.8),),
        ),
        body: Column(
          children: [
            SizedBox(height: 20,),
            TabBar(
              tabs: [
                Tab(child: Icon(Icons.all_inbox),),
                Tab(child: Icon(Icons.verified),),
                Tab(child: Icon(Icons.notifications_active),),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // Tab 1: Current Issues
                  CurrentIssuesTab(),

                  CompletedIssuesTab(),

                  // Tab 2: Notifications
                  NotificationsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

