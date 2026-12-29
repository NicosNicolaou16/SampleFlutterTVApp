import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:samplefluttertvapp/data/database/entities/galaxies_entity.dart';
import 'package:samplefluttertvapp/utils/apis/apis.dart';

class GalaxiesService {
  Future<List<GalaxiesEntity>> getGalaxies() async {
    return Dio()
        .get<String>(
      Api.galaxiesUrl,
      options: Options(responseType: ResponseType.plain),
    )
        .then((response) {
      if (response.statusCode! == 200) {
        // GitHub raw returns text/plain, so the JSON must be decoded here
        return GalaxiesEntity.fromJsonList(jsonDecode(response.data!));
      } else {
        return [];
      }
    });
  }
}
