import 'package:dio/dio.dart';
import 'package:nasa_apod_application/models/nasa_apod_model.dart';

class NasaApodApi {
  final String _apiKey = 'xxmqdFWc12nzjYKKoEZhHptntvJZUSzfNu9Q8YGU';
  final String _baseUrl = 'https://api.nasa.gov/planetary/apod';

  Future<NasaApodModel> fetchPictureOfDay() async {
    final dio = Dio();
    final response = await dio.get('$_baseUrl?api_key=$_apiKey&thumbs=true');

    if (response.statusCode != 200) {
      // ignore: avoid_print
      print('Request Failed with Status ${response.statusCode}');
    }
    return NasaApodModel.fromJson(response.data);
  }
}
