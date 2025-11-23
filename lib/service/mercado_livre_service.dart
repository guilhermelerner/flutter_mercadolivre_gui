import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:translator/translator.dart'; 

class MercadoLivreService {
  final String _baseUrl = "https://dummyjson.com/products"; 
  final GoogleTranslator translator = GoogleTranslator();

  Future<Map<String, dynamic>> searchProducts(String query) async {
    if (query.isEmpty) return {};
    
    String termoEmIngles = query;
    try {
      var translation = await translator.translate(query, from: 'pt', to: 'en');
      termoEmIngles = translation.text;
    } catch (e) {
      print("Erro na tradução: $e");
    }

    final uri = Uri.parse("$_baseUrl/search?q=$termoEmIngles");
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Erro: ${response.statusCode}");
    }
  }
  Future<Map<String, dynamic>> getFeaturedProducts() async {

    final uri = Uri.parse("$_baseUrl?limit=20"); 
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Erro ao carregar destaques");
    }
  }
}