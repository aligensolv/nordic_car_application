import 'package:car_app/data/models/Complaint.dart';
import 'package:flutter/material.dart';

class CompletedComplaintCard extends StatelessWidget {
  final Complaint complaint;
  const CompletedComplaintCard({super.key, required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.green,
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
            Text('${complaint.location.address}',
                style: TextStyle(fontSize: 14)),
            SizedBox(height: 8),
            if (complaint.plateNumber != null)
              Text('Nummerskilt: ${complaint.plateNumber}',
                  style: TextStyle(fontSize: 14)),
    
            Align(
              alignment: Alignment.centerRight,
              child: Text(complaint.createdAt,
                  style: TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}