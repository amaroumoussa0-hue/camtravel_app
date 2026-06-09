import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      children: const [

        Icon(
          Icons.flight_takeoff,
          size: 80,
          color: Colors.blue,
        ),

        SizedBox(height: 10),

        Text(
          "CamTravel+",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}