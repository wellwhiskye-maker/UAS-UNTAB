import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constant.dart';

class ApiService {
  // ================= LOGIN =================
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("${Constant.baseUrl}/login"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }

  // ================= GET MAHASISWA =================
  static Future<List<dynamic>> getMahasiswa() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString("token") ?? "";

    final response = await http.get(
      Uri.parse("${Constant.baseUrl}/mahasiswa"),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );

    return jsonDecode(response.body);
  }

  // ================= TAMBAH MAHASISWA =================
  static Future<Map<String, dynamic>> tambahMahasiswa(
    String nim,
    String nama,
    String prodi,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString("token") ?? "";

    final response = await http.post(
      Uri.parse("${Constant.baseUrl}/mahasiswa"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"nim": nim, "nama": nama, "prodi": prodi}),
    );

    return jsonDecode(response.body);
  }

  // ================= UPDATE MAHASISWA =================
  static Future<Map<String, dynamic>> updateMahasiswa(
    int id,
    String nim,
    String nama,
    String prodi,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString("token") ?? "";

    final response = await http.put(
      Uri.parse("${Constant.baseUrl}/mahasiswa/$id"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"nim": nim, "nama": nama, "prodi": prodi}),
    );

    return jsonDecode(response.body);
  }

  // ================= HAPUS MAHASISWA =================
  static Future<Map<String, dynamic>> hapusMahasiswa(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString("token") ?? "";

    final response = await http.delete(
      Uri.parse("${Constant.baseUrl}/mahasiswa/$id"),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );

    return jsonDecode(response.body);
  }

  // ================= GET DOSEN =================
  static Future<List<dynamic>> getDosen() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString("token") ?? "";

    final response = await http.get(
      Uri.parse("${Constant.baseUrl}/dosen"),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> tambahDosen(
    String nidn,
    String nama,
    String bidang,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("token") ?? "";

    final response = await http.post(
      Uri.parse("${Constant.baseUrl}/dosen"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"nidn": nidn, "nama": nama, "bidang": bidang}),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> updateDosen(
    int id,
    String nidn,
    String nama,
    String bidang,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("token") ?? "";

    final response = await http.put(
      Uri.parse("${Constant.baseUrl}/dosen/$id"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"nidn": nidn, "nama": nama, "bidang": bidang}),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> hapusDosen(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString("token") ?? "";

    final response = await http.delete(
      Uri.parse("${Constant.baseUrl}/dosen/$id"),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );

    return jsonDecode(response.body);
  }

  static Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String token = prefs.getString("token") ?? "";

    await http.post(
      Uri.parse("${Constant.baseUrl}/logout"),
      headers: {"Accept": "application/json", "Authorization": "Bearer $token"},
    );
  }
}
