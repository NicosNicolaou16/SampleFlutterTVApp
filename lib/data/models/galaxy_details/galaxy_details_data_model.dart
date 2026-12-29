import 'package:samplefluttertvapp/data/database/entities/galaxies_entity.dart';

class GalaxyDetailsDataModel {
  final GalaxiesEntity galaxiesEntity;
  final GalaxyDetailsViewType galaxyDetailsViewType;

  GalaxyDetailsDataModel(this.galaxiesEntity, this.galaxyDetailsViewType);

  static Future<List<GalaxyDetailsDataModel>> createGalaxyDetailsDataModel(
      int galaxyId) async {
    List<GalaxyDetailsDataModel> galaxyDetailsDataModelList = [];

    GalaxiesEntity? galaxiesEntity =
    await GalaxiesEntity.getGalaxyById(galaxyId);

    if (galaxiesEntity != null) {
      galaxyDetailsDataModelList.add(GalaxyDetailsDataModel(
          galaxiesEntity, GalaxyDetailsViewType.photoViewType));
      galaxyDetailsDataModelList.add(GalaxyDetailsDataModel(
          galaxiesEntity, GalaxyDetailsViewType.infoViewType));
    }

    return galaxyDetailsDataModelList;
  }
}

enum GalaxyDetailsViewType {
  photoViewType,
  infoViewType,
}