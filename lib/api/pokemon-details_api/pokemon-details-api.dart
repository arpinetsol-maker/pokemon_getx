import 'package:http/http.dart' as http;
import 'package:pokemon_getx/modals/pokemons_list/pokemons_list_modals.dart';
import 'package:pokemon_getx/modals/pokemons_details/pokemons_details_modals.dart';
import 'package:get/get.dart';
import 'dart:convert';

class PokemonDetailsApi {
  static Future getPokemonDetails({String? number}) async {

    print('checking the details page number $number');
    try {
      final Uri url = Uri.parse('https://pokedex.alansantos.dev/api/pokemons/$number.json');
      final response = await http.get(url);


      // print('getting the response from the api ${response.statusCode}');

      if(response.statusCode == 200){
        final jsonData = json.decode(response.body);
        // debugPrint('checking the pokemon list api $jsonData');

        return response;
      }

    } catch (error){
      return error;
    }

  }
}