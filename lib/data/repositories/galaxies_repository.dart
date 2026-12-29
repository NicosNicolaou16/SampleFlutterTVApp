import 'package:samplefluttertvapp/data/database/entities/galaxies_entity.dart';
import 'package:samplefluttertvapp/domain/remote/galaxies_service.dart';

class GalaxiesRepository {
  final GalaxiesService _galaxiesService = GalaxiesService();

  Future<List<GalaxiesEntity>> requestAndSaveDataLocal() async {
    List<GalaxiesEntity>? galaxiesEntityList =
    await _galaxiesService.getGalaxies();
    await saveGalaxiesOnLocalDatabase(galaxiesEntityList);
    return galaxiesEntityList;
  }

  Future<void> saveGalaxiesOnLocalDatabase(
      List<GalaxiesEntity>? galaxiesEntityList) async {
    if (galaxiesEntityList != null) {
      await GalaxiesEntity.saveGalaxies(galaxiesEntityList);
    }
  }
}