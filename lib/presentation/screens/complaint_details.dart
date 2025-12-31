import 'package:art_sweetalert/art_sweetalert.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_app/core/utils/snackbar_utils.dart';
import 'package:car_app/presentation/providers/auth_provider.dart';
import 'package:car_app/presentation/providers/complaints_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:car_app/core/helpers/theme_helper.dart';
import 'package:car_app/presentation/components/custom_button.dart';
import 'package:provider/provider.dart';
import '../../data/models/Complaint.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  final Complaint complaint;

  const ComplaintDetailsScreen({Key? key, required this.complaint}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              if(complaint.image != null)
                CachedNetworkImage(
                  imageUrl: complaint.image!,
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
                
              SizedBox(height: 16),
              Text(
                'REKtype',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(complaint.type, style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
              if (complaint.plateNumber != null) ...[
                Text(
                  'Nummerskilt',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(complaint.plateNumber!, style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
              ],
              if(complaint.phoneNumber != null)
              Column(
                children: [
                  Text(
                'Telefonnummer',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              
              Text(complaint.phoneNumber!, style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
                ],
              ),
              Text(
                'Status',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(_getStatusText(complaint.status),
                  style: TextStyle(
                      fontSize: 16,
                      color: _getStatusColor(complaint.status))),
              SizedBox(height: 16),
              Text(
                'Sted',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text('Navn: ${complaint.location.name}', style: TextStyle(fontSize: 16)),
              Text('Adresse: ${complaint.location.address}', style: TextStyle(fontSize: 16)),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async{
                  bool? result = await showAcceptDialog(context);

                  
        
                  if(result ?? false) {
                    ArtDialogResponse response = await ArtSweetAlert.show(
                      context: context,
                      artDialogArgs: ArtDialogArgs(
                        type: ArtSweetAlertType.success,
                      title: "Suksess",
                      text: "Du har akseptert denne REK"
                      )
                    );

                    if(response.isTapConfirmButton){
                      await context.read<ComplaintsProvider>().getCurrentComplaints();
                      await context.read<ComplaintsProvider>().getMyCompletedComplaints(
                        userId: context.read<AuthProvider>().user!.id
                      );
                      await context.read<ComplaintsProvider>().getMyAcceptedComplaints(
                        userId: context.read<AuthProvider>().user!.id
                      );
                      Navigator.pop(context, true);
                    }                    
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.fromHeight(40),
                ),
                child: Text('Aksepter'),
              ),
            ],
          ),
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

  Color _getStatusColor(ComplaintStatus status) {
    switch (status) {
      case ComplaintStatus.pending:
        return Colors.orange;
      case ComplaintStatus.completed:
        return Colors.green;
      case ComplaintStatus.accepted:
        return Colors.blue;
      case ComplaintStatus.rejected:
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  Future<bool?> showAcceptDialog(BuildContext context)async {
    return await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          insetPadding: EdgeInsets.all(8),
          title: Text('Aksepter REK'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Er du sikker på at du vil akseptere denne REK?'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Handle cancel action
                Navigator.of(context).pop(false);
              },
              child: Text('NEI', style: TextStyle(color: ThemeHelper.dangerColor, fontSize: 20),),
            ),

                        TextButton(
              onPressed: () async{
                final complaintsProvider = context.read<ComplaintsProvider>();
                final authProvider = context.read<AuthProvider>();

                await complaintsProvider.acceptComplaint(
                  complaintId: complaint.id,
                  userId: authProvider.user!.id
                );

                if(complaintsProvider.error != null) {
                  SnackbarUtils.showSnackbar(context, complaintsProvider.error!, type: SnackBarType.failure);
                  return Navigator.pop(context, false);
                }

                Navigator.pop(context, true);
                
              },
              child: Text('OK', style: TextStyle(color: ThemeHelper.primaryColor, fontSize: 20),),
            ),
          ],
        );
      },
    );
  }
}
