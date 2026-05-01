import 'package:flutter/material.dart';

class AddActivityPage extends StatefulWidget {
  @override
  _AddActivityPageState createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // 🔥 biar konsisten tema gelap
      appBar: AppBar(
        title: Text("Tambah Aktivitas"),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            // 🔥 TEXTFIELD SUDAH FIX PUTIH
            TextField(
              controller: controller,
              style: TextStyle(color: Colors.white),
              cursorColor: Colors.cyanAccent,
              decoration: InputDecoration(
                labelText: "Nama Aktivitas",
                labelStyle: TextStyle(color: Colors.white70),

                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white54),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.cyanAccent),
                ),
              ),
            ),

            SizedBox(height: 20),

            // 🔥 BUTTON SIMPAN
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  Navigator.pop(context, controller.text);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                foregroundColor: Colors.black,
              ),
              child: Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}