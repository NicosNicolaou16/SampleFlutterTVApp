import 'package:samplefluttertvapp/data/models/galaxy_details/galaxy_details_data_model.dart';

enum GalaxyDetailsStatus {
  initial,
  loading,
  loaded,
  error,
}

class GalaxyDetailsStates {
  String? error;
  int? statusCode;
  List<GalaxyDetailsDataModel> galaxyDetailsDataModelList;
  GalaxyDetailsStatus galaxyDetailsStatus;

  GalaxyDetailsStates({
    this.error,
    this.statusCode,
    this.galaxyDetailsDataModelList = const [],
    this.galaxyDetailsStatus = GalaxyDetailsStatus.initial,
  });

  GalaxyDetailsStates copyWith({
    String? error,
    int? statusCode,
    List<GalaxyDetailsDataModel>? galaxyDetailsDataModelList,
    required GalaxyDetailsStatus galaxyDetailsStatus,
  }) {
    return GalaxyDetailsStates(
      error: error ?? this.error,
      statusCode: statusCode ?? this.statusCode,
      galaxyDetailsDataModelList:
      galaxyDetailsDataModelList ?? this.galaxyDetailsDataModelList,
      galaxyDetailsStatus: galaxyDetailsStatus,
    );
  }
}