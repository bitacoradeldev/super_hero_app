import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:super_hero_app/data/model/superhero_response.dart';

class Repository {
  Future<SuperheroResponse?> fetchSuperheroInfo(String name) async {
    final response = await http.get(
      Uri.parse(
        'https://superheroapi.com/api/500cf523d623f07e267bd517965a338a/search/$name',
      ),
    );

    print('Status code: ${response.statusCode}'); // Ver status
    print('Response body: ${response.body}'); // Ver respuesta completa

    if (response.statusCode == 200) {
      var decodedJson = jsonDecode(response.body);
      SuperheroResponse superheroResponse = SuperheroResponse.fromJson(
        decodedJson,
      );
      return superheroResponse;
    } else {
      return null;
    }
  }
}
