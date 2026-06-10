import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:task/api/FavItems.dart';



class PhotosRepository {
  final _baseUrl = 'https://jsonplaceholder.typicode.com/photos';

  Future<List<Photo>> fetchPhotos() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = await json.decode(response.body);
      return jsonList.map((json) => Photo.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch photos');
    }
  }
}
