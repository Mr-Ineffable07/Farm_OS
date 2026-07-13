import 'package:dio/dio.dart';
import '../domain/equipment_model.dart';

class EquipmentApi {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8000',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  Future<List<EquipmentModel>> listEquipment({
    String? category,
    String? district,
  }) async {
    final queryParameters = <String, dynamic>{};

    if (category != null && category.isNotEmpty) {
      queryParameters['category'] = category;
    }

    if (district != null && district.isNotEmpty) {
      queryParameters['district'] = district;
    }

    final response = await _dio.get(
      '/equipment/',
      queryParameters: queryParameters,
    );

    final list = response.data as List<dynamic>;
    return list
        .map((e) => EquipmentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<EquipmentModel> createEquipment({
    required String ownerId,
    required Map<String, dynamic> data,
  }) async {
    final response = await _dio.post(
      '/equipment/',
      queryParameters: {'owner_id': ownerId},
      data: data,
    );
    return EquipmentModel.fromJson(response.data as Map<String, dynamic>);
  }
}
