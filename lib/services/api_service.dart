import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/deputado.dart';

class ApiService {
  static const String baseUrl = 'https://dadosabertos.camara.leg.br/api/v2';

  static Future<List<Deputado>> fetchDeputados({String? uf, String? partido}) async {
    String url = '$baseUrl/deputados?ordem=ASC&ordenarPor=nome';
    if (uf != null && uf.isNotEmpty) url += '&siglaUf=$uf';
    if (partido != null && partido.isNotEmpty) url += '&siglaPartido=$partido';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> list = data['dados'];
      return list.map((json) => Deputado.fromJson(json)).toList();
    } else {
      throw Exception('Falha ao carregar lista de parlamentares');
    }
  }
}