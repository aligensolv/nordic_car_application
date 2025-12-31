import 'package:flutter/material.dart';

import '../services/machine_service.dart';
import 'post_issue_submit_screen.dart';

class PostIssueScreen extends StatefulWidget {
  PostIssueScreen({super.key});

  @override
  State<PostIssueScreen> createState() => _PostIssueScreenState();
}

class _PostIssueScreenState extends State<PostIssueScreen> {

  bool hasNotes = false;
  List<Machine> _machines = [];
  List<Machine> _filteredMachines = []; // Add this list for filtered machines


  void getAllMachines() async{
    final List<Machine> machines = await MachineService.getAllMachines();
    machines.sort((a,b) => a.location.compareTo(b.location));
    setState(() {
      _machines = machines;
      _filteredMachines = machines;
    });
  }

  void filterResults(String value){
    setState(() {
      _filteredMachines = _machines
          .where((machine) =>
          machine.zone.toLowerCase().contains(value.toLowerCase()) ||
          machine.location.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  void initState() {
    getAllMachines();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 50,
                child: TextField(
                  onChanged: (value){
                    filterResults(value);
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0)
                    ),
                    prefixIcon: Icon(Icons.search)
                  ),
                ),
              ),
              SizedBox(height: 12,),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: _filteredMachines.map((machine){
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          onTap: (){
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (context) => PostIssueSubmitScreen(machine: machine))
                            );
                          },
                          tileColor: Colors.blue,
                          trailing: Icon(Icons.arrow_forward_ios),
                          title: Text(machine.serial.toString()),
                          subtitle: Text('${machine.zone} - ${machine.location}'),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomIssueTextField extends StatelessWidget {
  final String hintAndLabel;
  final TextEditingController controller;
  int? maxLines = 1;

  CustomIssueTextField({
    super.key,
    required this.hintAndLabel,
    required this.controller,
    this.maxLines
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintAndLabel,
        labelText: hintAndLabel,
        border: OutlineInputBorder(),
      ),
    );
  }
}
