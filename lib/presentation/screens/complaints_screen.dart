import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/providers/complaints_provider.dart';
import 'package:car_app/presentation/screens/accepted_complaint_details.dart';
import 'package:car_app/presentation/screens/complaint_details.dart';
import 'package:car_app/presentation/screens/completed_complaint_details.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/navigation.dart';
import '../../data/models/Complaint.dart';
import '../widgets/accepted_complaint_card.dart';
import '../widgets/completed_complaint_card.dart';
import '../widgets/current_complaint_card.dart';


class ComplaintsDashboard extends StatefulWidget {
  const ComplaintsDashboard({super.key});

  @override
  State<ComplaintsDashboard> createState() => _ComplaintsDashboardState();
}

class _ComplaintsDashboardState extends State<ComplaintsDashboard> {
  void initializeComplaints() async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async{
      final complaintProvider = context.read<ComplaintsProvider>();
      final authProvider = context.read<AuthProvider>();

      await complaintProvider.getCurrentComplaints();
      await complaintProvider.getMyAcceptedComplaints(userId: authProvider.user!.id);
      await complaintProvider.getMyCompletedComplaints(userId: authProvider.user!.id);
    });
  }

  @override
  void initState() {
    super.initState();
    initializeComplaints();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: 0,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12,),
              TabBar(
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.pending_actions),
                  SizedBox(width: 4,),
                  Text('Nåværende'),
                ]
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person),
                  SizedBox(width: 4,),
                  Text('Mine'),
                  
                ]
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.done_all),
                  SizedBox(width: 4,),
                  Text('Fullført'),
                  
                ]
              ),
            ),
          ],
        ),
        SizedBox(height: 12,),

              Expanded(
                child: TabBarView(
                  children: [
                      CurrentComplaintsTab(),
                      MyAcceptedComplaintsTab(),
                      CompletedComplaintsTab(),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget CompletedComplaintsTab() {
    return Consumer<ComplaintsProvider>(
                  builder: (context, value, child) {

                    if(value.error != null) {
                      return Center(
                        child: Text(value.error!),
                      );
                    }

                    if(value.completedComplaints.isEmpty) {
                      return Center(
                        child: Text('Ingen tilgjengelige REK', style: TextStyle(fontSize: 20),),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: value.completedComplaints.length,
                      itemBuilder: (context, index) {
                        Complaint complaint = value.completedComplaints[index];
                        return GestureDetector(
                          onTap: (){
                            navigateTo(context, CompletedComplaintDetails(complaint: complaint));
                          },
                          child: CompletedComplaintCard(complaint: complaint),
                        );
                      },
                    );
                  },
                );
  }

  Widget CurrentComplaintsTab() {
    return Consumer<ComplaintsProvider>(
                  builder: (context, value, child) {

                    if(value.error != null) {
                      return Center(
                        child: Text(value.error!),
                      );
                    }

                    if(value.complaints.isEmpty) {
                      return Center(
                        child: Text('Ingen tilgjengelige REK', style: TextStyle(fontSize: 20),),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: value.complaints.length,
                      itemBuilder: (context, index) {
                        Complaint complaint = value.complaints[index];
                        return GestureDetector(
                          onTap: () {
                            navigateTo(context, ComplaintDetailsScreen(complaint: complaint,));
                          },
                          child: CurrentComplaintCard(complaint: complaint),
                        );
                      },
                    );
                  },
                );
  }

  Widget MyAcceptedComplaintsTab() {
    return Consumer<ComplaintsProvider>(
                  builder: (context, value, child) {

                    if(value.error != null) {
                      return Center(
                        child: Text(value.error!),
                      );
                    }

                    if(value.acceptedComplaints.isEmpty) {
                      return Center(
                        child: Text('Ingen tilgjengelige REK', style: TextStyle(fontSize: 20),),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: value.acceptedComplaints.length,
                      itemBuilder: (context, index) {
                        Complaint complaint = value.acceptedComplaints[index];
                        return GestureDetector(
                          onTap: () {
                            navigateTo(context, AcceptedComplaintDetails(complaint: complaint,));
                          },
                          child: AcceptedComplaintCard(complaint: complaint)
                        );
                      },
                    );
                  },
                );
  }

}
