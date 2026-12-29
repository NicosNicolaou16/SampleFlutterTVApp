import 'package:samplefluttertvapp/data/database/entities/galaxies_entity.dart';

class GalaxiesDataModel {
  final List<GalaxiesInnerDataModel> galaxiesInnerDataModel;

  GalaxiesDataModel(this.galaxiesInnerDataModel);

  static Future<List<GalaxiesDataModel>> createGalaxiesDataModel(
      List<GalaxiesEntity> galaxiesEntityList) async {
    List<GalaxiesDataModel> galaxiesDataModelList = [];

    for (int i = 0; i < 10; i++) {
      List<GalaxiesInnerDataModel> galaxiesInnerList = [];
      galaxiesEntityList.forEach((galaxiesEntity) {
        galaxiesInnerList.add(GalaxiesInnerDataModel(galaxiesEntity));
      });
      galaxiesDataModelList.add(GalaxiesDataModel(galaxiesInnerList));
    }

    return galaxiesDataModelList;
  }
}

class GalaxiesInnerDataModel {
  final GalaxiesEntity galaxiesEntity;

  GalaxiesInnerDataModel(this.galaxiesEntity);
}