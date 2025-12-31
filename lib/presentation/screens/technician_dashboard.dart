import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/presentation/widgets/complete_issues_tab.dart';
import 'package:car_app/presentation/widgets/current_verified_issues_tab.dart';
import 'package:car_app/presentation/widgets/current_waiting_issue_tab.dart';
import 'package:car_app/presentation/widgets/notifications_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/auth_provider.dart';
import '../widgets/tech_current_issues_tab.dart';
import 'splash_screen.dart';


class TechnicianDashboard extends StatelessWidget {
  const TechnicianDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      initialIndex: 0,
      child: SafeArea(
        child: Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              final authProvider = context.read<AuthProvider>();
              pinfo(authProvider.user);
              pinfo(authProvider.token);
              
              await authProvider.logout();

              navigateReplacement(context, SplashScreen());
            },
            shape: CircleBorder(),
            backgroundColor: Colors.blue,

            child: Align(
              alignment: Alignment.center,
              child: Icon(
                Icons.logout,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          body: Column(
            children: [
              TabBar(
                tabs: [
                  Tab(child: Icon(Icons.verified),),
                  Tab(child: Icon(Icons.timelapse),),
                  Tab(child: Icon(Icons.all_inbox),),
                  Tab(child: Icon(Icons.done_all),),
                  Tab(child: Icon(Icons.notifications_active),),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    CurrentVerifiedIssuesTab(),
                    CurrentWaitingIssuesTab(),
                    TechCurrentIssuesTab(),
                    CompletedIssuesTab(),
                    NotificationsTab()

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
