import 'dart:convert';

import 'package:clinic_queue_management/screens/Admin/admin_dashboard.dart';
import 'package:clinic_queue_management/services/api_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../core/api_const.dart';
import '../services/jwt_token_services.dart';
import '../services/preference_services.dart';
import 'Doctor/doctor_dashboard.dart';
import 'Receptionist/receptionist_dashboard.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  ApiServices apiServices = ApiServices();

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    final email = emailController.text.toString();
    final password = passwordController.text.toString();

    http.Response response = await apiServices.post(loginEndPoint, {
      'email': email,
      'password': password,
    });

    if (response.statusCode == 200) {
      Map<String, dynamic> loginData = jsonDecode(response.body);
      await PreferenceServices().saveToken(loginData['token']);
      String? userRole = await JwtTokenServices.userRole();

      if (userRole != null) {
        if (userRole == 'admin') {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return AdminDashboard();
              },
            ),
          );
        }else if(userRole == 'doctor'){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return DoctorDashboard();
              },
            ),
          );
        }else if(userRole == 'receptionist'){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return ReceptionistDashboard();
              },
            ),
          );
        }else if(userRole == 'patient'){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return DoctorDashboard();
              },
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Center(
        child: Form(
          key: _formKey,
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black.withOpacity(0.05),
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Title
                const Text(
                  "Welcome back",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Please enter your details",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 30),

                /// Email
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Email",
                    filled: true,
                    fillColor: const Color(0xFFF8F9FA),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your username';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// Password
                TextFormField(
                  obscureText: true,
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: "Password",
                    filled: true,
                    fillColor: const Color(0xFFF8F9FA),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// Remember + Forgot
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(value: false, onChanged: (v) {}),
                        const Text("Remember for 30 days"),
                      ],
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Forgot password"),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// Sign In Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _submitForm,
                    child: const Text(
                      "Sign In",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// Sign up link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        "Sign up",
                        style: TextStyle(
                          color: Color(0xFF3B82F6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
