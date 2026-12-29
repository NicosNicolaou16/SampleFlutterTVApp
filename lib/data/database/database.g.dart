// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class Galaxies extends Table with TableInfo<Galaxies, GalaxiesTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Galaxies(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _galaxyTypeMeta =
      const VerificationMeta('galaxyType');
  late final GeneratedColumn<String> galaxyType = GeneratedColumn<String>(
      'galaxy_type', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  @override
  List<GeneratedColumn> get $columns => [id, name, galaxyType, image];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'galaxies';
  @override
  VerificationContext validateIntegrity(Insertable<GalaxiesTable> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('galaxy_type')) {
      context.handle(
          _galaxyTypeMeta,
          galaxyType.isAcceptableOrUnknown(
              data['galaxy_type']!, _galaxyTypeMeta));
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GalaxiesTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GalaxiesTable(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      galaxyType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}galaxy_type']),
      image: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image']),
    );
  }

  @override
  Galaxies createAlias(String alias) {
    return Galaxies(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class GalaxiesTable extends DataClass implements Insertable<GalaxiesTable> {
  final int id;
  final String? name;
  final String? galaxyType;
  final String? image;
  const GalaxiesTable(
      {required this.id, this.name, this.galaxyType, this.image});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || galaxyType != null) {
      map['galaxy_type'] = Variable<String>(galaxyType);
    }
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<String>(image);
    }
    return map;
  }

  GalaxiesCompanion toCompanion(bool nullToAbsent) {
    return GalaxiesCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      galaxyType: galaxyType == null && nullToAbsent
          ? const Value.absent()
          : Value(galaxyType),
      image:
          image == null && nullToAbsent ? const Value.absent() : Value(image),
    );
  }

  factory GalaxiesTable.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GalaxiesTable(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      galaxyType: serializer.fromJson<String?>(json['galaxy_type']),
      image: serializer.fromJson<String?>(json['image']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String?>(name),
      'galaxy_type': serializer.toJson<String?>(galaxyType),
      'image': serializer.toJson<String?>(image),
    };
  }

  GalaxiesTable copyWith(
          {int? id,
          Value<String?> name = const Value.absent(),
          Value<String?> galaxyType = const Value.absent(),
          Value<String?> image = const Value.absent()}) =>
      GalaxiesTable(
        id: id ?? this.id,
        name: name.present ? name.value : this.name,
        galaxyType: galaxyType.present ? galaxyType.value : this.galaxyType,
        image: image.present ? image.value : this.image,
      );
  GalaxiesTable copyWithCompanion(GalaxiesCompanion data) {
    return GalaxiesTable(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      galaxyType:
          data.galaxyType.present ? data.galaxyType.value : this.galaxyType,
      image: data.image.present ? data.image.value : this.image,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GalaxiesTable(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('galaxyType: $galaxyType, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, galaxyType, image);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GalaxiesTable &&
          other.id == this.id &&
          other.name == this.name &&
          other.galaxyType == this.galaxyType &&
          other.image == this.image);
}

class GalaxiesCompanion extends UpdateCompanion<GalaxiesTable> {
  final Value<int> id;
  final Value<String?> name;
  final Value<String?> galaxyType;
  final Value<String?> image;
  const GalaxiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.galaxyType = const Value.absent(),
    this.image = const Value.absent(),
  });
  GalaxiesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.galaxyType = const Value.absent(),
    this.image = const Value.absent(),
  });
  static Insertable<GalaxiesTable> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? galaxyType,
    Expression<String>? image,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (galaxyType != null) 'galaxy_type': galaxyType,
      if (image != null) 'image': image,
    });
  }

  GalaxiesCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<String?>? galaxyType,
      Value<String?>? image}) {
    return GalaxiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      galaxyType: galaxyType ?? this.galaxyType,
      image: image ?? this.image,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (galaxyType.present) {
      map['galaxy_type'] = Variable<String>(galaxyType.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GalaxiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('galaxyType: $galaxyType, ')
          ..write('image: $image')
          ..write(')'))
        .toString();
  }
}

class BlackHole extends Table with TableInfo<BlackHole, BlackHoleTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  BlackHole(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _massSolarMeta =
      const VerificationMeta('massSolar');
  late final GeneratedColumn<double> massSolar = GeneratedColumn<double>(
      'mass_solar', aliasedName, true,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _galaxyIdMeta =
      const VerificationMeta('galaxyId');
  late final GeneratedColumn<int> galaxyId = GeneratedColumn<int>(
      'galaxy_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL UNIQUE REFERENCES galaxies(id)');
  @override
  List<GeneratedColumn> get $columns => [id, name, massSolar, image, galaxyId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'black_hole';
  @override
  VerificationContext validateIntegrity(Insertable<BlackHoleTable> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('mass_solar')) {
      context.handle(_massSolarMeta,
          massSolar.isAcceptableOrUnknown(data['mass_solar']!, _massSolarMeta));
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    }
    if (data.containsKey('galaxy_id')) {
      context.handle(_galaxyIdMeta,
          galaxyId.isAcceptableOrUnknown(data['galaxy_id']!, _galaxyIdMeta));
    } else if (isInserting) {
      context.missing(_galaxyIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BlackHoleTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BlackHoleTable(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      massSolar: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}mass_solar']),
      image: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image']),
      galaxyId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}galaxy_id'])!,
    );
  }

  @override
  BlackHole createAlias(String alias) {
    return BlackHole(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class BlackHoleTable extends DataClass implements Insertable<BlackHoleTable> {
  final int id;
  final String? name;
  final double? massSolar;
  final String? image;
  final int galaxyId;
  const BlackHoleTable(
      {required this.id,
      this.name,
      this.massSolar,
      this.image,
      required this.galaxyId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || massSolar != null) {
      map['mass_solar'] = Variable<double>(massSolar);
    }
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<String>(image);
    }
    map['galaxy_id'] = Variable<int>(galaxyId);
    return map;
  }

  BlackHoleCompanion toCompanion(bool nullToAbsent) {
    return BlackHoleCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      massSolar: massSolar == null && nullToAbsent
          ? const Value.absent()
          : Value(massSolar),
      image:
          image == null && nullToAbsent ? const Value.absent() : Value(image),
      galaxyId: Value(galaxyId),
    );
  }

  factory BlackHoleTable.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BlackHoleTable(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      massSolar: serializer.fromJson<double?>(json['mass_solar']),
      image: serializer.fromJson<String?>(json['image']),
      galaxyId: serializer.fromJson<int>(json['galaxy_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String?>(name),
      'mass_solar': serializer.toJson<double?>(massSolar),
      'image': serializer.toJson<String?>(image),
      'galaxy_id': serializer.toJson<int>(galaxyId),
    };
  }

  BlackHoleTable copyWith(
          {int? id,
          Value<String?> name = const Value.absent(),
          Value<double?> massSolar = const Value.absent(),
          Value<String?> image = const Value.absent(),
          int? galaxyId}) =>
      BlackHoleTable(
        id: id ?? this.id,
        name: name.present ? name.value : this.name,
        massSolar: massSolar.present ? massSolar.value : this.massSolar,
        image: image.present ? image.value : this.image,
        galaxyId: galaxyId ?? this.galaxyId,
      );
  BlackHoleTable copyWithCompanion(BlackHoleCompanion data) {
    return BlackHoleTable(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      massSolar: data.massSolar.present ? data.massSolar.value : this.massSolar,
      image: data.image.present ? data.image.value : this.image,
      galaxyId: data.galaxyId.present ? data.galaxyId.value : this.galaxyId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BlackHoleTable(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('massSolar: $massSolar, ')
          ..write('image: $image, ')
          ..write('galaxyId: $galaxyId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, massSolar, image, galaxyId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BlackHoleTable &&
          other.id == this.id &&
          other.name == this.name &&
          other.massSolar == this.massSolar &&
          other.image == this.image &&
          other.galaxyId == this.galaxyId);
}

class BlackHoleCompanion extends UpdateCompanion<BlackHoleTable> {
  final Value<int> id;
  final Value<String?> name;
  final Value<double?> massSolar;
  final Value<String?> image;
  final Value<int> galaxyId;
  const BlackHoleCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.massSolar = const Value.absent(),
    this.image = const Value.absent(),
    this.galaxyId = const Value.absent(),
  });
  BlackHoleCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.massSolar = const Value.absent(),
    this.image = const Value.absent(),
    required int galaxyId,
  }) : galaxyId = Value(galaxyId);
  static Insertable<BlackHoleTable> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? massSolar,
    Expression<String>? image,
    Expression<int>? galaxyId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (massSolar != null) 'mass_solar': massSolar,
      if (image != null) 'image': image,
      if (galaxyId != null) 'galaxy_id': galaxyId,
    });
  }

  BlackHoleCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<double?>? massSolar,
      Value<String?>? image,
      Value<int>? galaxyId}) {
    return BlackHoleCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      massSolar: massSolar ?? this.massSolar,
      image: image ?? this.image,
      galaxyId: galaxyId ?? this.galaxyId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (massSolar.present) {
      map['mass_solar'] = Variable<double>(massSolar.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (galaxyId.present) {
      map['galaxy_id'] = Variable<int>(galaxyId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BlackHoleCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('massSolar: $massSolar, ')
          ..write('image: $image, ')
          ..write('galaxyId: $galaxyId')
          ..write(')'))
        .toString();
  }
}

class Planets extends Table with TableInfo<Planets, PlanetsTable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Planets(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NOT NULL PRIMARY KEY');
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _moonsMeta = const VerificationMeta('moons');
  late final GeneratedColumn<int> moons = GeneratedColumn<int>(
      'moons', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      $customConstraints: 'NULL');
  static const VerificationMeta _galaxyIdMeta =
      const VerificationMeta('galaxyId');
  late final GeneratedColumn<int> galaxyId = GeneratedColumn<int>(
      'galaxy_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      $customConstraints: 'NOT NULL REFERENCES galaxies(id)');
  @override
  List<GeneratedColumn> get $columns => [id, name, moons, image, galaxyId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planets';
  @override
  VerificationContext validateIntegrity(Insertable<PlanetsTable> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('moons')) {
      context.handle(
          _moonsMeta, moons.isAcceptableOrUnknown(data['moons']!, _moonsMeta));
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    }
    if (data.containsKey('galaxy_id')) {
      context.handle(_galaxyIdMeta,
          galaxyId.isAcceptableOrUnknown(data['galaxy_id']!, _galaxyIdMeta));
    } else if (isInserting) {
      context.missing(_galaxyIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlanetsTable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanetsTable(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name']),
      moons: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}moons']),
      image: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image']),
      galaxyId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}galaxy_id'])!,
    );
  }

  @override
  Planets createAlias(String alias) {
    return Planets(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class PlanetsTable extends DataClass implements Insertable<PlanetsTable> {
  final int id;
  final String? name;
  final int? moons;
  final String? image;
  final int galaxyId;
  const PlanetsTable(
      {required this.id,
      this.name,
      this.moons,
      this.image,
      required this.galaxyId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || moons != null) {
      map['moons'] = Variable<int>(moons);
    }
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<String>(image);
    }
    map['galaxy_id'] = Variable<int>(galaxyId);
    return map;
  }

  PlanetsCompanion toCompanion(bool nullToAbsent) {
    return PlanetsCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      moons:
          moons == null && nullToAbsent ? const Value.absent() : Value(moons),
      image:
          image == null && nullToAbsent ? const Value.absent() : Value(image),
      galaxyId: Value(galaxyId),
    );
  }

  factory PlanetsTable.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanetsTable(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      moons: serializer.fromJson<int?>(json['moons']),
      image: serializer.fromJson<String?>(json['image']),
      galaxyId: serializer.fromJson<int>(json['galaxy_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String?>(name),
      'moons': serializer.toJson<int?>(moons),
      'image': serializer.toJson<String?>(image),
      'galaxy_id': serializer.toJson<int>(galaxyId),
    };
  }

  PlanetsTable copyWith(
          {int? id,
          Value<String?> name = const Value.absent(),
          Value<int?> moons = const Value.absent(),
          Value<String?> image = const Value.absent(),
          int? galaxyId}) =>
      PlanetsTable(
        id: id ?? this.id,
        name: name.present ? name.value : this.name,
        moons: moons.present ? moons.value : this.moons,
        image: image.present ? image.value : this.image,
        galaxyId: galaxyId ?? this.galaxyId,
      );
  PlanetsTable copyWithCompanion(PlanetsCompanion data) {
    return PlanetsTable(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      moons: data.moons.present ? data.moons.value : this.moons,
      image: data.image.present ? data.image.value : this.image,
      galaxyId: data.galaxyId.present ? data.galaxyId.value : this.galaxyId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanetsTable(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('moons: $moons, ')
          ..write('image: $image, ')
          ..write('galaxyId: $galaxyId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, moons, image, galaxyId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanetsTable &&
          other.id == this.id &&
          other.name == this.name &&
          other.moons == this.moons &&
          other.image == this.image &&
          other.galaxyId == this.galaxyId);
}

class PlanetsCompanion extends UpdateCompanion<PlanetsTable> {
  final Value<int> id;
  final Value<String?> name;
  final Value<int?> moons;
  final Value<String?> image;
  final Value<int> galaxyId;
  const PlanetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.moons = const Value.absent(),
    this.image = const Value.absent(),
    this.galaxyId = const Value.absent(),
  });
  PlanetsCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.moons = const Value.absent(),
    this.image = const Value.absent(),
    required int galaxyId,
  }) : galaxyId = Value(galaxyId);
  static Insertable<PlanetsTable> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? moons,
    Expression<String>? image,
    Expression<int>? galaxyId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (moons != null) 'moons': moons,
      if (image != null) 'image': image,
      if (galaxyId != null) 'galaxy_id': galaxyId,
    });
  }

  PlanetsCompanion copyWith(
      {Value<int>? id,
      Value<String?>? name,
      Value<int?>? moons,
      Value<String?>? image,
      Value<int>? galaxyId}) {
    return PlanetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      moons: moons ?? this.moons,
      image: image ?? this.image,
      galaxyId: galaxyId ?? this.galaxyId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (moons.present) {
      map['moons'] = Variable<int>(moons.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (galaxyId.present) {
      map['galaxy_id'] = Variable<int>(galaxyId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('moons: $moons, ')
          ..write('image: $image, ')
          ..write('galaxyId: $galaxyId')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final Galaxies galaxies = Galaxies(this);
  late final BlackHole blackHole = BlackHole(this);
  late final Planets planets = Planets(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [galaxies, blackHole, planets];
}

typedef $GalaxiesCreateCompanionBuilder = GalaxiesCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<String?> galaxyType,
  Value<String?> image,
});
typedef $GalaxiesUpdateCompanionBuilder = GalaxiesCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<String?> galaxyType,
  Value<String?> image,
});

final class $GalaxiesReferences
    extends BaseReferences<_$AppDb, Galaxies, GalaxiesTable> {
  $GalaxiesReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<BlackHole, List<BlackHoleTable>>
      _blackHoleRefsTable(_$AppDb db) =>
          MultiTypedResultKey.fromTable(db.blackHole,
              aliasName: 'galaxies__id__black_hole__galaxy_id');

  $BlackHoleProcessedTableManager get blackHoleRefs {
    final manager = $BlackHoleTableManager($_db, $_db.blackHole)
        .filter((f) => f.galaxyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_blackHoleRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<Planets, List<PlanetsTable>> _planetsRefsTable(
          _$AppDb db) =>
      MultiTypedResultKey.fromTable(db.planets,
          aliasName: 'galaxies__id__planets__galaxy_id');

  $PlanetsProcessedTableManager get planetsRefs {
    final manager = $PlanetsTableManager($_db, $_db.planets)
        .filter((f) => f.galaxyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_planetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $GalaxiesFilterComposer extends Composer<_$AppDb, Galaxies> {
  $GalaxiesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get galaxyType => $composableBuilder(
      column: $table.galaxyType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnFilters(column));

  Expression<bool> blackHoleRefs(
      Expression<bool> Function($BlackHoleFilterComposer f) f) {
    final $BlackHoleFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blackHole,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $BlackHoleFilterComposer(
              $db: $db,
              $table: $db.blackHole,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> planetsRefs(
      Expression<bool> Function($PlanetsFilterComposer f) f) {
    final $PlanetsFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.planets,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PlanetsFilterComposer(
              $db: $db,
              $table: $db.planets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $GalaxiesOrderingComposer extends Composer<_$AppDb, Galaxies> {
  $GalaxiesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get galaxyType => $composableBuilder(
      column: $table.galaxyType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnOrderings(column));
}

class $GalaxiesAnnotationComposer extends Composer<_$AppDb, Galaxies> {
  $GalaxiesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get galaxyType => $composableBuilder(
      column: $table.galaxyType, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  Expression<T> blackHoleRefs<T extends Object>(
      Expression<T> Function($BlackHoleAnnotationComposer a) f) {
    final $BlackHoleAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.blackHole,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $BlackHoleAnnotationComposer(
              $db: $db,
              $table: $db.blackHole,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> planetsRefs<T extends Object>(
      Expression<T> Function($PlanetsAnnotationComposer a) f) {
    final $PlanetsAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.planets,
        getReferencedColumn: (t) => t.galaxyId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $PlanetsAnnotationComposer(
              $db: $db,
              $table: $db.planets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $GalaxiesTableManager extends RootTableManager<
    _$AppDb,
    Galaxies,
    GalaxiesTable,
    $GalaxiesFilterComposer,
    $GalaxiesOrderingComposer,
    $GalaxiesAnnotationComposer,
    $GalaxiesCreateCompanionBuilder,
    $GalaxiesUpdateCompanionBuilder,
    (GalaxiesTable, $GalaxiesReferences),
    GalaxiesTable,
    PrefetchHooks Function({bool blackHoleRefs, bool planetsRefs})> {
  $GalaxiesTableManager(_$AppDb db, Galaxies table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $GalaxiesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $GalaxiesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $GalaxiesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> galaxyType = const Value.absent(),
            Value<String?> image = const Value.absent(),
          }) =>
              GalaxiesCompanion(
            id: id,
            name: name,
            galaxyType: galaxyType,
            image: image,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<String?> galaxyType = const Value.absent(),
            Value<String?> image = const Value.absent(),
          }) =>
              GalaxiesCompanion.insert(
            id: id,
            name: name,
            galaxyType: galaxyType,
            image: image,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<Galaxies, GalaxiesTable>(table),
                    $GalaxiesReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {blackHoleRefs = false, planetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (blackHoleRefs) db.blackHole,
                if (planetsRefs) db.planets
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (blackHoleRefs)
                    await $_getPrefetchedDataByColumns<GalaxiesTable, Galaxies,
                            BlackHoleTable, BlackHole>(
                        currentTable: table,
                        referencedTable:
                            $GalaxiesReferences._blackHoleRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $GalaxiesReferences(db, table, p0).blackHoleRefs,
                        currentColumn: 'id',
                        referencedColumn: 'galaxy_id',
                        typedResults: items),
                  if (planetsRefs)
                    await $_getPrefetchedDataByColumns<GalaxiesTable, Galaxies,
                            PlanetsTable, Planets>(
                        currentTable: table,
                        referencedTable:
                            $GalaxiesReferences._planetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $GalaxiesReferences(db, table, p0).planetsRefs,
                        currentColumn: 'id',
                        referencedColumn: 'galaxy_id',
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $GalaxiesProcessedTableManager = ProcessedTableManager<
    _$AppDb,
    Galaxies,
    GalaxiesTable,
    $GalaxiesFilterComposer,
    $GalaxiesOrderingComposer,
    $GalaxiesAnnotationComposer,
    $GalaxiesCreateCompanionBuilder,
    $GalaxiesUpdateCompanionBuilder,
    (GalaxiesTable, $GalaxiesReferences),
    GalaxiesTable,
    PrefetchHooks Function({bool blackHoleRefs, bool planetsRefs})>;
typedef $BlackHoleCreateCompanionBuilder = BlackHoleCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<double?> massSolar,
  Value<String?> image,
  required int galaxyId,
});
typedef $BlackHoleUpdateCompanionBuilder = BlackHoleCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<double?> massSolar,
  Value<String?> image,
  Value<int> galaxyId,
});

final class $BlackHoleReferences
    extends BaseReferences<_$AppDb, BlackHole, BlackHoleTable> {
  $BlackHoleReferences(super.$_db, super.$_table, super.$_typedResult);

  static Galaxies _galaxyIdTable(_$AppDb db) =>
      db.galaxies.createAlias('black_hole__galaxy_id__galaxies__id');

  $GalaxiesProcessedTableManager get galaxyId {
    final $_column = $_itemColumn<int>('galaxy_id')!;

    final manager = $GalaxiesTableManager($_db, $_db.galaxies)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_galaxyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $BlackHoleFilterComposer extends Composer<_$AppDb, BlackHole> {
  $BlackHoleFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get massSolar => $composableBuilder(
      column: $table.massSolar, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnFilters(column));

  $GalaxiesFilterComposer get galaxyId {
    final $GalaxiesFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $GalaxiesFilterComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $BlackHoleOrderingComposer extends Composer<_$AppDb, BlackHole> {
  $BlackHoleOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get massSolar => $composableBuilder(
      column: $table.massSolar, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnOrderings(column));

  $GalaxiesOrderingComposer get galaxyId {
    final $GalaxiesOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $GalaxiesOrderingComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $BlackHoleAnnotationComposer extends Composer<_$AppDb, BlackHole> {
  $BlackHoleAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get massSolar =>
      $composableBuilder(column: $table.massSolar, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  $GalaxiesAnnotationComposer get galaxyId {
    final $GalaxiesAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $GalaxiesAnnotationComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $BlackHoleTableManager extends RootTableManager<
    _$AppDb,
    BlackHole,
    BlackHoleTable,
    $BlackHoleFilterComposer,
    $BlackHoleOrderingComposer,
    $BlackHoleAnnotationComposer,
    $BlackHoleCreateCompanionBuilder,
    $BlackHoleUpdateCompanionBuilder,
    (BlackHoleTable, $BlackHoleReferences),
    BlackHoleTable,
    PrefetchHooks Function({bool galaxyId})> {
  $BlackHoleTableManager(_$AppDb db, BlackHole table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $BlackHoleFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $BlackHoleOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $BlackHoleAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<double?> massSolar = const Value.absent(),
            Value<String?> image = const Value.absent(),
            Value<int> galaxyId = const Value.absent(),
          }) =>
              BlackHoleCompanion(
            id: id,
            name: name,
            massSolar: massSolar,
            image: image,
            galaxyId: galaxyId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<double?> massSolar = const Value.absent(),
            Value<String?> image = const Value.absent(),
            required int galaxyId,
          }) =>
              BlackHoleCompanion.insert(
            id: id,
            name: name,
            massSolar: massSolar,
            image: image,
            galaxyId: galaxyId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<BlackHole, BlackHoleTable>(table),
                    $BlackHoleReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({galaxyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (galaxyId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.galaxyId,
                    referencedTable: $BlackHoleReferences._galaxyIdTable(db),
                    referencedColumn:
                        $BlackHoleReferences._galaxyIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $BlackHoleProcessedTableManager = ProcessedTableManager<
    _$AppDb,
    BlackHole,
    BlackHoleTable,
    $BlackHoleFilterComposer,
    $BlackHoleOrderingComposer,
    $BlackHoleAnnotationComposer,
    $BlackHoleCreateCompanionBuilder,
    $BlackHoleUpdateCompanionBuilder,
    (BlackHoleTable, $BlackHoleReferences),
    BlackHoleTable,
    PrefetchHooks Function({bool galaxyId})>;
typedef $PlanetsCreateCompanionBuilder = PlanetsCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<int?> moons,
  Value<String?> image,
  required int galaxyId,
});
typedef $PlanetsUpdateCompanionBuilder = PlanetsCompanion Function({
  Value<int> id,
  Value<String?> name,
  Value<int?> moons,
  Value<String?> image,
  Value<int> galaxyId,
});

final class $PlanetsReferences
    extends BaseReferences<_$AppDb, Planets, PlanetsTable> {
  $PlanetsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Galaxies _galaxyIdTable(_$AppDb db) =>
      db.galaxies.createAlias('planets__galaxy_id__galaxies__id');

  $GalaxiesProcessedTableManager get galaxyId {
    final $_column = $_itemColumn<int>('galaxy_id')!;

    final manager = $GalaxiesTableManager($_db, $_db.galaxies)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_galaxyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $PlanetsFilterComposer extends Composer<_$AppDb, Planets> {
  $PlanetsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get moons => $composableBuilder(
      column: $table.moons, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnFilters(column));

  $GalaxiesFilterComposer get galaxyId {
    final $GalaxiesFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $GalaxiesFilterComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PlanetsOrderingComposer extends Composer<_$AppDb, Planets> {
  $PlanetsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get moons => $composableBuilder(
      column: $table.moons, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get image => $composableBuilder(
      column: $table.image, builder: (column) => ColumnOrderings(column));

  $GalaxiesOrderingComposer get galaxyId {
    final $GalaxiesOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $GalaxiesOrderingComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PlanetsAnnotationComposer extends Composer<_$AppDb, Planets> {
  $PlanetsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get moons =>
      $composableBuilder(column: $table.moons, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  $GalaxiesAnnotationComposer get galaxyId {
    final $GalaxiesAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.galaxyId,
        referencedTable: $db.galaxies,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $GalaxiesAnnotationComposer(
              $db: $db,
              $table: $db.galaxies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $PlanetsTableManager extends RootTableManager<
    _$AppDb,
    Planets,
    PlanetsTable,
    $PlanetsFilterComposer,
    $PlanetsOrderingComposer,
    $PlanetsAnnotationComposer,
    $PlanetsCreateCompanionBuilder,
    $PlanetsUpdateCompanionBuilder,
    (PlanetsTable, $PlanetsReferences),
    PlanetsTable,
    PrefetchHooks Function({bool galaxyId})> {
  $PlanetsTableManager(_$AppDb db, Planets table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PlanetsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PlanetsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PlanetsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<int?> moons = const Value.absent(),
            Value<String?> image = const Value.absent(),
            Value<int> galaxyId = const Value.absent(),
          }) =>
              PlanetsCompanion(
            id: id,
            name: name,
            moons: moons,
            image: image,
            galaxyId: galaxyId,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> name = const Value.absent(),
            Value<int?> moons = const Value.absent(),
            Value<String?> image = const Value.absent(),
            required int galaxyId,
          }) =>
              PlanetsCompanion.insert(
            id: id,
            name: name,
            moons: moons,
            image: image,
            galaxyId: galaxyId,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<Planets, PlanetsTable>(table),
                    $PlanetsReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({galaxyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (galaxyId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.galaxyId,
                    referencedTable: $PlanetsReferences._galaxyIdTable(db),
                    referencedColumn: $PlanetsReferences._galaxyIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $PlanetsProcessedTableManager = ProcessedTableManager<
    _$AppDb,
    Planets,
    PlanetsTable,
    $PlanetsFilterComposer,
    $PlanetsOrderingComposer,
    $PlanetsAnnotationComposer,
    $PlanetsCreateCompanionBuilder,
    $PlanetsUpdateCompanionBuilder,
    (PlanetsTable, $PlanetsReferences),
    PlanetsTable,
    PrefetchHooks Function({bool galaxyId})>;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $GalaxiesTableManager get galaxies =>
      $GalaxiesTableManager(_db, _db.galaxies);
  $BlackHoleTableManager get blackHole =>
      $BlackHoleTableManager(_db, _db.blackHole);
  $PlanetsTableManager get planets => $PlanetsTableManager(_db, _db.planets);
}
