import 'dart:convert';

import 'package:coincap/models/app_config.dart';
import 'package:coincap/pages/home_page.dart';
import 'package:coincap/services/http_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); //make sure the binding with actual native code(its called bridge) is initialized...so we have the connection between flutter and the native code binding so we can read the files
  await loadConfig();
  registerHttpService();
  //await GetIt.instance.get<HttpService>().get("/coins/bitcoin");
  runApp(const MyApp());
}

//get the file from the disk
Future<void> loadConfig() async {
  String configContent = await rootBundle.loadString("assets/config/main.json");
  Map configData = jsonDecode(configContent);
  //print(_configData);
  GetIt.instance.registerSingleton<AppConfig>(
    AppConfig(COIN_API_BASE_URL: configData["COIN_API_BASE_URL"]),
  );
}

void registerHttpService() {
  GetIt.instance.registerSingleton<HttpService>(HttpService());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CoinCap',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromRGBO(83, 88, 206, 0.5),
        ),
        scaffoldBackgroundColor: Colors.black87,
      ),
      home: HomePage(),
    );
  }
}
