import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mobile_development_project/Models/sight.dart';

Future<List<Sight>> fetchAllSights() async{
  final response = await http
      .get(Uri.parse('http://10.0.2.2:8082/sight/all'))
      .timeout(const Duration(seconds: 5));
  if(response.statusCode == 200) {
    List<dynamic> jsonList = jsonDecode(response.body);
    return jsonList.map((json) => Sight.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load sights');
  }
}