import 'dart:ui';
import 'package:flutter/material.dart';
import 'add_activity_page.dart';
import 'detail_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<String> activities = [
    "Belajar Flutter",
    "Olahraga",
    "Membaca Buku",
    "Ngoding Project",
    "Nonton Tutorial",
  ];

  void addActivity(String activity) {
    setState(() {
      activities.add(activity);
    });
  }

  @override
  Widget build(BuildContext context) {

    // 🔥 FIX: biar nggak crash kalau tidak ada data
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, String>?;

    final username = data?['username'] ?? "Guest";

    final width = MediaQuery.of(context).size.width;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.primaryColor,
        child: Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddActivityPage()),
          );

          if (result != null) {
            addActivity(result);
          }
        },
      ),

      body: Stack(
        children: [

          // 🌌 BACKGROUND
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black, Colors.blueGrey.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 💡 GLOW
          Positioned(top: -100, left: -100, child: _glow(theme.primaryColor)),
          Positioned(bottom: -120, right: -120, child: _glow(Colors.purpleAccent)),

          SafeArea(
            child: isLandscape
                ? Row(
                    children: [
                      Expanded(child: _buildHeader(username, theme)),
                      Expanded(child: _buildList(width, theme)),
                    ],
                  )
                : Column(
                    children: [
                      _buildHeader(username, theme),
                      Expanded(child: _buildList(width, theme)),
                    ],
                  ),
          )
        ],
      ),
    );
  }

  // 🔝 HEADER
  Widget _buildHeader(String username, ThemeData theme) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            "WELCOME, $username",
            style: theme.textTheme.titleLarge,
          ),
          SizedBox(height: 8),
          Text(
            "Your Activities",
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  // 📋 LIST
  Widget _buildList(double width, ThemeData theme) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: activities.length,
            itemBuilder: (context, index) {
              return _buildCard(activities[index], context, width, theme);
            },
          ),
        ),

        // LOGOUT
        Padding(
          padding: EdgeInsets.all(20),
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.logout),
            label: Text("LOGOUT"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              side: BorderSide(color: Colors.redAccent),
            ),
          ),
        )
      ],
    );
  }

  // 💎 CARD
  Widget _buildCard(
      String text, BuildContext context, double width, ThemeData theme) {
    return Center(
      child: Container(
        width: width > 600 ? 500 : width * 0.9,
        margin: EdgeInsets.symmetric(vertical: 8),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailPage(activity: text),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(15),
                  border:
                      Border.all(color: theme.primaryColor.withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: theme.primaryColor),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        text,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        color: Colors.white54, size: 16)
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 💡 GLOW
  Widget _glow(Color color) {
    return Container(
      width: 250,
      height: 250,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.6),
            blurRadius: 100,
            spreadRadius: 50,
          )
        ],
      ),
    );
  }
}