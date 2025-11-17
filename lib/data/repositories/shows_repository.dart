import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:testproject/data/dtos/shows_dto.dart';
import 'package:testproject/data/mappers/shows_mapper.dart';
import 'package:testproject/data/repositories/api_interface.dart';
import 'package:testproject/domain/models/card.dart';

class ShowRepository extends ApiInterface {
  static final Dio _dio = Dio()
    ..interceptors.add(PrettyDioLogger(requestHeader: true, requestBody: true));

  static const String _baseUrl = 'https://api.tvmaze.com';

  @override
  Future<List<CardData>?> loadData({
    String? q,
    OnErrorCallback? onError,
  }) async {
    try {
      late String url;
      Map<String, dynamic>? query;

      // Если есть поисковый запрос — используем /search/shows
      if (q != null && q.isNotEmpty) {
        url = '$_baseUrl/search/shows';
        query = {'q': q};
      } else {
        // Если q нет — просто получаем список шоу
        url = '$_baseUrl/shows';
      }

      final Response<dynamic> response = await _dio.get(
        url,
        queryParameters: query,
      );

      // Если поиск — ответ отличается по структуре
      if (q != null && q.isNotEmpty) {
        final List<ShowDto> dtoList = (response.data as List)
            .map((e) => ShowDto.fromJson(e as Map<String, dynamic>))
            .toList();

        final data = dtoList
            .map((e) => e.show?.toDomain())
            .whereType<CardData>()
            .toList();
        return data;
      } else {
        // Для /shows ответ — просто список шоу без "score"
        final List<ShowDataDto> dtoList = (response.data as List)
            .map((e) => ShowDataDto.fromJson(e as Map<String, dynamic>))
            .toList();

        final data = dtoList.map((e) => e.toDomain()).toList();
        return data;
      }
    } on DioException catch (e) {
      onError?.call(e.response?.statusMessage);
      return null;
    }
  }
}

