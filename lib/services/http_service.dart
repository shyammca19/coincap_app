import 'package:dio/dio.dart';
import '../models/app_config.dart';
import 'package:get_it/get_it.dart';

class HttpService {
  final Dio dio = Dio();

  AppConfig? _appConfig;
  String? _baseUrl;

  HttpService() {
    //we registered this AppConfig class as singleton in main.dart file so we can use it here
    _appConfig = GetIt.instance.get<AppConfig>();
    _baseUrl = _appConfig!.COIN_API_BASE_URL;
    //print(_baseUrl);
  }

  Future<Response?> get(String path) async {
    try {
      String url = "$_baseUrl$path";
      //aditional dio get function properties to know see below
      //dio.get("", queryParameters: {"id": 1});
      //
      //dio.get("", options: Options(headers: {"API_KEY": ""}));
      //print(url);
      Response response = await dio.get(url);
      //print(response);
      return response;
    } catch (e) {
      print("HTTPService: Unable to perform get request");
      print(e);
    }
  }
}
