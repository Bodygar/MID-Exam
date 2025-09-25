import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Address'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.network(
                'https://raw.githubusercontent.com/Bodygar/OVERDOSE/737333c4573a60fe3c929db09150b4eb56be5300/ssss.png',
                width: 500,
                height: 400,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 30),
              Text(
                '"Address: GRC Building, 454, 1400 Rizal Ave Ext, Grace Park East, Caloocan, Metro Manila"',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                '"Contact: (02) 8361 6330"',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}