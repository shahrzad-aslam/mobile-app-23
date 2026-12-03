import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenScreenState();
}

class _LoginScreenScreenState extends State<LoginScreen> {
  String playerName = '';
  String password = '';
  String _error = "";
  bool _isLoading = false;

  void _submitProfile() async {
    setState(() {
      _error = '';
      _isLoading = true;
    });
    if (playerName.trim().isNotEmpty && password.trim().isNotEmpty) {
      try {
        Dio authReq = Dio();
        Response response = await authReq.post(
            "https://uncover-secrets.pocketdev.online/api/login",
            data: {
              "email": playerName.trim(),
              "password": password.trim(),
            },
            options: Options(headers: {
              'Accept': 'application/json',
              'Content-type': 'application/json'
            }));

        if (response.statusCode == 200) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', response.data["token"]);
          await prefs.setString('email', response.data["user"]["email"]);
          await prefs.setString('display_name', response.data["user"]["display_name"]);
          await prefs.setString('avatar', response.data["user"]["profile_photo_path"]);

          if(mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Login successful"),
              ),
            );
          }
          
          print(response.data);

          context.go(PageNames.dashboard);

        }
      } on DioException catch (e) {
        if(e.type == DioExceptionType.connectionError) {
          setState(() {
            _error = "Check your internet";
          });
        } else if(e.type == DioExceptionType.connectionTimeout ||
                  e.type == DioExceptionType.receiveTimeout) {
            setState(() {
              _error = "Server unreachable, try again!";
            });
        } else if(e.response?.statusCode == 401 || e.response?.statusCode == 422) {
          setState(() {
              _error = e.response?.data["error"] ?? "Invalid username or password";
          });
        } else {
          setState(() {
              _error = e.toString();
          });
        }
        print(e);
      } catch (e) {
        setState(() {
            _error = e.toString();
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }

    } else {
      setState(() {
        _error = 'Please enter username and password';
      });
    }

    
    if(_error.isNotEmpty && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_error),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
    
  }

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF0F172A); // Dark tactical slate
    const primaryColor = Colors.cyanAccent;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: primaryColor.withOpacity(0.1),
                    border: Border.all(
                        color: primaryColor.withOpacity(0.3), width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.15),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.person_pin_circle_rounded,
                    size: 70,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 24),
                
                const Text(
                  'LOGIN',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 2.0,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Begin tracking campus secrets.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white54,
                  ),
                ),
                if (_isLoading) 
                   LinearProgressIndicator(minHeight: 3),
                const SizedBox(height: 40),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      playerName = value;
                    });
                  },
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Enter Your Name',
                    labelStyle: const TextStyle(color: Colors.white70),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.white24),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          const BorderSide(color: primaryColor, width: 2),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    prefixIcon:
                        const Icon(Icons.badge_rounded, color: primaryColor),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      password = value;
                    });
                  },
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Enter Your Password',
                    labelStyle: TextStyle(color: Colors.white70),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.white24),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:
                          const BorderSide(color: primaryColor, width: 2),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    prefixIcon: const Icon(Icons.password, color: primaryColor),
                  ),
                ),
                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submitProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isLoading ? 
                      CircularProgressIndicator(
                        strokeWidth: 2,
                      ) :
                      Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                      ),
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
