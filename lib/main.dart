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
  String _configContent = await rootBundle.loadString(
    "assets/config/main.json",
  );
  Map _configData = jsonDecode(_configContent);
  //print(_configData);
  GetIt.instance.registerSingleton<AppConfig>(
    AppConfig(COIN_API_BASE_URL: _configData["COIN_API_BASE_URL"]),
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
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: const Color.fromRGBO(88, 60, 197, 1.0),
      ),
      home: HomePage(),
    );
  }
}
