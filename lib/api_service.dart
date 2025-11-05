import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = 'http://192.168.1.7:3000/api';




Future<Map<String, dynamic>> registerCustomer(Map<String, dynamic> data) async {
  final response = await http.post(
    Uri.parse('$baseUrl/customers/register'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(data),
  );
  return jsonDecode(response.body);
}

Future<Map<String, dynamic>> loginCustomer(String accountNumber, String password) async {
  final response = await http.post(
    Uri.parse('$baseUrl/customers/login'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'account_number': accountNumber, 'password': password}),
  );
  return jsonDecode(response.body);
}


Future<Map<String, dynamic>> addTransaction(Map<String, dynamic> data) async {
  final response = await http.post(
    Uri.parse('$baseUrl/transactions/add'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(data),
  );
  return jsonDecode(response.body);
}

Future<Map<String, dynamic>> getTransactions(String accountNumber) async {
  final response = await http.get(
    Uri.parse('$baseUrl/transactions/$accountNumber'),
    headers: {'Content-Type': 'application/json'},
  );
  return jsonDecode(response.body);
}

Future<Map<String, dynamic>> getCustomerDetails(String accountNumber) async {
  final response = await http.get(
    Uri.parse('$baseUrl/customers/$accountNumber'),
    headers: {'Content-Type': 'application/json'},
  );
  return jsonDecode(response.body);
}
