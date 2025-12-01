import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/books.model.dart';

Future<List<Book>> fetchBooks() async {
  final response = await http.get(Uri.parse('https://www.dbooks.org/api/recent'));

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic> booksJson = data['books'];
    return booksJson.map((json) => Book.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load books');
  }
}
