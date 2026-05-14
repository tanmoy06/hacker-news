import 'dart:convert';

import 'package:hacker_news/app/models/item_model.dart';
import 'package:http/http.dart' as http;

class NewsProvider {
  final String baseUrl = "hacker-news.firebaseio.com";

  Future<List<int>> fetchTopStories() async {
    final urlTop = Uri.https(baseUrl, "/v0/topstories.json");
    try {
      final response = await http.get(urlTop);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.cast<int>();
      }
    } catch (e) {
      print("Error fetching IDs: $e");
    }
    return [];
  }

  Future<ItemModel?> fetchItem(int id) async {
    final url = Uri.https(baseUrl, "/v0/item/$id.json");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);
        return ItemModel.fromJson(data);
      }
    } catch (e) {
      print("Error fetching item $id: $e");
    }
    return null;
  }
}
