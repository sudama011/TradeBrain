import 'package:dio/dio.dart';
import 'package:trade_brain_app/features/signals/data/models/signal_model.dart';

abstract class SignalsRemoteDataSource {
  Future<List<SignalModel>> getSignals();
}

class SignalsRemoteDataSourceImpl implements SignalsRemoteDataSource {
  final Dio dio;

  SignalsRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<SignalModel>> getSignals() async {
    try {
      // Use 10.0.2.2 for Android Emulator, localhost for iOS
      const String baseUrl = 'http://10.0.2.2:8000';
      
      final response = await dio.get(
        '$baseUrl/api/v1/signals',
        options: Options(
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        if (data['status'] == 'success') {
          final signals = (data['data'] as List)
              .map((signal) => SignalModel.fromJson(signal as Map<String, dynamic>))
              .toList();
          return signals;
        } else {
          throw Exception('API returned non-success status');
        }
      } else {
        throw Exception('Failed to fetch signals: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}
