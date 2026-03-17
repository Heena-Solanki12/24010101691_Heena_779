import 'dart:convert';

import 'package:clinic_queue_management/services/preference_services.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class JwtTokenServices {
  JwtTokenServices._();

  static Future<dynamic> getJWTToken() async {
    String token = await PreferenceServices().getToken();
    return JwtDecoder.isExpired(token) ? null : JwtDecoder.decode(token);
  }

  static Future<String?> userRole() async {
    String token = await PreferenceServices().getToken();
    if(JwtDecoder.isExpired(token)){
      return null;
    }else{
      return JwtDecoder.decode(token)['role'];
    }
  }


}