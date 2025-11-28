import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../models/item_model.dart';

class ApiService {
  static const baseUrl = 'http://192.168.10.8:3000'; // Android emulator uses 10.0.2.2 for host machine. Use localhost for other cases.
  final storage = GetStorage();

  Future<String?> login(String username, String password) async {
    final url = Uri.parse('$baseUrl/auth/login');
    final res = await http.post(url, body: jsonEncode({'username': username, 'password': password}), headers: {'Content-Type':'application/json'});
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final token = data['token'];
      print(token);
      print(res.body);
      await storage.write('token', token);
      return token;
    } else {
      throw Exception('Login failed: ${res.body}');
    }
  }

  String? get token => storage.read('token');

  Map<String, String> get authHeader => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token'
  };

  Future<List<ItemModel>> getItems() async {
    final url = Uri.parse('$baseUrl/items');
    final res = await http.get(url, headers:{
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    });
    if (res.statusCode == 200) {
      final List json = jsonDecode(res.body);
      return json.map((e) => ItemModel.fromJson(e)).toList();
    } else {
      throw Exception('Fetch items failed: ${res.body}');
    }
  }
  //
  // Future<ItemModel> getItem(int id) async {
  //   final url = Uri.parse('$baseUrl/items/$id');
  //   final res = await http.get(url, headers: authHeader);
  //   if (res.statusCode == 200) return ItemModel.fromJson(jsonDecode(res.body));
  //   throw Exception('Get item failed');
  // }

  Future<ItemModel> createItem(String title, String description) async {
    final url = Uri.parse('$baseUrl/items');
    final res = await http.post(url, headers: authHeader, body: jsonEncode({'title': title, 'description': description}));
    if (res.statusCode == 201) return ItemModel.fromJson(jsonDecode(res.body));
    throw Exception('Create failed: ${res.body}');
  }

  Future<ItemModel> updateItem(int id, String title, String description) async {
    final url = Uri.parse('$baseUrl/items/$id');
    final res = await http.put(url, headers: authHeader, body: jsonEncode({'title': title, 'description': description}));
    if (res.statusCode == 200) return ItemModel.fromJson(jsonDecode(res.body));
    throw Exception('Update failed: ${res.body}');
  }

  Future<void> deleteItem(int id) async {
    final url = Uri.parse('$baseUrl/items/$id');
    final res = await http.delete(url, headers: authHeader);
    if (res.statusCode != 200) throw Exception('Delete failed: ${res.body}');
  }

  Future<void> logout() async {
    await storage.remove('token');
  }
}
