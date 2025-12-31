import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/presentation/screens/complaint_details.dart';
import 'package:flutter/material.dart';

import '../../data/models/Complaint.dart';

class AcceptedComplaintCard extends StatelessWidget {
  final Complaint complaint;

  AcceptedComplaintCard({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.blue,
      margin: EdgeInsets.all(4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'REKtype: ${complaint.type}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            if (complaint.plateNumber != null)
              Text('Nummerskilt: ${complaint.plateNumber}',
                  style: TextStyle(fontSize: 14)),
    
            Text('Opprettet: ${complaint.createdAt}',
                style: TextStyle(fontSize: 14)),
            SizedBox(height: 12),
            Text('Status: ${_getStatusText(complaint.status)}',),
            SizedBox(height: 12),
            Text('Sted:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('Navn: ${complaint.location.name}',
                style: TextStyle(fontSize: 14)),
            Text('Adresse: ${complaint.location.address}',
                style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  String _getStatusText(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.pending:
        return 'Venter';
      case ComplaintStatus.completed:
        return 'Fullført';
      case ComplaintStatus.accepted:
        return 'Akseptert';
      case ComplaintStatus.rejected:
        return 'Avvist';
      default:
        return 'Ukjent';
    }
  }


}
