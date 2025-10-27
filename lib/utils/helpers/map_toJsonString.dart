// ignore_for_file: file_names

import 'dart:convert';

String mapToJsonString(Map<String, dynamic> request){
  final String jsonString = jsonEncode(request).toString();
  return jsonString;
}
String mapToJsonStringPretty(Map<String, dynamic> request){
  final String jsonString = jsonEncode(request);
  final dynamic prettyJson = const JsonEncoder.withIndent('  ').convert(jsonDecode(jsonString));
  return prettyJson;
}