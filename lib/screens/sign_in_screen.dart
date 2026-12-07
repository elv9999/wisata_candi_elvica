import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  //TODO 1: Inisiasi State
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _errorText = "";
  bool _obscurePassword = true;
  bool _isSignedIn = false;

  //TODO 2: Buat Method _signIn

  void _signIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String savedUsername = prefs.getString("username") ?? "";
    final String savedPassword = prefs.getString("password") ?? "";
    final String enteredUsername = _usernameController.text.trim();
    final String enteredPassword = _passwordController.text.trim();

    if (!mounted) return;

    setState(() {
      // Memeriksa input yang kosong.
      if (enteredUsername.isEmpty || enteredPassword.isEmpty) {
        _errorText = "Username dan password wajib diisi!";
        _isSignedIn = false;
      }
      // Memeriksa apakah akun sudah tersimpan.
      else if (savedUsername.isEmpty || savedPassword.isEmpty) {
        _errorText = "Akun belum terdaftar. Silakan daftar terlebih dahulu!";
        _isSignedIn = false;
      }
      // Sign in berhasil jika username dan password sesuai.
      else if (enteredUsername == savedUsername &&
          enteredPassword == savedPassword) {
        _errorText = "";
        _isSignedIn = true;
      }
      // Sign in gagal jika data tidak sesuai.
      else {
        _errorText = "Username atau password salah!";
        _isSignedIn = false;
      }
    });

    if (_isSignedIn) {
      Navigator.pushReplacementNamed(context, '/homescreen');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign In")),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 16.0),
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 16.0),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    errorText: _errorText.isNotEmpty ? _errorText : null,
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                  ),
                  obscureText: _obscurePassword,
                ),
                SizedBox(height: 16.0),
                ElevatedButton(onPressed: _signIn, child: Text('Sign In')),
                SizedBox(height: 15),
                RichText(
                  text: TextSpan(
                    text: "Belum punya akun? ",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                    children: <TextSpan>[
                      TextSpan(
                        text: "Daftar disini",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.purple,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(context, "/signup");
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
