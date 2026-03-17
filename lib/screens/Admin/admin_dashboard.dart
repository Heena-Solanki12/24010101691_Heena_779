import 'package:clinic_queue_management/model/clinic_model.dart';
import 'package:clinic_queue_management/screens/Admin/myclinic.dart';
import 'package:clinic_queue_management/screens/Admin/users.dart';
import 'package:clinic_queue_management/services/api_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:clinic_queue_management/core/api_const.dart';
import 'package:http/http.dart' as http;

import '../../services/preference_services.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _currentIndex = 0;
  final List<Widget> _contentOptions = [
    const Myclinic(),
    const Users(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Color(0xff1b7f6b),
        title: Row(
          children: [
            Text(
              "Clinic Queue",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text("Admin", style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
        actions: [
          ElevatedButton(onPressed: (){
            setState(() {
              _currentIndex = 0;
            });
          }, child: Text("My Clinic")),
          ElevatedButton(onPressed: (){
            setState(() {
              _currentIndex = 1;
            });
          }, child: Text("Users")),
        ],
      ),
      body: _contentOptions[_currentIndex],
    );
  }
}
