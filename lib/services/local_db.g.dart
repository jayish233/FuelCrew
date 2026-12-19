// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_db.dart';

// ignore_for_file: type=lint
class $LocalFoodLogsTable extends LocalFoodLogs
    with TableInfo<$LocalFoodLogsTable, LocalFoodLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalFoodLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<String> logDate = GeneratedColumn<String>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealMeta = const VerificationMeta('meal');
  @override
  late final GeneratedColumn<String> meal = GeneratedColumn<String>(
    'meal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingLabelMeta = const VerificationMeta(
    'servingLabel',
  );
  @override
  late final GeneratedColumn<String> servingLabel = GeneratedColumn<String>(
    'serving_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  @override
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbsGMeta = const VerificationMeta('carbsG');
  @override
  late final GeneratedColumn<double> carbsG = GeneratedColumn<double>(
    'carbs_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    clientId,
    userId,
    foodId,
    logDate,
    meal,
    label,
    servingLabel,
    grams,
    kcal,
    proteinG,
    carbsG,
    fatG,
    source,
    photoPath,
    createdAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_food_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalFoodLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('meal')) {
      context.handle(
        _mealMeta,
        meal.isAcceptableOrUnknown(data['meal']!, _mealMeta),
      );
    } else if (isInserting) {
      context.missing(_mealMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('serving_label')) {
      context.handle(
        _servingLabelMeta,
        servingLabel.isAcceptableOrUnknown(
          data['serving_label']!,
          _servingLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_servingLabelMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinGMeta);
    }
    if (data.containsKey('carbs_g')) {
      context.handle(
        _carbsGMeta,
        carbsG.isAcceptableOrUnknown(data['carbs_g']!, _carbsGMeta),
      );
    } else if (isInserting) {
      context.missing(_carbsGMeta);
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clientId};
  @override
  LocalFoodLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalFoodLog(
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_date'],
      )!,
      meal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      servingLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_label'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      )!,
      carbsG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_g'],
      )!,
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $LocalFoodLogsTable createAlias(String alias) {
    return $LocalFoodLogsTable(attachedDatabase, alias);
  }
}

class LocalFoodLog extends DataClass implements Insertable<LocalFoodLog> {
  final String clientId;
  final String userId;
  final String? foodId;

  /// `yyyy-MM-dd` in the device's local time zone.
  final String logDate;
  final String meal;
  final String label;
  final String servingLabel;
  final double grams;
  final double kcal;
  final double proteinG;
  final double carbsG;
  final double fatG;
  final String source;
  final String? photoPath;
  final DateTime createdAt;
  final bool synced;
  const LocalFoodLog({
    required this.clientId,
    required this.userId,
    this.foodId,
    required this.logDate,
    required this.meal,
    required this.label,
    required this.servingLabel,
    required this.grams,
    required this.kcal,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.source,
    this.photoPath,
    required this.createdAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['client_id'] = Variable<String>(clientId);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['log_date'] = Variable<String>(logDate);
    map['meal'] = Variable<String>(meal);
    map['label'] = Variable<String>(label);
    map['serving_label'] = Variable<String>(servingLabel);
    map['grams'] = Variable<double>(grams);
    map['kcal'] = Variable<double>(kcal);
    map['protein_g'] = Variable<double>(proteinG);
    map['carbs_g'] = Variable<double>(carbsG);
    map['fat_g'] = Variable<double>(fatG);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  LocalFoodLogsCompanion toCompanion(bool nullToAbsent) {
    return LocalFoodLogsCompanion(
      clientId: Value(clientId),
      userId: Value(userId),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      logDate: Value(logDate),
      meal: Value(meal),
      label: Value(label),
      servingLabel: Value(servingLabel),
      grams: Value(grams),
      kcal: Value(kcal),
      proteinG: Value(proteinG),
      carbsG: Value(carbsG),
      fatG: Value(fatG),
      source: Value(source),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      createdAt: Value(createdAt),
      synced: Value(synced),
    );
  }

  factory LocalFoodLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalFoodLog(
      clientId: serializer.fromJson<String>(json['clientId']),
      userId: serializer.fromJson<String>(json['userId']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      logDate: serializer.fromJson<String>(json['logDate']),
      meal: serializer.fromJson<String>(json['meal']),
      label: serializer.fromJson<String>(json['label']),
      servingLabel: serializer.fromJson<String>(json['servingLabel']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal: serializer.fromJson<double>(json['kcal']),
      proteinG: serializer.fromJson<double>(json['proteinG']),
      carbsG: serializer.fromJson<double>(json['carbsG']),
      fatG: serializer.fromJson<double>(json['fatG']),
      source: serializer.fromJson<String>(json['source']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clientId': serializer.toJson<String>(clientId),
      'userId': serializer.toJson<String>(userId),
      'foodId': serializer.toJson<String?>(foodId),
      'logDate': serializer.toJson<String>(logDate),
      'meal': serializer.toJson<String>(meal),
      'label': serializer.toJson<String>(label),
      'servingLabel': serializer.toJson<String>(servingLabel),
      'grams': serializer.toJson<double>(grams),
      'kcal': serializer.toJson<double>(kcal),
      'proteinG': serializer.toJson<double>(proteinG),
      'carbsG': serializer.toJson<double>(carbsG),
      'fatG': serializer.toJson<double>(fatG),
      'source': serializer.toJson<String>(source),
      'photoPath': serializer.toJson<String?>(photoPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  LocalFoodLog copyWith({
    String? clientId,
    String? userId,
    Value<String?> foodId = const Value.absent(),
    String? logDate,
    String? meal,
    String? label,
    String? servingLabel,
    double? grams,
    double? kcal,
    double? proteinG,
    double? carbsG,
    double? fatG,
    String? source,
    Value<String?> photoPath = const Value.absent(),
    DateTime? createdAt,
    bool? synced,
  }) => LocalFoodLog(
    clientId: clientId ?? this.clientId,
    userId: userId ?? this.userId,
    foodId: foodId.present ? foodId.value : this.foodId,
    logDate: logDate ?? this.logDate,
    meal: meal ?? this.meal,
    label: label ?? this.label,
    servingLabel: servingLabel ?? this.servingLabel,
    grams: grams ?? this.grams,
    kcal: kcal ?? this.kcal,
    proteinG: proteinG ?? this.proteinG,
    carbsG: carbsG ?? this.carbsG,
    fatG: fatG ?? this.fatG,
    source: source ?? this.source,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    createdAt: createdAt ?? this.createdAt,
    synced: synced ?? this.synced,
  );
  LocalFoodLog copyWithCompanion(LocalFoodLogsCompanion data) {
    return LocalFoodLog(
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      userId: data.userId.present ? data.userId.value : this.userId,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      meal: data.meal.present ? data.meal.value : this.meal,
      label: data.label.present ? data.label.value : this.label,
      servingLabel: data.servingLabel.present
          ? data.servingLabel.value
          : this.servingLabel,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      carbsG: data.carbsG.present ? data.carbsG.value : this.carbsG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      source: data.source.present ? data.source.value : this.source,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalFoodLog(')
          ..write('clientId: $clientId, ')
          ..write('userId: $userId, ')
          ..write('foodId: $foodId, ')
          ..write('logDate: $logDate, ')
          ..write('meal: $meal, ')
          ..write('label: $label, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('source: $source, ')
          ..write('photoPath: $photoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    clientId,
    userId,
    foodId,
    logDate,
    meal,
    label,
    servingLabel,
    grams,
    kcal,
    proteinG,
    carbsG,
    fatG,
    source,
    photoPath,
    createdAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalFoodLog &&
          other.clientId == this.clientId &&
          other.userId == this.userId &&
          other.foodId == this.foodId &&
          other.logDate == this.logDate &&
          other.meal == this.meal &&
          other.label == this.label &&
          other.servingLabel == this.servingLabel &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.proteinG == this.proteinG &&
          other.carbsG == this.carbsG &&
          other.fatG == this.fatG &&
          other.source == this.source &&
          other.photoPath == this.photoPath &&
          other.createdAt == this.createdAt &&
          other.synced == this.synced);
}

class LocalFoodLogsCompanion extends UpdateCompanion<LocalFoodLog> {
  final Value<String> clientId;
  final Value<String> userId;
  final Value<String?> foodId;
  final Value<String> logDate;
  final Value<String> meal;
  final Value<String> label;
  final Value<String> servingLabel;
  final Value<double> grams;
  final Value<double> kcal;
  final Value<double> proteinG;
  final Value<double> carbsG;
  final Value<double> fatG;
  final Value<String> source;
  final Value<String?> photoPath;
  final Value<DateTime> createdAt;
  final Value<bool> synced;
  final Value<int> rowid;
  const LocalFoodLogsCompanion({
    this.clientId = const Value.absent(),
    this.userId = const Value.absent(),
    this.foodId = const Value.absent(),
    this.logDate = const Value.absent(),
    this.meal = const Value.absent(),
    this.label = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.source = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalFoodLogsCompanion.insert({
    required String clientId,
    required String userId,
    this.foodId = const Value.absent(),
    required String logDate,
    required String meal,
    required String label,
    required String servingLabel,
    required double grams,
    required double kcal,
    required double proteinG,
    required double carbsG,
    required double fatG,
    required String source,
    this.photoPath = const Value.absent(),
    required DateTime createdAt,
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : clientId = Value(clientId),
       userId = Value(userId),
       logDate = Value(logDate),
       meal = Value(meal),
       label = Value(label),
       servingLabel = Value(servingLabel),
       grams = Value(grams),
       kcal = Value(kcal),
       proteinG = Value(proteinG),
       carbsG = Value(carbsG),
       fatG = Value(fatG),
       source = Value(source),
       createdAt = Value(createdAt);
  static Insertable<LocalFoodLog> custom({
    Expression<String>? clientId,
    Expression<String>? userId,
    Expression<String>? foodId,
    Expression<String>? logDate,
    Expression<String>? meal,
    Expression<String>? label,
    Expression<String>? servingLabel,
    Expression<double>? grams,
    Expression<double>? kcal,
    Expression<double>? proteinG,
    Expression<double>? carbsG,
    Expression<double>? fatG,
    Expression<String>? source,
    Expression<String>? photoPath,
    Expression<DateTime>? createdAt,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clientId != null) 'client_id': clientId,
      if (userId != null) 'user_id': userId,
      if (foodId != null) 'food_id': foodId,
      if (logDate != null) 'log_date': logDate,
      if (meal != null) 'meal': meal,
      if (label != null) 'label': label,
      if (servingLabel != null) 'serving_label': servingLabel,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (proteinG != null) 'protein_g': proteinG,
      if (carbsG != null) 'carbs_g': carbsG,
      if (fatG != null) 'fat_g': fatG,
      if (source != null) 'source': source,
      if (photoPath != null) 'photo_path': photoPath,
      if (createdAt != null) 'created_at': createdAt,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalFoodLogsCompanion copyWith({
    Value<String>? clientId,
    Value<String>? userId,
    Value<String?>? foodId,
    Value<String>? logDate,
    Value<String>? meal,
    Value<String>? label,
    Value<String>? servingLabel,
    Value<double>? grams,
    Value<double>? kcal,
    Value<double>? proteinG,
    Value<double>? carbsG,
    Value<double>? fatG,
    Value<String>? source,
    Value<String?>? photoPath,
    Value<DateTime>? createdAt,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return LocalFoodLogsCompanion(
      clientId: clientId ?? this.clientId,
      userId: userId ?? this.userId,
      foodId: foodId ?? this.foodId,
      logDate: logDate ?? this.logDate,
      meal: meal ?? this.meal,
      label: label ?? this.label,
      servingLabel: servingLabel ?? this.servingLabel,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      source: source ?? this.source,
      photoPath: photoPath ?? this.photoPath,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<String>(logDate.value);
    }
    if (meal.present) {
      map['meal'] = Variable<String>(meal.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (servingLabel.present) {
      map['serving_label'] = Variable<String>(servingLabel.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (carbsG.present) {
      map['carbs_g'] = Variable<double>(carbsG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalFoodLogsCompanion(')
          ..write('clientId: $clientId, ')
          ..write('userId: $userId, ')
          ..write('foodId: $foodId, ')
          ..write('logDate: $logDate, ')
          ..write('meal: $meal, ')
          ..write('label: $label, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('source: $source, ')
          ..write('photoPath: $photoPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalWaterLogsTable extends LocalWaterLogs
    with TableInfo<$LocalWaterLogsTable, LocalWaterLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalWaterLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<String> logDate = GeneratedColumn<String>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glassesMeta = const VerificationMeta(
    'glasses',
  );
  @override
  late final GeneratedColumn<int> glasses = GeneratedColumn<int>(
    'glasses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [userId, logDate, glasses, synced];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_water_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalWaterLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('glasses')) {
      context.handle(
        _glassesMeta,
        glasses.isAcceptableOrUnknown(data['glasses']!, _glassesMeta),
      );
    } else if (isInserting) {
      context.missing(_glassesMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, logDate};
  @override
  LocalWaterLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalWaterLog(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_date'],
      )!,
      glasses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}glasses'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $LocalWaterLogsTable createAlias(String alias) {
    return $LocalWaterLogsTable(attachedDatabase, alias);
  }
}

class LocalWaterLog extends DataClass implements Insertable<LocalWaterLog> {
  final String userId;
  final String logDate;
  final int glasses;
  final bool synced;
  const LocalWaterLog({
    required this.userId,
    required this.logDate,
    required this.glasses,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['log_date'] = Variable<String>(logDate);
    map['glasses'] = Variable<int>(glasses);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  LocalWaterLogsCompanion toCompanion(bool nullToAbsent) {
    return LocalWaterLogsCompanion(
      userId: Value(userId),
      logDate: Value(logDate),
      glasses: Value(glasses),
      synced: Value(synced),
    );
  }

  factory LocalWaterLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalWaterLog(
      userId: serializer.fromJson<String>(json['userId']),
      logDate: serializer.fromJson<String>(json['logDate']),
      glasses: serializer.fromJson<int>(json['glasses']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'logDate': serializer.toJson<String>(logDate),
      'glasses': serializer.toJson<int>(glasses),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  LocalWaterLog copyWith({
    String? userId,
    String? logDate,
    int? glasses,
    bool? synced,
  }) => LocalWaterLog(
    userId: userId ?? this.userId,
    logDate: logDate ?? this.logDate,
    glasses: glasses ?? this.glasses,
    synced: synced ?? this.synced,
  );
  LocalWaterLog copyWithCompanion(LocalWaterLogsCompanion data) {
    return LocalWaterLog(
      userId: data.userId.present ? data.userId.value : this.userId,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      glasses: data.glasses.present ? data.glasses.value : this.glasses,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalWaterLog(')
          ..write('userId: $userId, ')
          ..write('logDate: $logDate, ')
          ..write('glasses: $glasses, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, logDate, glasses, synced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalWaterLog &&
          other.userId == this.userId &&
          other.logDate == this.logDate &&
          other.glasses == this.glasses &&
          other.synced == this.synced);
}

class LocalWaterLogsCompanion extends UpdateCompanion<LocalWaterLog> {
  final Value<String> userId;
  final Value<String> logDate;
  final Value<int> glasses;
  final Value<bool> synced;
  final Value<int> rowid;
  const LocalWaterLogsCompanion({
    this.userId = const Value.absent(),
    this.logDate = const Value.absent(),
    this.glasses = const Value.absent(),
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalWaterLogsCompanion.insert({
    required String userId,
    required String logDate,
    required int glasses,
    this.synced = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       logDate = Value(logDate),
       glasses = Value(glasses);
  static Insertable<LocalWaterLog> custom({
    Expression<String>? userId,
    Expression<String>? logDate,
    Expression<int>? glasses,
    Expression<bool>? synced,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (logDate != null) 'log_date': logDate,
      if (glasses != null) 'glasses': glasses,
      if (synced != null) 'synced': synced,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalWaterLogsCompanion copyWith({
    Value<String>? userId,
    Value<String>? logDate,
    Value<int>? glasses,
    Value<bool>? synced,
    Value<int>? rowid,
  }) {
    return LocalWaterLogsCompanion(
      userId: userId ?? this.userId,
      logDate: logDate ?? this.logDate,
      glasses: glasses ?? this.glasses,
      synced: synced ?? this.synced,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<String>(logDate.value);
    }
    if (glasses.present) {
      map['glasses'] = Variable<int>(glasses.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalWaterLogsCompanion(')
          ..write('userId: $userId, ')
          ..write('logDate: $logDate, ')
          ..write('glasses: $glasses, ')
          ..write('synced: $synced, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingLogDeletesTable extends PendingLogDeletes
    with TableInfo<$PendingLogDeletesTable, PendingLogDelete> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingLogDeletesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [clientId, userId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_log_deletes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingLogDelete> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clientId};
  @override
  PendingLogDelete map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingLogDelete(
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
    );
  }

  @override
  $PendingLogDeletesTable createAlias(String alias) {
    return $PendingLogDeletesTable(attachedDatabase, alias);
  }
}

class PendingLogDelete extends DataClass
    implements Insertable<PendingLogDelete> {
  final String clientId;
  final String userId;
  const PendingLogDelete({required this.clientId, required this.userId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['client_id'] = Variable<String>(clientId);
    map['user_id'] = Variable<String>(userId);
    return map;
  }

  PendingLogDeletesCompanion toCompanion(bool nullToAbsent) {
    return PendingLogDeletesCompanion(
      clientId: Value(clientId),
      userId: Value(userId),
    );
  }

  factory PendingLogDelete.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingLogDelete(
      clientId: serializer.fromJson<String>(json['clientId']),
      userId: serializer.fromJson<String>(json['userId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clientId': serializer.toJson<String>(clientId),
      'userId': serializer.toJson<String>(userId),
    };
  }

  PendingLogDelete copyWith({String? clientId, String? userId}) =>
      PendingLogDelete(
        clientId: clientId ?? this.clientId,
        userId: userId ?? this.userId,
      );
  PendingLogDelete copyWithCompanion(PendingLogDeletesCompanion data) {
    return PendingLogDelete(
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      userId: data.userId.present ? data.userId.value : this.userId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingLogDelete(')
          ..write('clientId: $clientId, ')
          ..write('userId: $userId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(clientId, userId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingLogDelete &&
          other.clientId == this.clientId &&
          other.userId == this.userId);
}

class PendingLogDeletesCompanion extends UpdateCompanion<PendingLogDelete> {
  final Value<String> clientId;
  final Value<String> userId;
  final Value<int> rowid;
  const PendingLogDeletesCompanion({
    this.clientId = const Value.absent(),
    this.userId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingLogDeletesCompanion.insert({
    required String clientId,
    required String userId,
    this.rowid = const Value.absent(),
  }) : clientId = Value(clientId),
       userId = Value(userId);
  static Insertable<PendingLogDelete> custom({
    Expression<String>? clientId,
    Expression<String>? userId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clientId != null) 'client_id': clientId,
      if (userId != null) 'user_id': userId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingLogDeletesCompanion copyWith({
    Value<String>? clientId,
    Value<String>? userId,
    Value<int>? rowid,
  }) {
    return PendingLogDeletesCompanion(
      clientId: clientId ?? this.clientId,
      userId: userId ?? this.userId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingLogDeletesCompanion(')
          ..write('clientId: $clientId, ')
          ..write('userId: $userId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDb extends GeneratedDatabase {
  _$LocalDb(QueryExecutor e) : super(e);
  $LocalDbManager get managers => $LocalDbManager(this);
  late final $LocalFoodLogsTable localFoodLogs = $LocalFoodLogsTable(this);
  late final $LocalWaterLogsTable localWaterLogs = $LocalWaterLogsTable(this);
  late final $PendingLogDeletesTable pendingLogDeletes =
      $PendingLogDeletesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localFoodLogs,
    localWaterLogs,
    pendingLogDeletes,
  ];
}

typedef $$LocalFoodLogsTableCreateCompanionBuilder =
    LocalFoodLogsCompanion Function({
      required String clientId,
      required String userId,
      Value<String?> foodId,
      required String logDate,
      required String meal,
      required String label,
      required String servingLabel,
      required double grams,
      required double kcal,
      required double proteinG,
      required double carbsG,
      required double fatG,
      required String source,
      Value<String?> photoPath,
      required DateTime createdAt,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$LocalFoodLogsTableUpdateCompanionBuilder =
    LocalFoodLogsCompanion Function({
      Value<String> clientId,
      Value<String> userId,
      Value<String?> foodId,
      Value<String> logDate,
      Value<String> meal,
      Value<String> label,
      Value<String> servingLabel,
      Value<double> grams,
      Value<double> kcal,
      Value<double> proteinG,
      Value<double> carbsG,
      Value<double> fatG,
      Value<String> source,
      Value<String?> photoPath,
      Value<DateTime> createdAt,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$LocalFoodLogsTableFilterComposer
    extends Composer<_$LocalDb, $LocalFoodLogsTable> {
  $$LocalFoodLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meal => $composableBuilder(
    column: $table.meal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalFoodLogsTableOrderingComposer
    extends Composer<_$LocalDb, $LocalFoodLogsTable> {
  $$LocalFoodLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meal => $composableBuilder(
    column: $table.meal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalFoodLogsTableAnnotationComposer
    extends Composer<_$LocalDb, $LocalFoodLogsTable> {
  $$LocalFoodLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<String> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<String> get meal =>
      $composableBuilder(column: $table.meal, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get carbsG =>
      $composableBuilder(column: $table.carbsG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$LocalFoodLogsTableTableManager
    extends
        RootTableManager<
          _$LocalDb,
          $LocalFoodLogsTable,
          LocalFoodLog,
          $$LocalFoodLogsTableFilterComposer,
          $$LocalFoodLogsTableOrderingComposer,
          $$LocalFoodLogsTableAnnotationComposer,
          $$LocalFoodLogsTableCreateCompanionBuilder,
          $$LocalFoodLogsTableUpdateCompanionBuilder,
          (
            LocalFoodLog,
            BaseReferences<_$LocalDb, $LocalFoodLogsTable, LocalFoodLog>,
          ),
          LocalFoodLog,
          PrefetchHooks Function()
        > {
  $$LocalFoodLogsTableTableManager(_$LocalDb db, $LocalFoodLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalFoodLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalFoodLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalFoodLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> clientId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> logDate = const Value.absent(),
                Value<String> meal = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> servingLabel = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<double> proteinG = const Value.absent(),
                Value<double> carbsG = const Value.absent(),
                Value<double> fatG = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFoodLogsCompanion(
                clientId: clientId,
                userId: userId,
                foodId: foodId,
                logDate: logDate,
                meal: meal,
                label: label,
                servingLabel: servingLabel,
                grams: grams,
                kcal: kcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                source: source,
                photoPath: photoPath,
                createdAt: createdAt,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String clientId,
                required String userId,
                Value<String?> foodId = const Value.absent(),
                required String logDate,
                required String meal,
                required String label,
                required String servingLabel,
                required double grams,
                required double kcal,
                required double proteinG,
                required double carbsG,
                required double fatG,
                required String source,
                Value<String?> photoPath = const Value.absent(),
                required DateTime createdAt,
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalFoodLogsCompanion.insert(
                clientId: clientId,
                userId: userId,
                foodId: foodId,
                logDate: logDate,
                meal: meal,
                label: label,
                servingLabel: servingLabel,
                grams: grams,
                kcal: kcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                source: source,
                photoPath: photoPath,
                createdAt: createdAt,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalFoodLogsTable, LocalFoodLog>(table),
                  BaseReferences<_$LocalDb, $LocalFoodLogsTable, LocalFoodLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalFoodLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LocalDb,
      $LocalFoodLogsTable,
      LocalFoodLog,
      $$LocalFoodLogsTableFilterComposer,
      $$LocalFoodLogsTableOrderingComposer,
      $$LocalFoodLogsTableAnnotationComposer,
      $$LocalFoodLogsTableCreateCompanionBuilder,
      $$LocalFoodLogsTableUpdateCompanionBuilder,
      (
        LocalFoodLog,
        BaseReferences<_$LocalDb, $LocalFoodLogsTable, LocalFoodLog>,
      ),
      LocalFoodLog,
      PrefetchHooks Function()
    >;
typedef $$LocalWaterLogsTableCreateCompanionBuilder =
    LocalWaterLogsCompanion Function({
      required String userId,
      required String logDate,
      required int glasses,
      Value<bool> synced,
      Value<int> rowid,
    });
typedef $$LocalWaterLogsTableUpdateCompanionBuilder =
    LocalWaterLogsCompanion Function({
      Value<String> userId,
      Value<String> logDate,
      Value<int> glasses,
      Value<bool> synced,
      Value<int> rowid,
    });

class $$LocalWaterLogsTableFilterComposer
    extends Composer<_$LocalDb, $LocalWaterLogsTable> {
  $$LocalWaterLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get glasses => $composableBuilder(
    column: $table.glasses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalWaterLogsTableOrderingComposer
    extends Composer<_$LocalDb, $LocalWaterLogsTable> {
  $$LocalWaterLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get glasses => $composableBuilder(
    column: $table.glasses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalWaterLogsTableAnnotationComposer
    extends Composer<_$LocalDb, $LocalWaterLogsTable> {
  $$LocalWaterLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<int> get glasses =>
      $composableBuilder(column: $table.glasses, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$LocalWaterLogsTableTableManager
    extends
        RootTableManager<
          _$LocalDb,
          $LocalWaterLogsTable,
          LocalWaterLog,
          $$LocalWaterLogsTableFilterComposer,
          $$LocalWaterLogsTableOrderingComposer,
          $$LocalWaterLogsTableAnnotationComposer,
          $$LocalWaterLogsTableCreateCompanionBuilder,
          $$LocalWaterLogsTableUpdateCompanionBuilder,
          (
            LocalWaterLog,
            BaseReferences<_$LocalDb, $LocalWaterLogsTable, LocalWaterLog>,
          ),
          LocalWaterLog,
          PrefetchHooks Function()
        > {
  $$LocalWaterLogsTableTableManager(_$LocalDb db, $LocalWaterLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalWaterLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalWaterLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalWaterLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> logDate = const Value.absent(),
                Value<int> glasses = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalWaterLogsCompanion(
                userId: userId,
                logDate: logDate,
                glasses: glasses,
                synced: synced,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String logDate,
                required int glasses,
                Value<bool> synced = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalWaterLogsCompanion.insert(
                userId: userId,
                logDate: logDate,
                glasses: glasses,
                synced: synced,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalWaterLogsTable, LocalWaterLog>(table),
                  BaseReferences<
                    _$LocalDb,
                    $LocalWaterLogsTable,
                    LocalWaterLog
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalWaterLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$LocalDb,
      $LocalWaterLogsTable,
      LocalWaterLog,
      $$LocalWaterLogsTableFilterComposer,
      $$LocalWaterLogsTableOrderingComposer,
      $$LocalWaterLogsTableAnnotationComposer,
      $$LocalWaterLogsTableCreateCompanionBuilder,
      $$LocalWaterLogsTableUpdateCompanionBuilder,
      (
        LocalWaterLog,
        BaseReferences<_$LocalDb, $LocalWaterLogsTable, LocalWaterLog>,
      ),
      LocalWaterLog,
      PrefetchHooks Function()
    >;
typedef $$PendingLogDeletesTableCreateCompanionBuilder =
    PendingLogDeletesCompanion Function({
      required String clientId,
      required String userId,
      Value<int> rowid,
    });
typedef $$PendingLogDeletesTableUpdateCompanionBuilder =
    PendingLogDeletesCompanion Function({
      Value<String> clientId,
      Value<String> userId,
      Value<int> rowid,
    });

class $$PendingLogDeletesTableFilterComposer
    extends Composer<_$LocalDb, $PendingLogDeletesTable> {
  $$PendingLogDeletesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingLogDeletesTableOrderingComposer
    extends Composer<_$LocalDb, $PendingLogDeletesTable> {
  $$PendingLogDeletesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingLogDeletesTableAnnotationComposer
    extends Composer<_$LocalDb, $PendingLogDeletesTable> {
  $$PendingLogDeletesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);
}

class $$PendingLogDeletesTableTableManager
    extends
        RootTableManager<
          _$LocalDb,
          $PendingLogDeletesTable,
          PendingLogDelete,
          $$PendingLogDeletesTableFilterComposer,
          $$PendingLogDeletesTableOrderingComposer,
          $$PendingLogDeletesTableAnnotationComposer,
          $$PendingLogDeletesTableCreateCompanionBuilder,
          $$PendingLogDeletesTableUpdateCompanionBuilder,
          (
            PendingLogDelete,
            BaseReferences<
              _$LocalDb,
              $PendingLogDeletesTable,
              PendingLogDelete
            >,
          ),
          PendingLogDelete,
          PrefetchHooks Function()
        > {
  $$PendingLogDeletesTableTableManager(
    _$LocalDb db,
    $PendingLogDeletesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingLogDeletesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingLogDeletesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingLogDeletesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> clientId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingLogDeletesCompanion(
                clientId: clientId,
                userId: userId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String clientId,
                required String userId,
                Value<int> rowid = const Value.absent(),
              }) => PendingLogDeletesCompanion.insert(
                clientId: clientId,
                userId: userId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingLogDeletesTable, PendingLogDelete>(table),
                  BaseReferences<
                    _$LocalDb,
                    $PendingLogDeletesTable,
                    PendingLogDelete
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingLogDeletesTableProcessedTableManager =
    ProcessedTableManager<
      _$LocalDb,
      $PendingLogDeletesTable,
      PendingLogDelete,
      $$PendingLogDeletesTableFilterComposer,
      $$PendingLogDeletesTableOrderingComposer,
      $$PendingLogDeletesTableAnnotationComposer,
      $$PendingLogDeletesTableCreateCompanionBuilder,
      $$PendingLogDeletesTableUpdateCompanionBuilder,
      (
        PendingLogDelete,
        BaseReferences<_$LocalDb, $PendingLogDeletesTable, PendingLogDelete>,
      ),
      PendingLogDelete,
      PrefetchHooks Function()
    >;

class $LocalDbManager {
  final _$LocalDb _db;
  $LocalDbManager(this._db);
  $$LocalFoodLogsTableTableManager get localFoodLogs =>
      $$LocalFoodLogsTableTableManager(_db, _db.localFoodLogs);
  $$LocalWaterLogsTableTableManager get localWaterLogs =>
      $$LocalWaterLogsTableTableManager(_db, _db.localWaterLogs);
  $$PendingLogDeletesTableTableManager get pendingLogDeletes =>
      $$PendingLogDeletesTableTableManager(_db, _db.pendingLogDeletes);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(localDb)
final localDbProvider = LocalDbProvider._();

final class LocalDbProvider
    extends $FunctionalProvider<LocalDb, LocalDb, LocalDb>
    with $Provider<LocalDb> {
  LocalDbProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localDbProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localDbHash();

  @$internal
  @override
  $ProviderElement<LocalDb> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocalDb create(Ref ref) {
    return localDb(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalDb value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalDb>(value),
    );
  }
}

String _$localDbHash() => r'a9bb32e1f89a7c1111c0fe9efa09605c911fbfea';
