import 'dart:ui';
import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool obscure = true;
  bool isLoading = false;

  late AnimationController _anim;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _anim =
        AnimationController(vsync: this, duration: Duration(milliseconds: 800));

    _fade = Tween(begin: 0.0, end: 1.0).animate(_anim);
    _slide = Tween(begin: Offset(0, 0.2), end: Offset.zero).animate(
        CurvedAnimation(parent: _anim, curve: Curves.easeOut));

    _anim.forward();
  }

  void handleLogin() async {
    String username = usernameController.text;
    String password = passwordController.text;

    // ❗ VALIDASI
    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Username dan Password wajib diisi!"),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // ⏳ LOADING
    setState(() => isLoading = true);
    await Future.delayed(Duration(seconds: 1));

    setState(() => isLoading = false);

    // 🚀 NAVIGASI (sesuai soal)
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardPage(),
        settings: RouteSettings(arguments: {
          "username": username,
          "password": password,
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

          Positioned(top: -100, left: -100, child: _glowCircle(Colors.cyanAccent)),
          Positioned(bottom: -120, right: -120, child: _glowCircle(Colors.purpleAccent)),

          Center(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: _buildCard(context),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: 320,
          padding: EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white24),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Icon(Icons.flutter_dash, size: 70, color: Colors.cyanAccent),

              SizedBox(height: 15),

              Text(
                "WELCOME BACK",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              SizedBox(height: 25),

              _inputField(
                controller: usernameController,
                label: "Username",
                icon: Icons.person,
                color: Colors.cyanAccent,
              ),

              SizedBox(height: 15),

              _inputField(
                controller: passwordController,
                label: "Password",
                icon: Icons.lock,
                color: Colors.purpleAccent,
                isPassword: true,
              ),

              SizedBox(height: 25),

              // 🔥 BUTTON LOGIN + LOADING
              GestureDetector(
                onTap: isLoading ? null : handleLogin,
                child: Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                      colors: [Colors.cyanAccent, Colors.purpleAccent],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyanAccent.withOpacity(0.6),
                        blurRadius: 20,
                      )
                    ],
                  ),
                  child: isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        )
                      : Text(
                          "LOGIN",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color color,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword ? obscure : false,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: color),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscure ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white54,
                ),
                onPressed: () {
                  setState(() => obscure = !obscure);
                },
              )
            : null,
        labelText: label,
        labelStyle: TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _glowCircle(Color color) {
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