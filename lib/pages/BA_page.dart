import 'package:flutter/material.dart';

class GallerPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BA'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
    child: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.network(
                'data:image/jpeg;base64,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',
                width: 400,
                height: 400,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 30),
              Text(
                '"COLLEGE OF BUSINESS ADMINISTRATION"',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                '"MISSION: "GRC-College of Business Administration prepares and supports its students with functional knowledge, practical skills with suitable values, and work ethics that can compete locally and globally"',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                '"VISION: GRC-College of Business Administration envisions producing quality business professionals with values."',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}