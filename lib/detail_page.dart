import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String activity;

  // 🔥 CONSTRUCTOR (sesuai soal)
  DetailPage({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Aktivitas"),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(30),
          margin: EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.cyanAccent),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            activity,
            style: TextStyle(
              fontSize: 22,
              color: Colors.cyanAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}