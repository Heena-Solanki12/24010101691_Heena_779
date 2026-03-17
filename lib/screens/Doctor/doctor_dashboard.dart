import 'package:adaptive_navbar/adaptive_navbar.dart';
import 'package:flutter/material.dart';

class DoctorDashboard extends StatefulWidget {
  const DoctorDashboard({super.key});

  @override
  State<DoctorDashboard> createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Color(0xff1b7f6b),
        title: Row(
          children: [
            Text("Clinic Queue", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
            SizedBox(width: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text("Student 1 Clinic", style: TextStyle(fontSize: 12),),
            ),
            SizedBox(width: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text("doctor", style: TextStyle(fontSize: 12),),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text("Today's Queue", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {},
            child: Text("Add Prescription", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {},
            child: Text("Add Report", style: TextStyle(color: Colors.white)),
          ),
          SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            child: Text("Logout"),
          ),
          SizedBox(width: 10)
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        
              Text(
                "Today's Queue",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1b7f6b),
                ),
              ),
        
              SizedBox(height: 20),
        
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: DataTable(
                    columns: [
                      DataColumn(label: Text("Token")),
                      DataColumn(label: Text("Patient")),
                      DataColumn(label: Text("Status")),
                      DataColumn(label: Text("Appointment ID")),
                      DataColumn(label: Text("Actions")),
                    ],
                    rows: [
                      DataRow(cells: [
                        DataCell(Text("1")),
                        DataCell(Text("arjun pat")),
        
                        DataCell(Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text("in_progress"),
                        )),
        
                        DataCell(Text("6")),
        
                        DataCell(Row(
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green),
                              onPressed: () {},
                              child: Text("Add medicine"),
                            ),
                            SizedBox(width: 10),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey),
                              onPressed: () {},
                              child: Text("Add report"),
                            ),
                          ],
                        )),
                      ])
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

