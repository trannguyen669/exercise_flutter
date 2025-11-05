import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  // ⚠️ QUAN TRỌNG: Bạn cần đăng ký API key miễn phí tại https://openweathermap.org/api
  // 1. Truy cập https://openweathermap.org/api
  // 2. Đăng ký tài khoản miễn phí
  // 3. Vào API Keys và copy API key của bạn
  // 4. Thay thế 'YOUR_API_KEY_HERE' bên dưới bằng API key của bạn
  static const String _apiKey = '81e0735044365e3c2f9d677a1a7fed70';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<WeatherModel> getWeatherByLocation(
    double latitude,
    double longitude,
  ) async {
    final url = Uri.parse(
      '$_baseUrl/weather?lat=$latitude&lon=$longitude&appid=$_apiKey&units=metric&lang=vi',
    );

    // Kiểm tra nếu API key chưa được cập nhật
    if (_apiKey == 'YOUR_API_KEY_HERE') {
      throw Exception(
        '⚠️ Vui lòng cập nhật API key!\n\n'
        '1. Truy cập https://openweathermap.org/api\n'
        '2. Đăng ký tài khoản miễn phí\n'
        '3. Copy API key và thay vào file lib/services/weather_service.dart\n'
        '   (thay thế YOUR_API_KEY_HERE)',
      );
    }

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final cityName = jsonData['name'] as String;
        return WeatherModel.fromJson(jsonData, cityName);
      } else if (response.statusCode == 401) {
        throw Exception(
          'API key không hợp lệ!\n\n'
          'Vui lòng kiểm tra lại API key trong file lib/services/weather_service.dart\n'
          'Đăng ký API key miễn phí tại: https://openweathermap.org/api',
        );
      } else {
        throw Exception(
          'Không thể lấy dữ liệu thời tiết (Mã lỗi: ${response.statusCode})',
        );
      }
    } catch (e) {
      if (e.toString().contains('API key')) {
        rethrow;
      }
      throw Exception('Lỗi kết nối: $e');
    }
  }

  Future<WeatherModel> getWeatherByCityName(String cityName) async {
    if (_apiKey == 'YOUR_API_KEY_HERE') {
      throw Exception(
        '⚠️ Vui lòng cập nhật API key!\n\n'
        '1. Truy cập https://openweathermap.org/api\n'
        '2. Đăng ký tài khoản miễn phí\n'
        '3. Copy API key và thay vào file lib/services/weather_service.dart\n'
        '   (thay thế YOUR_API_KEY_HERE)',
      );
    }

    final url = Uri.parse(
      '$_baseUrl/weather?q=$cityName&appid=$_apiKey&units=metric&lang=vi',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return WeatherModel.fromJson(jsonData, cityName);
      } else {
        throw Exception('Không tìm thấy thành phố: $cityName');
      }
    } catch (e) {
      if (e.toString().contains('API key')) {
        rethrow;
      }
      throw Exception('Lỗi kết nối: $e');
    }
  }
}
