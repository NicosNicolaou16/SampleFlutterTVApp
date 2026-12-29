import 'package:drift/drift.dart';
import 'package:samplefluttertvapp/data/database/database.dart';

class PlanetsEntity {
  int? id;
  String? name;
  int? moons;
  String? image;
  int? galaxyId;

  PlanetsEntity({
    this.id,
    this.name,
    this.moons,
    this.image,
    this.galaxyId,
  });

  PlanetsEntity.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    moons = json["moons"];
    image = json["image"];
  }

  static List<PlanetsEntity> fromJsonList(List? json) {
    List<PlanetsEntity> planetsEntityList;
    if (json != null) {
      planetsEntityList =
          List<PlanetsEntity>.from(json.map((e) => PlanetsEntity.fromJson(e)))
              .toList();
    } else {
      return [];
    }
    return planetsEntityList;
  }

  PlanetsCompanion toCompanion(int galaxyId) {
    return PlanetsCompanion(
      id: Value(id ?? -1),
      name: Value(name ?? ""),
      moons: Value(moons ?? -1),
      image: Value(image ?? ""),
      galaxyId: Value(galaxyId),
    );
  }

  static Future<void> deleteAllPlanets(AppDb appDb) async {
    await appDb.delete(appDb.planets).go();
  }

  static Future<List<PlanetsEntity>> savePlanets(
      List<PlanetsEntity> planetsEntityList, int galaxyId) async {
    AppDb appDb = AppDb.instance;
    await Future.forEach(planetsEntityList,
            (PlanetsEntity planetsEntity) async {
          await appDb
              .into(appDb.planets)
              .insertOnConflictUpdate(planetsEntity.toCompanion(galaxyId));
        });
    return planetsEntityList;
  }

  static Future<List<PlanetsEntity>> getAllPlanetsByGalaxyId(
      int galaxyId) async {
    AppDb appDb = AppDb.instance;
    List<PlanetsTable> planetsTableList = await (appDb.select(appDb.planets)
      ..where((tbl) => tbl.galaxyId.equals(galaxyId)))
        .get();
    List<PlanetsEntity> planetsEntityList = [];
    await Future.forEach(planetsTableList, (PlanetsTable planetsTable) {
      PlanetsEntity? planetsEntity =
      PlanetsEntity.planetsTableConvertToPlanetsEntity(planetsTable);
      if (planetsEntity != null) {
        planetsEntityList.add(planetsEntity);
      }
    });
    return planetsEntityList;
  }

  static PlanetsEntity? planetsTableConvertToPlanetsEntity(
      PlanetsTable? planetsTable) {
    PlanetsEntity? planetsEntity;
    if (planetsTable != null) {
      planetsEntity = PlanetsEntity();
      planetsEntity.id = planetsTable.id;
      planetsEntity.name = planetsTable.name;
      planetsEntity.moons = planetsTable.moons;
      planetsEntity.image = planetsTable.image;
      planetsEntity.galaxyId = planetsTable.galaxyId;
    }
    return planetsEntity;
  }
}