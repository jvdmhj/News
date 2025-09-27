import 'dart:convert';

import 'package:http/http.dart' as http;
import 'news.dart';
class ApiService{
  final String apiKey='0be3d4d45053403b8ebd1be3e94eb096';
  final String baseUrl='https://newsapi.org/v2/top-headlines';

  Future<List<News>> fetchData({String country = 'us'})async{
    final url = Uri.parse('$baseUrl?country=$country&apiKey=$apiKey');
    final response=await http.get(url);

    if(response.statusCode == 200){
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List<dynamic> articles = data['articles'];
      return articles.map((json)=>News.fromJson(json)).toList().cast<News>();
    }else{
      throw Exception('failed to load news');
    }
  }
}