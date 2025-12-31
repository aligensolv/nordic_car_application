import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/Complaint.dart';

class CompletedComplaintDetails extends StatelessWidget {
  final Complaint complaint;

  CompletedComplaintDetails({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                        if (complaint.violation_image != null)
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(complaint.violation_image!),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            SizedBox(height: 12.0),
                        _buildDetailRow(
                'Sted',
                '${complaint.location.name}, ${complaint.location.address}'),
            _buildDetailRow('Type', complaint.type),
            _buildDetailRow('Ble illegt', complaint.was_violated ? 'Ja' : 'Nei'),
            _buildDetailRow('Ble løst', complaint.was_solved ? 'Ja' : 'Nei'),
            _buildDetailRow('Nummerskilt', complaint.plateNumber ?? 'N/A'),
            _buildDetailRow('Telefonnummer', complaint.phoneNumber ?? 'N/A'),
            _buildDetailRow(
                'Opprettet',complaint.createdAt),
            _buildDetailRow('Status', complaint.status.toString().split('.').last),
            if (complaint.acceptedAt != null)
              _buildDetailRow(
                  'Akseptert',complaint.acceptedAt!),
              _buildDetailRow(
                  'Total aksepttid', (complaint.total_waiting_time / 60).floor().toString() + ' Timer'),
            if (complaint.acceptedBy != null)
              _buildDetailRow('Akseptert av', complaint.acceptedBy!.name!),
            if (complaint.completedAt != null)
              _buildDetailRow(
                  'Fullført',complaint.completedAt!),
                                _buildDetailRow(
                  'Total fullføringstid', (complaint.total_complete_time / 60).floor().toString() + ' Timer'),
            if (complaint.completedBy != null)
              _buildDetailRow('Fullført av', complaint.completedBy!.name!),
            SizedBox(height: 16.0),

          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4.0),
        Text(
          value,
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 12.0),
      ],
    );
  }
}
