import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/tip_article.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<TipArticle>> fetchTips({int limit = 6}) async {
    try {
      final uri = Uri.parse('$_baseUrl/posts?_limit=$limit');
      final response = await http
          .get(
            uri,
            headers: {
              'Accept': 'application/json',
              'User-Agent': 'MyEnviApp/1.0',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
        return decoded
            .map((item) => TipArticle.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Gagal memuat data (Kode: ${response.statusCode})');
      }
    } on TimeoutException {
      throw Exception('Waktu koneksi habis');
    } catch (e) {
      throw Exception('Tidak dapat mengambil data tips: $e');
    }
  }
}