import 'dart:convert';
import 'dart:io';
import '../models/post.dart';

class PostService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts() async {
    final client = HttpClient();
    try {
      final request = await client.getUrl(Uri.parse('$_baseUrl/posts'));
      final response = await request.close();

      if (response.statusCode != 200) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final body = await response.transform(utf8.decoder).join();
      final List<dynamic> jsonList = jsonDecode(body) as List<dynamic>;
      return jsonList
          .map((json) => Post.fromJson(json as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw Exception('No internet connection. Please check your network.');
    } on HttpException {
      throw Exception('Failed to reach the server. Try again later.');
    } on FormatException {
      throw Exception('Received malformed data from server.');
    } finally {
      client.close();
    }
  }
}

// Singleton accessor for convenience
final postService = PostService();
