import 'package:car_app/core/utils/navigation.dart';
import 'package:car_app/presentation/widgets/driver_machine_login.dart';
import 'package:car_app/presentation/widgets/technician_machine_login.dart';
import 'package:flutter/material.dart';

class SelectLoginType extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Hvem er du?",
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 12,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                GestureDetector(
                  onTap: () {
                    navigateReplacement(context, TechnicianMachineLoginScreen());
                  },
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                        color: Colors.lightBlue,
                        borderRadius: BorderRadius.circular(4)),
                    child: Center(
                      child: Text(
                        "Tekniker",
                        style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    navigateReplacement(context, DriverMachineLoginScreen());
                  },
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(4)),
                    child: Center(
                      child: Text(
                        "PN",
                        style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                )
              ],
            ),
            
          ],
        ),
      ),
    );
  }
}
