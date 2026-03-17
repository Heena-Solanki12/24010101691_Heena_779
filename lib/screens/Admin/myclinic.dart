import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/api_const.dart';
import '../../model/clinic_model.dart';
import '../../services/api_services.dart';
import '../../services/preference_services.dart';

class Myclinic extends StatefulWidget {
  const Myclinic({super.key});

  @override
  State<Myclinic> createState() => _MyclinicState();
}

class _MyclinicState extends State<Myclinic> {

  ApiServices apiServices = ApiServices();
  List<ClinicModel> clinicList = [];

  void initState() {
    super.initState();
    getClinicInfo();
  }

  Future<void> getClinicInfo() async {
    http.Response response = await apiServices.get(
      myClinicEndPoint,
      headers: {
        'Authorization': 'Bearer ${await PreferenceServices().getToken()}',
      },
    );
    ClinicModel model = clinicModelFromJson(response.body);
    print(model);
    setState(() {
      clinicList.add(model);
    });
    print(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(80.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My Clinic",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xff1b7f6b),
            ),
          ),

          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: clinicList.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 16.0),
                  child: ListTile(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          clinicList[index].name ?? "",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "Clinic Code: ${clinicList[index].code} ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Share this code with patients, doctor and receptionists so they can register  and join your clinic.",
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          "Users: ${clinicList[index].userCount
                              .toString()} , Appointments: ${clinicList[index]
                              .appointmentCount.toString()}",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
