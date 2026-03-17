import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/api_const.dart';
import '../../model/user_model.dart';
import '../../services/api_services.dart';
import '../../services/preference_services.dart';

class Users extends StatefulWidget {
  const Users({super.key});

  @override
  State<Users> createState() => _UsersState();
}

class _UsersState extends State<Users> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _roleController = TextEditingController();
  final _phoneController = TextEditingController();

  ApiServices apiServices = ApiServices();
  List<UserModel> userList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getUsers();
  }

  Future<void> getUsers() async {
    setState(() => isLoading = true);

    try {
      http.Response response = await apiServices.get(
        usersEndPoint,
        headers: {
          'Authorization':
          'Bearer ${await PreferenceServices().getToken()}',
        },
      );

      List data = jsonDecode(response.body);

      setState(() {
        userList = data.map((e) => UserModel.fromJson(e)).toList();
      });
    } catch (e) {
      debugPrint("Error fetching users: $e");
    }

    setState(() => isLoading = false);
  }

  Future<void> addUser() async {
    try {
      http.Response response = await apiServices.postAPI(
        usersEndPoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
          'Bearer ${await PreferenceServices().getToken()}',
        },
        body: jsonEncode({
          "name": _nameController.text,
          "email": _emailController.text,
          "password": _passwordController.text,
          "role": _roleController.text,
          "phone": _phoneController.text,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User added successfully")),
        );

        _nameController.clear();
        _emailController.clear();
        _passwordController.clear();
        _roleController.clear();
        _phoneController.clear();

        getUsers();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed: ${response.body}")),
        );
      }
    } catch (e) {
      debugPrint("Error adding user: $e");
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _roleController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Clinic Users",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      "Add Receptionist / Doctor / Patient",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),


                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (v) =>
                      v!.isEmpty ? "Enter name" : null,
                    ),


                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(labelText: 'Email'),
                      validator: (v) =>
                      v!.isEmpty ? "Enter email" : null,
                    ),


                    TextFormField(
                      controller: _passwordController,
                      decoration: const InputDecoration(labelText: 'Password'),
                      validator: (v) =>
                      v!.isEmpty ? "Enter password" : null,
                    ),


                    TextFormField(
                      controller: _roleController,
                      decoration: const InputDecoration(labelText: 'Role'),
                      validator: (v) =>
                      v!.isEmpty ? "Enter role" : null,
                    ),


                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(labelText: 'Phone'),
                      validator: (v) =>
                      v!.isEmpty ? "Enter phone" : null,
                    ),

                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          addUser();
                        }
                      },
                      child: const Text("Add User"),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const Text(
            "Users in this Clinic",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xff1b7f6b),
            ),
          ),


          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text("Name")),
                  DataColumn(label: Text("Email")),
                  DataColumn(label: Text("Role")),
                  DataColumn(label: Text("Phone")),
                ],
                rows: userList.map((user) {
                  return DataRow(cells: [
                    DataCell(Text(user.name ?? "")),
                    DataCell(Text(user.email ?? "")),
                    DataCell(Text(user.role ?? "")),
                    DataCell(Text(user.phone ?? "")),
                  ]);
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}