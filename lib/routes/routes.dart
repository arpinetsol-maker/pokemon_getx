import 'package:get/get.dart';
import '../../screen/landing_screen_view/pokemon_list_screen.dart';
import 'package:pokemon_getx/screen/search/search_screen_view.dart';
import 'package:pokemon_getx/screen/landing_screen_view/pokemon_list_screen.dart';
import 'package:pokemon_getx/screen/details_screen/pokemon_details_screen.dart';
class Routes {
  static final routes = [

    GetPage(
      name: '/',
      transition: Transition.zoom,
      page: () => PokemonListScreen(),

    ),
    GetPage(
      name: '/search',
      transition: Transition.zoom,
      page: () => SearchScreen(),
    ),
    GetPage(
      name: '/pokemon-details',
      // transition: Transition.zoom,
      page: () => PokemonDetails(),
    ),

  ];
}