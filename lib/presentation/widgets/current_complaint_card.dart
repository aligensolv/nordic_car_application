import 'package:car_app/core/helpers/theme_helper.dart';
import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/presentation/screens/complaint_details.dart';
import 'package:flutter/material.dart';

import '../../data/models/Complaint.dart';

class CurrentComplaintCard extends StatelessWidget {
  final Complaint complaint;

  CurrentComplaintCard({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.all(4),
      color: ThemeHelper.secondaryColor,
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
}
