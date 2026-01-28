import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pokemon_getx/controller/getx_bindings/bindings.dart';
import 'package:pokemon_getx/controller/getx_bindings/getx_controller_const.dart';
import 'package:pokemon_getx/controller/pokemon_details_controller/pokemon_details_controller.dart';
import 'package:pokemon_getx/controller/pokemons_list_controller/pokemons_list_controller.dart';
import 'screen/landing_screen_view/pokemon_list_screen.dart';
import 'package:pokemon_getx/routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding:   ControllerBindings(),
      title: 'Pokemon',
      getPages: Routes.routes,
       home: const PokemonListScreen(),
      initialRoute: '/',
    );
  }
}