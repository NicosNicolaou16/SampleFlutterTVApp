import 'package:drift/drift.dart';
import 'package:samplefluttertvapp/data/database/database.dart';

class BlackHoleEntity {
  int? id;
  String? name;
  double? massSolar;
  String? image;
  int? galaxyId;

  BlackHoleEntity({
    this.id,
    this.name,
    this.massSolar,
    this.image,
    this.galaxyId,
  });

  BlackHoleEntity.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    massSolar = (json["mass_solar"] as num?)?.toDouble();
    image = json["image"];
  }

  BlackHoleCompanion toCompanion(int galaxyId) {
    return BlackHoleCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ""),
      massSolar: Value(massSolar ?? -1),
      image: Value(image ?? ""),
      galaxyId: Value(galaxyId),
    );
  }

  static Future<void> deleteAllBlackHoles(AppDb appDb) async {
    await appDb.delete(appDb.blackHole).go();
  }

  static Future<BlackHoleEntity> saveBlackHole(
      BlackHoleEntity blackHoleEntity, int galaxyId) async {
    AppDb appDb = AppDb.instance;
    await appDb
        .into(appDb.blackHole)
        .insertOnConflictUpdate(blackHoleEntity.toCompanion(galaxyId));
    return blackHoleEntity;
  }

  static Future<BlackHoleEntity?> getBlackHoleByGalaxyId(int galaxyId) async {
    AppDb appDb = AppDb.instance;
    BlackHoleTable? blackHoleTable = await (appDb.select(appDb.blackHole)
      ..where((tbl) => tbl.galaxyId.equals(galaxyId)))
        .getSingleOrNull();
    BlackHoleEntity? blackHoleEntity;
    if (blackHoleTable != null) {
      blackHoleEntity =
          BlackHoleEntity.blackHoleTableConvertToBlackHoleEntity(
              blackHoleTable);
    }
    return blackHoleEntity;
  }

  static BlackHoleEntity? blackHoleTableConvertToBlackHoleEntity(
      BlackHoleTable? blackHoleTable) {
    BlackHoleEntity? blackHoleEntity;
    if (blackHoleTable != null) {
      blackHoleEntity = BlackHoleEntity();
      blackHoleEntity.id = blackHoleTable.id;
      blackHoleEntity.name = blackHoleTable.name;
      blackHoleEntity.massSolar = blackHoleTable.massSolar;
      blackHoleEntity.image = blackHoleTable.image;
      blackHoleEntity.galaxyId = blackHoleTable.galaxyId;
    }
    return blackHoleEntity;
  }
}