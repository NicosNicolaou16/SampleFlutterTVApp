import 'package:samplefluttertvapp/data/database/entities/galaxies_entity.dart';
import 'package:samplefluttertvapp/domain/remote/ships_service.dart';

class ShipsRepository {
  final ShipsService _shipsService = ShipsService();

  Future<List<ShipsEntity>> requestAndSaveDataLocal() async {
    List<ShipsEntity>? shipsEntityList = await _shipsService.getShips();
    await saveShipOnLocalDatabase(shipsEntityList);
    return shipsEntityList;
  }

  Future<void> saveShipOnLocalDatabase(
      List<ShipsEntity>? shipsEntityList) async {
    if (shipsEntityList != null) {
      await ShipsEntity.saveShips(shipsEntityList);
    }
  }
}
