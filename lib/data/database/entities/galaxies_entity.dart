import 'package:drift/drift.dart';
import 'package:samplefluttertvapp/data/database/database.dart';
import 'package:samplefluttertvapp/data/database/entities/black_hole_entity.dart';
import 'package:samplefluttertvapp/data/database/entities/planets_entity.dart';

class GalaxiesEntity {
  int? id;
  String? name;
  String? galaxyType;
  String? image;
  BlackHoleEntity? blackHoleEntity;
  List<PlanetsEntity>? planetsEntityList;

  GalaxiesEntity({
    this.id,
    this.name,
    this.galaxyType,
    this.image,
    this.blackHoleEntity,
    this.planetsEntityList,
  });

  GalaxiesEntity.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    galaxyType = json["type"];
    image = json["image"];
    if (json["black_hole"] != null) {
      blackHoleEntity = BlackHoleEntity.fromJson(json["black_hole"]);
    }
    planetsEntityList = PlanetsEntity.fromJsonList(json["planets"]);
  }

  static List<GalaxiesEntity> fromJsonList(List? json) {
    List<GalaxiesEntity> galaxiesEntityList;
    if (json != null) {
      galaxiesEntityList =
          List<GalaxiesEntity>.from(json.map((e) => GalaxiesEntity.fromJson(e)))
              .toList();
    } else {
      return [];
    }
    return galaxiesEntityList;
  }

  GalaxiesCompanion toCompanion() {
    return GalaxiesCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ""),
      galaxyType: Value(galaxyType ?? ""),
      image: Value(image ?? ""),
    );
  }

  static Future<List<GalaxiesEntity>> saveGalaxies(
      List<GalaxiesEntity> galaxiesEntityList) async {
    AppDb appDb = AppDb.instance;
    await BlackHoleEntity.deleteAllBlackHoles(appDb);
    await PlanetsEntity.deleteAllPlanets(appDb);
    await Future.forEach(galaxiesEntityList,
            (GalaxiesEntity galaxiesEntity) async {
          BlackHoleEntity? blackHoleEntity = galaxiesEntity.blackHoleEntity;
          if (blackHoleEntity != null) {
            await BlackHoleEntity.saveBlackHole(
                blackHoleEntity, galaxiesEntity.id ?? -1);
          }
          List<PlanetsEntity>? planetsEntityList = galaxiesEntity.planetsEntityList;
          if (planetsEntityList != null) {
            await PlanetsEntity.savePlanets(
                planetsEntityList, galaxiesEntity.id ?? -1);
          }
          await appDb
              .into(appDb.galaxies)
              .insertOnConflictUpdate(galaxiesEntity.toCompanion());
        });
    return galaxiesEntityList;
  }

  static Future<List<GalaxiesEntity>> getAllGalaxies() async {
    AppDb appDb = AppDb.instance;
    List<GalaxiesTable> galaxiesTableList =
    await appDb.select(appDb.galaxies).get();
    List<GalaxiesEntity> galaxiesEntityList = [];
    await Future.forEach(galaxiesTableList,
            (GalaxiesTable galaxiesTable) async {
          BlackHoleEntity? blackHoleEntity =
          await BlackHoleEntity.getBlackHoleByGalaxyId(galaxiesTable.id);
          List<PlanetsEntity> planetsEntityList =
          await PlanetsEntity.getAllPlanetsByGalaxyId(galaxiesTable.id);
          GalaxiesEntity? galaxiesEntity =
          GalaxiesEntity.galaxiesTableConvertToGalaxiesEntity(
            galaxiesTable,
            blackHoleEntity,
            planetsEntityList,
          );
          if (galaxiesEntity != null) {
            galaxiesEntityList.add(galaxiesEntity);
          }
        });
    return galaxiesEntityList;
  }

  static Future<GalaxiesEntity?> getGalaxyById(int galaxyId) async {
    AppDb appDb = AppDb.instance;
    GalaxiesTable? galaxiesTable = await (appDb.select(appDb.galaxies)
      ..where((tbl) => tbl.id.equals(galaxyId)))
        .getSingleOrNull();
    GalaxiesEntity? galaxiesEntity;
    if (galaxiesTable != null) {
      BlackHoleEntity? blackHoleEntity =
      await BlackHoleEntity.getBlackHoleByGalaxyId(galaxiesTable.id);
      List<PlanetsEntity> planetsEntityList =
      await PlanetsEntity.getAllPlanetsByGalaxyId(galaxiesTable.id);
      galaxiesEntity = GalaxiesEntity.galaxiesTableConvertToGalaxiesEntity(
        galaxiesTable,
        blackHoleEntity,
        planetsEntityList,
      );
    }
    return galaxiesEntity;
  }

  static Future<List<GalaxiesEntity>> getGalaxiesByName(String name) async {
    AppDb appDb = AppDb.instance;
    List<GalaxiesTable> galaxiesTableList = await (appDb.select(appDb.galaxies)
      ..where((tbl) => tbl.name.like("%$name%")))
        .get();
    List<GalaxiesEntity> galaxiesEntityList = [];
    await Future.forEach(galaxiesTableList,
            (GalaxiesTable galaxiesTable) async {
          BlackHoleEntity? blackHoleEntity =
          await BlackHoleEntity.getBlackHoleByGalaxyId(galaxiesTable.id);
          List<PlanetsEntity> planetsEntityList =
          await PlanetsEntity.getAllPlanetsByGalaxyId(galaxiesTable.id);
          GalaxiesEntity? galaxiesEntity =
          GalaxiesEntity.galaxiesTableConvertToGalaxiesEntity(
            galaxiesTable,
            blackHoleEntity,
            planetsEntityList,
          );
          if (galaxiesEntity != null) {
            galaxiesEntityList.add(galaxiesEntity);
          }
        });
    return galaxiesEntityList;
  }

  static GalaxiesEntity? galaxiesTableConvertToGalaxiesEntity(
      GalaxiesTable? galaxiesTable,
      BlackHoleEntity? blackHoleEntity,
      List<PlanetsEntity>? planetsEntityList,
      ) {
    GalaxiesEntity? galaxiesEntity;
    if (galaxiesTable != null) {
      galaxiesEntity = GalaxiesEntity();
      galaxiesEntity.id = galaxiesTable.id;
      galaxiesEntity.name = galaxiesTable.name;
      galaxiesEntity.galaxyType = galaxiesTable.galaxyType;
      galaxiesEntity.image = galaxiesTable.image;
      galaxiesEntity.blackHoleEntity = blackHoleEntity;
      galaxiesEntity.planetsEntityList = planetsEntityList;
    }
    return galaxiesEntity;
  }
}