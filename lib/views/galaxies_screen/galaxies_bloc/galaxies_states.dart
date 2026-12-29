import 'package:samplefluttertvapp/data/models/galaxies/galaxies_data_model.dart';

enum GalaxiesStatus {
  initial,
  loading,
  loaded,
  error,
}

final class GalaxiesStates {
  String? error;
  int? statusCode;
  List<GalaxiesDataModel> galaxiesDataModelList;
  GalaxiesStatus galaxiesStatus;

  GalaxiesStates({
    this.error,
    this.statusCode,
    this.galaxiesDataModelList = const [],
    this.galaxiesStatus = GalaxiesStatus.initial,
  });

  GalaxiesStates copyWith({
    String? error,
    int? statusCode,
    List<GalaxiesDataModel>? galaxiesDataModelList,
    required GalaxiesStatus galaxiesStatus,
  }) {
    return GalaxiesStates(
      error: error ?? this.error,
      statusCode: statusCode ?? this.statusCode,
      galaxiesDataModelList:
      galaxiesDataModelList ?? this.galaxiesDataModelList,
      galaxiesStatus: galaxiesStatus,
    );
  }
}