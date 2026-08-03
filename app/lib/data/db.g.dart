// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db.dart';

// ignore_for_file: type=lint
class $HeartRatesTable extends HeartRates
    with TableInfo<$HeartRatesTable, HeartRate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HeartRatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<int> ts = GeneratedColumn<int>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bpmMeta = const VerificationMeta('bpm');
  @override
  late final GeneratedColumn<int> bpm = GeneratedColumn<int>(
    'bpm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [ts, bpm, quality, uploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'heart_rates';
  @override
  VerificationContext validateIntegrity(
    Insertable<HeartRate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    }
    if (data.containsKey('bpm')) {
      context.handle(
        _bpmMeta,
        bpm.isAcceptableOrUnknown(data['bpm']!, _bpmMeta),
      );
    } else if (isInserting) {
      context.missing(_bpmMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ts};
  @override
  HeartRate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HeartRate(
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ts'],
      )!,
      bpm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bpm'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
    );
  }

  @override
  $HeartRatesTable createAlias(String alias) {
    return $HeartRatesTable(attachedDatabase, alias);
  }
}

class HeartRate extends DataClass implements Insertable<HeartRate> {
  final int ts;
  final int bpm;
  final int quality;
  final bool uploaded;
  const HeartRate({
    required this.ts,
    required this.bpm,
    required this.quality,
    required this.uploaded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ts'] = Variable<int>(ts);
    map['bpm'] = Variable<int>(bpm);
    map['quality'] = Variable<int>(quality);
    map['uploaded'] = Variable<bool>(uploaded);
    return map;
  }

  HeartRatesCompanion toCompanion(bool nullToAbsent) {
    return HeartRatesCompanion(
      ts: Value(ts),
      bpm: Value(bpm),
      quality: Value(quality),
      uploaded: Value(uploaded),
    );
  }

  factory HeartRate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HeartRate(
      ts: serializer.fromJson<int>(json['ts']),
      bpm: serializer.fromJson<int>(json['bpm']),
      quality: serializer.fromJson<int>(json['quality']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ts': serializer.toJson<int>(ts),
      'bpm': serializer.toJson<int>(bpm),
      'quality': serializer.toJson<int>(quality),
      'uploaded': serializer.toJson<bool>(uploaded),
    };
  }

  HeartRate copyWith({int? ts, int? bpm, int? quality, bool? uploaded}) =>
      HeartRate(
        ts: ts ?? this.ts,
        bpm: bpm ?? this.bpm,
        quality: quality ?? this.quality,
        uploaded: uploaded ?? this.uploaded,
      );
  HeartRate copyWithCompanion(HeartRatesCompanion data) {
    return HeartRate(
      ts: data.ts.present ? data.ts.value : this.ts,
      bpm: data.bpm.present ? data.bpm.value : this.bpm,
      quality: data.quality.present ? data.quality.value : this.quality,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HeartRate(')
          ..write('ts: $ts, ')
          ..write('bpm: $bpm, ')
          ..write('quality: $quality, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ts, bpm, quality, uploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HeartRate &&
          other.ts == this.ts &&
          other.bpm == this.bpm &&
          other.quality == this.quality &&
          other.uploaded == this.uploaded);
}

class HeartRatesCompanion extends UpdateCompanion<HeartRate> {
  final Value<int> ts;
  final Value<int> bpm;
  final Value<int> quality;
  final Value<bool> uploaded;
  const HeartRatesCompanion({
    this.ts = const Value.absent(),
    this.bpm = const Value.absent(),
    this.quality = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  HeartRatesCompanion.insert({
    this.ts = const Value.absent(),
    required int bpm,
    required int quality,
    this.uploaded = const Value.absent(),
  }) : bpm = Value(bpm),
       quality = Value(quality);
  static Insertable<HeartRate> custom({
    Expression<int>? ts,
    Expression<int>? bpm,
    Expression<int>? quality,
    Expression<bool>? uploaded,
  }) {
    return RawValuesInsertable({
      if (ts != null) 'ts': ts,
      if (bpm != null) 'bpm': bpm,
      if (quality != null) 'quality': quality,
      if (uploaded != null) 'uploaded': uploaded,
    });
  }

  HeartRatesCompanion copyWith({
    Value<int>? ts,
    Value<int>? bpm,
    Value<int>? quality,
    Value<bool>? uploaded,
  }) {
    return HeartRatesCompanion(
      ts: ts ?? this.ts,
      bpm: bpm ?? this.bpm,
      quality: quality ?? this.quality,
      uploaded: uploaded ?? this.uploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ts.present) {
      map['ts'] = Variable<int>(ts.value);
    }
    if (bpm.present) {
      map['bpm'] = Variable<int>(bpm.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HeartRatesCompanion(')
          ..write('ts: $ts, ')
          ..write('bpm: $bpm, ')
          ..write('quality: $quality, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }
}

class $Spo2SamplesTable extends Spo2Samples
    with TableInfo<$Spo2SamplesTable, Spo2Record> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $Spo2SamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<int> ts = GeneratedColumn<int>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _percentMeta = const VerificationMeta(
    'percent',
  );
  @override
  late final GeneratedColumn<int> percent = GeneratedColumn<int>(
    'percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [ts, percent, quality, uploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spo2_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<Spo2Record> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    }
    if (data.containsKey('percent')) {
      context.handle(
        _percentMeta,
        percent.isAcceptableOrUnknown(data['percent']!, _percentMeta),
      );
    } else if (isInserting) {
      context.missing(_percentMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ts};
  @override
  Spo2Record map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Spo2Record(
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ts'],
      )!,
      percent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percent'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
    );
  }

  @override
  $Spo2SamplesTable createAlias(String alias) {
    return $Spo2SamplesTable(attachedDatabase, alias);
  }
}

class Spo2Record extends DataClass implements Insertable<Spo2Record> {
  final int ts;
  final int percent;
  final int quality;
  final bool uploaded;
  const Spo2Record({
    required this.ts,
    required this.percent,
    required this.quality,
    required this.uploaded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ts'] = Variable<int>(ts);
    map['percent'] = Variable<int>(percent);
    map['quality'] = Variable<int>(quality);
    map['uploaded'] = Variable<bool>(uploaded);
    return map;
  }

  Spo2SamplesCompanion toCompanion(bool nullToAbsent) {
    return Spo2SamplesCompanion(
      ts: Value(ts),
      percent: Value(percent),
      quality: Value(quality),
      uploaded: Value(uploaded),
    );
  }

  factory Spo2Record.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Spo2Record(
      ts: serializer.fromJson<int>(json['ts']),
      percent: serializer.fromJson<int>(json['percent']),
      quality: serializer.fromJson<int>(json['quality']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ts': serializer.toJson<int>(ts),
      'percent': serializer.toJson<int>(percent),
      'quality': serializer.toJson<int>(quality),
      'uploaded': serializer.toJson<bool>(uploaded),
    };
  }

  Spo2Record copyWith({int? ts, int? percent, int? quality, bool? uploaded}) =>
      Spo2Record(
        ts: ts ?? this.ts,
        percent: percent ?? this.percent,
        quality: quality ?? this.quality,
        uploaded: uploaded ?? this.uploaded,
      );
  Spo2Record copyWithCompanion(Spo2SamplesCompanion data) {
    return Spo2Record(
      ts: data.ts.present ? data.ts.value : this.ts,
      percent: data.percent.present ? data.percent.value : this.percent,
      quality: data.quality.present ? data.quality.value : this.quality,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Spo2Record(')
          ..write('ts: $ts, ')
          ..write('percent: $percent, ')
          ..write('quality: $quality, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ts, percent, quality, uploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Spo2Record &&
          other.ts == this.ts &&
          other.percent == this.percent &&
          other.quality == this.quality &&
          other.uploaded == this.uploaded);
}

class Spo2SamplesCompanion extends UpdateCompanion<Spo2Record> {
  final Value<int> ts;
  final Value<int> percent;
  final Value<int> quality;
  final Value<bool> uploaded;
  const Spo2SamplesCompanion({
    this.ts = const Value.absent(),
    this.percent = const Value.absent(),
    this.quality = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  Spo2SamplesCompanion.insert({
    this.ts = const Value.absent(),
    required int percent,
    required int quality,
    this.uploaded = const Value.absent(),
  }) : percent = Value(percent),
       quality = Value(quality);
  static Insertable<Spo2Record> custom({
    Expression<int>? ts,
    Expression<int>? percent,
    Expression<int>? quality,
    Expression<bool>? uploaded,
  }) {
    return RawValuesInsertable({
      if (ts != null) 'ts': ts,
      if (percent != null) 'percent': percent,
      if (quality != null) 'quality': quality,
      if (uploaded != null) 'uploaded': uploaded,
    });
  }

  Spo2SamplesCompanion copyWith({
    Value<int>? ts,
    Value<int>? percent,
    Value<int>? quality,
    Value<bool>? uploaded,
  }) {
    return Spo2SamplesCompanion(
      ts: ts ?? this.ts,
      percent: percent ?? this.percent,
      quality: quality ?? this.quality,
      uploaded: uploaded ?? this.uploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ts.present) {
      map['ts'] = Variable<int>(ts.value);
    }
    if (percent.present) {
      map['percent'] = Variable<int>(percent.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('Spo2SamplesCompanion(')
          ..write('ts: $ts, ')
          ..write('percent: $percent, ')
          ..write('quality: $quality, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }
}

class $SkinTempsTable extends SkinTemps
    with TableInfo<$SkinTempsTable, SkinTemp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkinTempsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<int> ts = GeneratedColumn<int>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tempCentiMeta = const VerificationMeta(
    'tempCenti',
  );
  @override
  late final GeneratedColumn<int> tempCenti = GeneratedColumn<int>(
    'temp_centi',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [ts, tempCenti, uploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skin_temps';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkinTemp> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    }
    if (data.containsKey('temp_centi')) {
      context.handle(
        _tempCentiMeta,
        tempCenti.isAcceptableOrUnknown(data['temp_centi']!, _tempCentiMeta),
      );
    } else if (isInserting) {
      context.missing(_tempCentiMeta);
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ts};
  @override
  SkinTemp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkinTemp(
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ts'],
      )!,
      tempCenti: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}temp_centi'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
    );
  }

  @override
  $SkinTempsTable createAlias(String alias) {
    return $SkinTempsTable(attachedDatabase, alias);
  }
}

class SkinTemp extends DataClass implements Insertable<SkinTemp> {
  final int ts;

  /// 0.01℃単位(仕様 §3)
  final int tempCenti;
  final bool uploaded;
  const SkinTemp({
    required this.ts,
    required this.tempCenti,
    required this.uploaded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ts'] = Variable<int>(ts);
    map['temp_centi'] = Variable<int>(tempCenti);
    map['uploaded'] = Variable<bool>(uploaded);
    return map;
  }

  SkinTempsCompanion toCompanion(bool nullToAbsent) {
    return SkinTempsCompanion(
      ts: Value(ts),
      tempCenti: Value(tempCenti),
      uploaded: Value(uploaded),
    );
  }

  factory SkinTemp.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkinTemp(
      ts: serializer.fromJson<int>(json['ts']),
      tempCenti: serializer.fromJson<int>(json['tempCenti']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ts': serializer.toJson<int>(ts),
      'tempCenti': serializer.toJson<int>(tempCenti),
      'uploaded': serializer.toJson<bool>(uploaded),
    };
  }

  SkinTemp copyWith({int? ts, int? tempCenti, bool? uploaded}) => SkinTemp(
    ts: ts ?? this.ts,
    tempCenti: tempCenti ?? this.tempCenti,
    uploaded: uploaded ?? this.uploaded,
  );
  SkinTemp copyWithCompanion(SkinTempsCompanion data) {
    return SkinTemp(
      ts: data.ts.present ? data.ts.value : this.ts,
      tempCenti: data.tempCenti.present ? data.tempCenti.value : this.tempCenti,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkinTemp(')
          ..write('ts: $ts, ')
          ..write('tempCenti: $tempCenti, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ts, tempCenti, uploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkinTemp &&
          other.ts == this.ts &&
          other.tempCenti == this.tempCenti &&
          other.uploaded == this.uploaded);
}

class SkinTempsCompanion extends UpdateCompanion<SkinTemp> {
  final Value<int> ts;
  final Value<int> tempCenti;
  final Value<bool> uploaded;
  const SkinTempsCompanion({
    this.ts = const Value.absent(),
    this.tempCenti = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  SkinTempsCompanion.insert({
    this.ts = const Value.absent(),
    required int tempCenti,
    this.uploaded = const Value.absent(),
  }) : tempCenti = Value(tempCenti);
  static Insertable<SkinTemp> custom({
    Expression<int>? ts,
    Expression<int>? tempCenti,
    Expression<bool>? uploaded,
  }) {
    return RawValuesInsertable({
      if (ts != null) 'ts': ts,
      if (tempCenti != null) 'temp_centi': tempCenti,
      if (uploaded != null) 'uploaded': uploaded,
    });
  }

  SkinTempsCompanion copyWith({
    Value<int>? ts,
    Value<int>? tempCenti,
    Value<bool>? uploaded,
  }) {
    return SkinTempsCompanion(
      ts: ts ?? this.ts,
      tempCenti: tempCenti ?? this.tempCenti,
      uploaded: uploaded ?? this.uploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ts.present) {
      map['ts'] = Variable<int>(ts.value);
    }
    if (tempCenti.present) {
      map['temp_centi'] = Variable<int>(tempCenti.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkinTempsCompanion(')
          ..write('ts: $ts, ')
          ..write('tempCenti: $tempCenti, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }
}

class $ActivityEpochsTable extends ActivityEpochs
    with TableInfo<$ActivityEpochsTable, ActivityEpoch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivityEpochsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<int> ts = GeneratedColumn<int>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [ts, steps, intensity, uploaded];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activity_epochs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivityEpoch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsMeta);
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    } else if (isInserting) {
      context.missing(_intensityMeta);
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ts};
  @override
  ActivityEpoch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityEpoch(
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ts'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
    );
  }

  @override
  $ActivityEpochsTable createAlias(String alias) {
    return $ActivityEpochsTable(attachedDatabase, alias);
  }
}

class ActivityEpoch extends DataClass implements Insertable<ActivityEpoch> {
  final int ts;
  final int steps;
  final int intensity;
  final bool uploaded;
  const ActivityEpoch({
    required this.ts,
    required this.steps,
    required this.intensity,
    required this.uploaded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ts'] = Variable<int>(ts);
    map['steps'] = Variable<int>(steps);
    map['intensity'] = Variable<int>(intensity);
    map['uploaded'] = Variable<bool>(uploaded);
    return map;
  }

  ActivityEpochsCompanion toCompanion(bool nullToAbsent) {
    return ActivityEpochsCompanion(
      ts: Value(ts),
      steps: Value(steps),
      intensity: Value(intensity),
      uploaded: Value(uploaded),
    );
  }

  factory ActivityEpoch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityEpoch(
      ts: serializer.fromJson<int>(json['ts']),
      steps: serializer.fromJson<int>(json['steps']),
      intensity: serializer.fromJson<int>(json['intensity']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ts': serializer.toJson<int>(ts),
      'steps': serializer.toJson<int>(steps),
      'intensity': serializer.toJson<int>(intensity),
      'uploaded': serializer.toJson<bool>(uploaded),
    };
  }

  ActivityEpoch copyWith({
    int? ts,
    int? steps,
    int? intensity,
    bool? uploaded,
  }) => ActivityEpoch(
    ts: ts ?? this.ts,
    steps: steps ?? this.steps,
    intensity: intensity ?? this.intensity,
    uploaded: uploaded ?? this.uploaded,
  );
  ActivityEpoch copyWithCompanion(ActivityEpochsCompanion data) {
    return ActivityEpoch(
      ts: data.ts.present ? data.ts.value : this.ts,
      steps: data.steps.present ? data.steps.value : this.steps,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityEpoch(')
          ..write('ts: $ts, ')
          ..write('steps: $steps, ')
          ..write('intensity: $intensity, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ts, steps, intensity, uploaded);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityEpoch &&
          other.ts == this.ts &&
          other.steps == this.steps &&
          other.intensity == this.intensity &&
          other.uploaded == this.uploaded);
}

class ActivityEpochsCompanion extends UpdateCompanion<ActivityEpoch> {
  final Value<int> ts;
  final Value<int> steps;
  final Value<int> intensity;
  final Value<bool> uploaded;
  const ActivityEpochsCompanion({
    this.ts = const Value.absent(),
    this.steps = const Value.absent(),
    this.intensity = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  ActivityEpochsCompanion.insert({
    this.ts = const Value.absent(),
    required int steps,
    required int intensity,
    this.uploaded = const Value.absent(),
  }) : steps = Value(steps),
       intensity = Value(intensity);
  static Insertable<ActivityEpoch> custom({
    Expression<int>? ts,
    Expression<int>? steps,
    Expression<int>? intensity,
    Expression<bool>? uploaded,
  }) {
    return RawValuesInsertable({
      if (ts != null) 'ts': ts,
      if (steps != null) 'steps': steps,
      if (intensity != null) 'intensity': intensity,
      if (uploaded != null) 'uploaded': uploaded,
    });
  }

  ActivityEpochsCompanion copyWith({
    Value<int>? ts,
    Value<int>? steps,
    Value<int>? intensity,
    Value<bool>? uploaded,
  }) {
    return ActivityEpochsCompanion(
      ts: ts ?? this.ts,
      steps: steps ?? this.steps,
      intensity: intensity ?? this.intensity,
      uploaded: uploaded ?? this.uploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ts.present) {
      map['ts'] = Variable<int>(ts.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivityEpochsCompanion(')
          ..write('ts: $ts, ')
          ..write('steps: $steps, ')
          ..write('intensity: $intensity, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }
}

class $DeviceEventsTable extends DeviceEvents
    with TableInfo<$DeviceEventsTable, DeviceEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<int> ts = GeneratedColumn<int>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<int> kind = GeneratedColumn<int>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [ts, kind, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeviceEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ts, kind};
  @override
  DeviceEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceEvent(
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ts'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kind'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $DeviceEventsTable createAlias(String alias) {
    return $DeviceEventsTable(attachedDatabase, alias);
  }
}

class DeviceEvent extends DataClass implements Insertable<DeviceEvent> {
  final int ts;
  final int kind;
  final int value;
  const DeviceEvent({
    required this.ts,
    required this.kind,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ts'] = Variable<int>(ts);
    map['kind'] = Variable<int>(kind);
    map['value'] = Variable<int>(value);
    return map;
  }

  DeviceEventsCompanion toCompanion(bool nullToAbsent) {
    return DeviceEventsCompanion(
      ts: Value(ts),
      kind: Value(kind),
      value: Value(value),
    );
  }

  factory DeviceEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceEvent(
      ts: serializer.fromJson<int>(json['ts']),
      kind: serializer.fromJson<int>(json['kind']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ts': serializer.toJson<int>(ts),
      'kind': serializer.toJson<int>(kind),
      'value': serializer.toJson<int>(value),
    };
  }

  DeviceEvent copyWith({int? ts, int? kind, int? value}) => DeviceEvent(
    ts: ts ?? this.ts,
    kind: kind ?? this.kind,
    value: value ?? this.value,
  );
  DeviceEvent copyWithCompanion(DeviceEventsCompanion data) {
    return DeviceEvent(
      ts: data.ts.present ? data.ts.value : this.ts,
      kind: data.kind.present ? data.kind.value : this.kind,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceEvent(')
          ..write('ts: $ts, ')
          ..write('kind: $kind, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ts, kind, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceEvent &&
          other.ts == this.ts &&
          other.kind == this.kind &&
          other.value == this.value);
}

class DeviceEventsCompanion extends UpdateCompanion<DeviceEvent> {
  final Value<int> ts;
  final Value<int> kind;
  final Value<int> value;
  final Value<int> rowid;
  const DeviceEventsCompanion({
    this.ts = const Value.absent(),
    this.kind = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeviceEventsCompanion.insert({
    required int ts,
    required int kind,
    required int value,
    this.rowid = const Value.absent(),
  }) : ts = Value(ts),
       kind = Value(kind),
       value = Value(value);
  static Insertable<DeviceEvent> custom({
    Expression<int>? ts,
    Expression<int>? kind,
    Expression<int>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ts != null) 'ts': ts,
      if (kind != null) 'kind': kind,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeviceEventsCompanion copyWith({
    Value<int>? ts,
    Value<int>? kind,
    Value<int>? value,
    Value<int>? rowid,
  }) {
    return DeviceEventsCompanion(
      ts: ts ?? this.ts,
      kind: kind ?? this.kind,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ts.present) {
      map['ts'] = Variable<int>(ts.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(kind.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceEventsCompanion(')
          ..write('ts: $ts, ')
          ..write('kind: $kind, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepSessionsTable extends SleepSessions
    with TableInfo<$SleepSessionsTable, SleepSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _startTsMeta = const VerificationMeta(
    'startTs',
  );
  @override
  late final GeneratedColumn<int> startTs = GeneratedColumn<int>(
    'start_ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endTsMeta = const VerificationMeta('endTs');
  @override
  late final GeneratedColumn<int> endTs = GeneratedColumn<int>(
    'end_ts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMinMeta = const VerificationMeta(
    'totalMin',
  );
  @override
  late final GeneratedColumn<int> totalMin = GeneratedColumn<int>(
    'total_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deepMinMeta = const VerificationMeta(
    'deepMin',
  );
  @override
  late final GeneratedColumn<int> deepMin = GeneratedColumn<int>(
    'deep_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lightMinMeta = const VerificationMeta(
    'lightMin',
  );
  @override
  late final GeneratedColumn<int> lightMin = GeneratedColumn<int>(
    'light_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _awakeMinMeta = const VerificationMeta(
    'awakeMin',
  );
  @override
  late final GeneratedColumn<int> awakeMin = GeneratedColumn<int>(
    'awake_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedMeta = const VerificationMeta(
    'uploaded',
  );
  @override
  late final GeneratedColumn<bool> uploaded = GeneratedColumn<bool>(
    'uploaded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("uploaded" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    startTs,
    endTs,
    totalMin,
    deepMin,
    lightMin,
    awakeMin,
    uploaded,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('start_ts')) {
      context.handle(
        _startTsMeta,
        startTs.isAcceptableOrUnknown(data['start_ts']!, _startTsMeta),
      );
    }
    if (data.containsKey('end_ts')) {
      context.handle(
        _endTsMeta,
        endTs.isAcceptableOrUnknown(data['end_ts']!, _endTsMeta),
      );
    } else if (isInserting) {
      context.missing(_endTsMeta);
    }
    if (data.containsKey('total_min')) {
      context.handle(
        _totalMinMeta,
        totalMin.isAcceptableOrUnknown(data['total_min']!, _totalMinMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMinMeta);
    }
    if (data.containsKey('deep_min')) {
      context.handle(
        _deepMinMeta,
        deepMin.isAcceptableOrUnknown(data['deep_min']!, _deepMinMeta),
      );
    } else if (isInserting) {
      context.missing(_deepMinMeta);
    }
    if (data.containsKey('light_min')) {
      context.handle(
        _lightMinMeta,
        lightMin.isAcceptableOrUnknown(data['light_min']!, _lightMinMeta),
      );
    } else if (isInserting) {
      context.missing(_lightMinMeta);
    }
    if (data.containsKey('awake_min')) {
      context.handle(
        _awakeMinMeta,
        awakeMin.isAcceptableOrUnknown(data['awake_min']!, _awakeMinMeta),
      );
    } else if (isInserting) {
      context.missing(_awakeMinMeta);
    }
    if (data.containsKey('uploaded')) {
      context.handle(
        _uploadedMeta,
        uploaded.isAcceptableOrUnknown(data['uploaded']!, _uploadedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {startTs};
  @override
  SleepSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSession(
      startTs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_ts'],
      )!,
      endTs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_ts'],
      )!,
      totalMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_min'],
      )!,
      deepMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deep_min'],
      )!,
      lightMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}light_min'],
      )!,
      awakeMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awake_min'],
      )!,
      uploaded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}uploaded'],
      )!,
    );
  }

  @override
  $SleepSessionsTable createAlias(String alias) {
    return $SleepSessionsTable(attachedDatabase, alias);
  }
}

class SleepSession extends DataClass implements Insertable<SleepSession> {
  final int startTs;
  final int endTs;
  final int totalMin;
  final int deepMin;
  final int lightMin;
  final int awakeMin;
  final bool uploaded;
  const SleepSession({
    required this.startTs,
    required this.endTs,
    required this.totalMin,
    required this.deepMin,
    required this.lightMin,
    required this.awakeMin,
    required this.uploaded,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['start_ts'] = Variable<int>(startTs);
    map['end_ts'] = Variable<int>(endTs);
    map['total_min'] = Variable<int>(totalMin);
    map['deep_min'] = Variable<int>(deepMin);
    map['light_min'] = Variable<int>(lightMin);
    map['awake_min'] = Variable<int>(awakeMin);
    map['uploaded'] = Variable<bool>(uploaded);
    return map;
  }

  SleepSessionsCompanion toCompanion(bool nullToAbsent) {
    return SleepSessionsCompanion(
      startTs: Value(startTs),
      endTs: Value(endTs),
      totalMin: Value(totalMin),
      deepMin: Value(deepMin),
      lightMin: Value(lightMin),
      awakeMin: Value(awakeMin),
      uploaded: Value(uploaded),
    );
  }

  factory SleepSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSession(
      startTs: serializer.fromJson<int>(json['startTs']),
      endTs: serializer.fromJson<int>(json['endTs']),
      totalMin: serializer.fromJson<int>(json['totalMin']),
      deepMin: serializer.fromJson<int>(json['deepMin']),
      lightMin: serializer.fromJson<int>(json['lightMin']),
      awakeMin: serializer.fromJson<int>(json['awakeMin']),
      uploaded: serializer.fromJson<bool>(json['uploaded']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'startTs': serializer.toJson<int>(startTs),
      'endTs': serializer.toJson<int>(endTs),
      'totalMin': serializer.toJson<int>(totalMin),
      'deepMin': serializer.toJson<int>(deepMin),
      'lightMin': serializer.toJson<int>(lightMin),
      'awakeMin': serializer.toJson<int>(awakeMin),
      'uploaded': serializer.toJson<bool>(uploaded),
    };
  }

  SleepSession copyWith({
    int? startTs,
    int? endTs,
    int? totalMin,
    int? deepMin,
    int? lightMin,
    int? awakeMin,
    bool? uploaded,
  }) => SleepSession(
    startTs: startTs ?? this.startTs,
    endTs: endTs ?? this.endTs,
    totalMin: totalMin ?? this.totalMin,
    deepMin: deepMin ?? this.deepMin,
    lightMin: lightMin ?? this.lightMin,
    awakeMin: awakeMin ?? this.awakeMin,
    uploaded: uploaded ?? this.uploaded,
  );
  SleepSession copyWithCompanion(SleepSessionsCompanion data) {
    return SleepSession(
      startTs: data.startTs.present ? data.startTs.value : this.startTs,
      endTs: data.endTs.present ? data.endTs.value : this.endTs,
      totalMin: data.totalMin.present ? data.totalMin.value : this.totalMin,
      deepMin: data.deepMin.present ? data.deepMin.value : this.deepMin,
      lightMin: data.lightMin.present ? data.lightMin.value : this.lightMin,
      awakeMin: data.awakeMin.present ? data.awakeMin.value : this.awakeMin,
      uploaded: data.uploaded.present ? data.uploaded.value : this.uploaded,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSession(')
          ..write('startTs: $startTs, ')
          ..write('endTs: $endTs, ')
          ..write('totalMin: $totalMin, ')
          ..write('deepMin: $deepMin, ')
          ..write('lightMin: $lightMin, ')
          ..write('awakeMin: $awakeMin, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    startTs,
    endTs,
    totalMin,
    deepMin,
    lightMin,
    awakeMin,
    uploaded,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSession &&
          other.startTs == this.startTs &&
          other.endTs == this.endTs &&
          other.totalMin == this.totalMin &&
          other.deepMin == this.deepMin &&
          other.lightMin == this.lightMin &&
          other.awakeMin == this.awakeMin &&
          other.uploaded == this.uploaded);
}

class SleepSessionsCompanion extends UpdateCompanion<SleepSession> {
  final Value<int> startTs;
  final Value<int> endTs;
  final Value<int> totalMin;
  final Value<int> deepMin;
  final Value<int> lightMin;
  final Value<int> awakeMin;
  final Value<bool> uploaded;
  const SleepSessionsCompanion({
    this.startTs = const Value.absent(),
    this.endTs = const Value.absent(),
    this.totalMin = const Value.absent(),
    this.deepMin = const Value.absent(),
    this.lightMin = const Value.absent(),
    this.awakeMin = const Value.absent(),
    this.uploaded = const Value.absent(),
  });
  SleepSessionsCompanion.insert({
    this.startTs = const Value.absent(),
    required int endTs,
    required int totalMin,
    required int deepMin,
    required int lightMin,
    required int awakeMin,
    this.uploaded = const Value.absent(),
  }) : endTs = Value(endTs),
       totalMin = Value(totalMin),
       deepMin = Value(deepMin),
       lightMin = Value(lightMin),
       awakeMin = Value(awakeMin);
  static Insertable<SleepSession> custom({
    Expression<int>? startTs,
    Expression<int>? endTs,
    Expression<int>? totalMin,
    Expression<int>? deepMin,
    Expression<int>? lightMin,
    Expression<int>? awakeMin,
    Expression<bool>? uploaded,
  }) {
    return RawValuesInsertable({
      if (startTs != null) 'start_ts': startTs,
      if (endTs != null) 'end_ts': endTs,
      if (totalMin != null) 'total_min': totalMin,
      if (deepMin != null) 'deep_min': deepMin,
      if (lightMin != null) 'light_min': lightMin,
      if (awakeMin != null) 'awake_min': awakeMin,
      if (uploaded != null) 'uploaded': uploaded,
    });
  }

  SleepSessionsCompanion copyWith({
    Value<int>? startTs,
    Value<int>? endTs,
    Value<int>? totalMin,
    Value<int>? deepMin,
    Value<int>? lightMin,
    Value<int>? awakeMin,
    Value<bool>? uploaded,
  }) {
    return SleepSessionsCompanion(
      startTs: startTs ?? this.startTs,
      endTs: endTs ?? this.endTs,
      totalMin: totalMin ?? this.totalMin,
      deepMin: deepMin ?? this.deepMin,
      lightMin: lightMin ?? this.lightMin,
      awakeMin: awakeMin ?? this.awakeMin,
      uploaded: uploaded ?? this.uploaded,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (startTs.present) {
      map['start_ts'] = Variable<int>(startTs.value);
    }
    if (endTs.present) {
      map['end_ts'] = Variable<int>(endTs.value);
    }
    if (totalMin.present) {
      map['total_min'] = Variable<int>(totalMin.value);
    }
    if (deepMin.present) {
      map['deep_min'] = Variable<int>(deepMin.value);
    }
    if (lightMin.present) {
      map['light_min'] = Variable<int>(lightMin.value);
    }
    if (awakeMin.present) {
      map['awake_min'] = Variable<int>(awakeMin.value);
    }
    if (uploaded.present) {
      map['uploaded'] = Variable<bool>(uploaded.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionsCompanion(')
          ..write('startTs: $startTs, ')
          ..write('endTs: $endTs, ')
          ..write('totalMin: $totalMin, ')
          ..write('deepMin: $deepMin, ')
          ..write('lightMin: $lightMin, ')
          ..write('awakeMin: $awakeMin, ')
          ..write('uploaded: $uploaded')
          ..write(')'))
        .toString();
  }
}

class $SyncStatesTable extends SyncStates
    with TableInfo<$SyncStatesTable, SyncState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SyncState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncState(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SyncStatesTable createAlias(String alias) {
    return $SyncStatesTable(attachedDatabase, alias);
  }
}

class SyncState extends DataClass implements Insertable<SyncState> {
  final String key;
  final String value;
  const SyncState({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SyncStatesCompanion toCompanion(bool nullToAbsent) {
    return SyncStatesCompanion(key: Value(key), value: Value(value));
  }

  factory SyncState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncState(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SyncState copyWith({String? key, String? value}) =>
      SyncState(key: key ?? this.key, value: value ?? this.value);
  SyncState copyWithCompanion(SyncStatesCompanion data) {
    return SyncState(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncState(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncState &&
          other.key == this.key &&
          other.value == this.value);
}

class SyncStatesCompanion extends UpdateCompanion<SyncState> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SyncStatesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStatesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SyncState> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStatesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SyncStatesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStatesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $HeartRatesTable heartRates = $HeartRatesTable(this);
  late final $Spo2SamplesTable spo2Samples = $Spo2SamplesTable(this);
  late final $SkinTempsTable skinTemps = $SkinTempsTable(this);
  late final $ActivityEpochsTable activityEpochs = $ActivityEpochsTable(this);
  late final $DeviceEventsTable deviceEvents = $DeviceEventsTable(this);
  late final $SleepSessionsTable sleepSessions = $SleepSessionsTable(this);
  late final $SyncStatesTable syncStates = $SyncStatesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    heartRates,
    spo2Samples,
    skinTemps,
    activityEpochs,
    deviceEvents,
    sleepSessions,
    syncStates,
  ];
}

typedef $$HeartRatesTableCreateCompanionBuilder =
    HeartRatesCompanion Function({
      Value<int> ts,
      required int bpm,
      required int quality,
      Value<bool> uploaded,
    });
typedef $$HeartRatesTableUpdateCompanionBuilder =
    HeartRatesCompanion Function({
      Value<int> ts,
      Value<int> bpm,
      Value<int> quality,
      Value<bool> uploaded,
    });

class $$HeartRatesTableFilterComposer
    extends Composer<_$AppDb, $HeartRatesTable> {
  $$HeartRatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bpm => $composableBuilder(
    column: $table.bpm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HeartRatesTableOrderingComposer
    extends Composer<_$AppDb, $HeartRatesTable> {
  $$HeartRatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bpm => $composableBuilder(
    column: $table.bpm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HeartRatesTableAnnotationComposer
    extends Composer<_$AppDb, $HeartRatesTable> {
  $$HeartRatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<int> get bpm =>
      $composableBuilder(column: $table.bpm, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);
}

class $$HeartRatesTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $HeartRatesTable,
          HeartRate,
          $$HeartRatesTableFilterComposer,
          $$HeartRatesTableOrderingComposer,
          $$HeartRatesTableAnnotationComposer,
          $$HeartRatesTableCreateCompanionBuilder,
          $$HeartRatesTableUpdateCompanionBuilder,
          (HeartRate, BaseReferences<_$AppDb, $HeartRatesTable, HeartRate>),
          HeartRate,
          PrefetchHooks Function()
        > {
  $$HeartRatesTableTableManager(_$AppDb db, $HeartRatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HeartRatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HeartRatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HeartRatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                Value<int> bpm = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => HeartRatesCompanion(
                ts: ts,
                bpm: bpm,
                quality: quality,
                uploaded: uploaded,
              ),
          createCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                required int bpm,
                required int quality,
                Value<bool> uploaded = const Value.absent(),
              }) => HeartRatesCompanion.insert(
                ts: ts,
                bpm: bpm,
                quality: quality,
                uploaded: uploaded,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HeartRatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $HeartRatesTable,
      HeartRate,
      $$HeartRatesTableFilterComposer,
      $$HeartRatesTableOrderingComposer,
      $$HeartRatesTableAnnotationComposer,
      $$HeartRatesTableCreateCompanionBuilder,
      $$HeartRatesTableUpdateCompanionBuilder,
      (HeartRate, BaseReferences<_$AppDb, $HeartRatesTable, HeartRate>),
      HeartRate,
      PrefetchHooks Function()
    >;
typedef $$Spo2SamplesTableCreateCompanionBuilder =
    Spo2SamplesCompanion Function({
      Value<int> ts,
      required int percent,
      required int quality,
      Value<bool> uploaded,
    });
typedef $$Spo2SamplesTableUpdateCompanionBuilder =
    Spo2SamplesCompanion Function({
      Value<int> ts,
      Value<int> percent,
      Value<int> quality,
      Value<bool> uploaded,
    });

class $$Spo2SamplesTableFilterComposer
    extends Composer<_$AppDb, $Spo2SamplesTable> {
  $$Spo2SamplesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percent => $composableBuilder(
    column: $table.percent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$Spo2SamplesTableOrderingComposer
    extends Composer<_$AppDb, $Spo2SamplesTable> {
  $$Spo2SamplesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percent => $composableBuilder(
    column: $table.percent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$Spo2SamplesTableAnnotationComposer
    extends Composer<_$AppDb, $Spo2SamplesTable> {
  $$Spo2SamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<int> get percent =>
      $composableBuilder(column: $table.percent, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);
}

class $$Spo2SamplesTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $Spo2SamplesTable,
          Spo2Record,
          $$Spo2SamplesTableFilterComposer,
          $$Spo2SamplesTableOrderingComposer,
          $$Spo2SamplesTableAnnotationComposer,
          $$Spo2SamplesTableCreateCompanionBuilder,
          $$Spo2SamplesTableUpdateCompanionBuilder,
          (Spo2Record, BaseReferences<_$AppDb, $Spo2SamplesTable, Spo2Record>),
          Spo2Record,
          PrefetchHooks Function()
        > {
  $$Spo2SamplesTableTableManager(_$AppDb db, $Spo2SamplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$Spo2SamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$Spo2SamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$Spo2SamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                Value<int> percent = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => Spo2SamplesCompanion(
                ts: ts,
                percent: percent,
                quality: quality,
                uploaded: uploaded,
              ),
          createCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                required int percent,
                required int quality,
                Value<bool> uploaded = const Value.absent(),
              }) => Spo2SamplesCompanion.insert(
                ts: ts,
                percent: percent,
                quality: quality,
                uploaded: uploaded,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$Spo2SamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $Spo2SamplesTable,
      Spo2Record,
      $$Spo2SamplesTableFilterComposer,
      $$Spo2SamplesTableOrderingComposer,
      $$Spo2SamplesTableAnnotationComposer,
      $$Spo2SamplesTableCreateCompanionBuilder,
      $$Spo2SamplesTableUpdateCompanionBuilder,
      (Spo2Record, BaseReferences<_$AppDb, $Spo2SamplesTable, Spo2Record>),
      Spo2Record,
      PrefetchHooks Function()
    >;
typedef $$SkinTempsTableCreateCompanionBuilder =
    SkinTempsCompanion Function({
      Value<int> ts,
      required int tempCenti,
      Value<bool> uploaded,
    });
typedef $$SkinTempsTableUpdateCompanionBuilder =
    SkinTempsCompanion Function({
      Value<int> ts,
      Value<int> tempCenti,
      Value<bool> uploaded,
    });

class $$SkinTempsTableFilterComposer
    extends Composer<_$AppDb, $SkinTempsTable> {
  $$SkinTempsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tempCenti => $composableBuilder(
    column: $table.tempCenti,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SkinTempsTableOrderingComposer
    extends Composer<_$AppDb, $SkinTempsTable> {
  $$SkinTempsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tempCenti => $composableBuilder(
    column: $table.tempCenti,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SkinTempsTableAnnotationComposer
    extends Composer<_$AppDb, $SkinTempsTable> {
  $$SkinTempsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<int> get tempCenti =>
      $composableBuilder(column: $table.tempCenti, builder: (column) => column);

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);
}

class $$SkinTempsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SkinTempsTable,
          SkinTemp,
          $$SkinTempsTableFilterComposer,
          $$SkinTempsTableOrderingComposer,
          $$SkinTempsTableAnnotationComposer,
          $$SkinTempsTableCreateCompanionBuilder,
          $$SkinTempsTableUpdateCompanionBuilder,
          (SkinTemp, BaseReferences<_$AppDb, $SkinTempsTable, SkinTemp>),
          SkinTemp,
          PrefetchHooks Function()
        > {
  $$SkinTempsTableTableManager(_$AppDb db, $SkinTempsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkinTempsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkinTempsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkinTempsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                Value<int> tempCenti = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => SkinTempsCompanion(
                ts: ts,
                tempCenti: tempCenti,
                uploaded: uploaded,
              ),
          createCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                required int tempCenti,
                Value<bool> uploaded = const Value.absent(),
              }) => SkinTempsCompanion.insert(
                ts: ts,
                tempCenti: tempCenti,
                uploaded: uploaded,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SkinTempsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SkinTempsTable,
      SkinTemp,
      $$SkinTempsTableFilterComposer,
      $$SkinTempsTableOrderingComposer,
      $$SkinTempsTableAnnotationComposer,
      $$SkinTempsTableCreateCompanionBuilder,
      $$SkinTempsTableUpdateCompanionBuilder,
      (SkinTemp, BaseReferences<_$AppDb, $SkinTempsTable, SkinTemp>),
      SkinTemp,
      PrefetchHooks Function()
    >;
typedef $$ActivityEpochsTableCreateCompanionBuilder =
    ActivityEpochsCompanion Function({
      Value<int> ts,
      required int steps,
      required int intensity,
      Value<bool> uploaded,
    });
typedef $$ActivityEpochsTableUpdateCompanionBuilder =
    ActivityEpochsCompanion Function({
      Value<int> ts,
      Value<int> steps,
      Value<int> intensity,
      Value<bool> uploaded,
    });

class $$ActivityEpochsTableFilterComposer
    extends Composer<_$AppDb, $ActivityEpochsTable> {
  $$ActivityEpochsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActivityEpochsTableOrderingComposer
    extends Composer<_$AppDb, $ActivityEpochsTable> {
  $$ActivityEpochsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivityEpochsTableAnnotationComposer
    extends Composer<_$AppDb, $ActivityEpochsTable> {
  $$ActivityEpochsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);
}

class $$ActivityEpochsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $ActivityEpochsTable,
          ActivityEpoch,
          $$ActivityEpochsTableFilterComposer,
          $$ActivityEpochsTableOrderingComposer,
          $$ActivityEpochsTableAnnotationComposer,
          $$ActivityEpochsTableCreateCompanionBuilder,
          $$ActivityEpochsTableUpdateCompanionBuilder,
          (
            ActivityEpoch,
            BaseReferences<_$AppDb, $ActivityEpochsTable, ActivityEpoch>,
          ),
          ActivityEpoch,
          PrefetchHooks Function()
        > {
  $$ActivityEpochsTableTableManager(_$AppDb db, $ActivityEpochsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivityEpochsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivityEpochsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivityEpochsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<int> intensity = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => ActivityEpochsCompanion(
                ts: ts,
                steps: steps,
                intensity: intensity,
                uploaded: uploaded,
              ),
          createCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                required int steps,
                required int intensity,
                Value<bool> uploaded = const Value.absent(),
              }) => ActivityEpochsCompanion.insert(
                ts: ts,
                steps: steps,
                intensity: intensity,
                uploaded: uploaded,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActivityEpochsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $ActivityEpochsTable,
      ActivityEpoch,
      $$ActivityEpochsTableFilterComposer,
      $$ActivityEpochsTableOrderingComposer,
      $$ActivityEpochsTableAnnotationComposer,
      $$ActivityEpochsTableCreateCompanionBuilder,
      $$ActivityEpochsTableUpdateCompanionBuilder,
      (
        ActivityEpoch,
        BaseReferences<_$AppDb, $ActivityEpochsTable, ActivityEpoch>,
      ),
      ActivityEpoch,
      PrefetchHooks Function()
    >;
typedef $$DeviceEventsTableCreateCompanionBuilder =
    DeviceEventsCompanion Function({
      required int ts,
      required int kind,
      required int value,
      Value<int> rowid,
    });
typedef $$DeviceEventsTableUpdateCompanionBuilder =
    DeviceEventsCompanion Function({
      Value<int> ts,
      Value<int> kind,
      Value<int> value,
      Value<int> rowid,
    });

class $$DeviceEventsTableFilterComposer
    extends Composer<_$AppDb, $DeviceEventsTable> {
  $$DeviceEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DeviceEventsTableOrderingComposer
    extends Composer<_$AppDb, $DeviceEventsTable> {
  $$DeviceEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DeviceEventsTableAnnotationComposer
    extends Composer<_$AppDb, $DeviceEventsTable> {
  $$DeviceEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$DeviceEventsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $DeviceEventsTable,
          DeviceEvent,
          $$DeviceEventsTableFilterComposer,
          $$DeviceEventsTableOrderingComposer,
          $$DeviceEventsTableAnnotationComposer,
          $$DeviceEventsTableCreateCompanionBuilder,
          $$DeviceEventsTableUpdateCompanionBuilder,
          (
            DeviceEvent,
            BaseReferences<_$AppDb, $DeviceEventsTable, DeviceEvent>,
          ),
          DeviceEvent,
          PrefetchHooks Function()
        > {
  $$DeviceEventsTableTableManager(_$AppDb db, $DeviceEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeviceEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeviceEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeviceEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ts = const Value.absent(),
                Value<int> kind = const Value.absent(),
                Value<int> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeviceEventsCompanion(
                ts: ts,
                kind: kind,
                value: value,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int ts,
                required int kind,
                required int value,
                Value<int> rowid = const Value.absent(),
              }) => DeviceEventsCompanion.insert(
                ts: ts,
                kind: kind,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DeviceEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $DeviceEventsTable,
      DeviceEvent,
      $$DeviceEventsTableFilterComposer,
      $$DeviceEventsTableOrderingComposer,
      $$DeviceEventsTableAnnotationComposer,
      $$DeviceEventsTableCreateCompanionBuilder,
      $$DeviceEventsTableUpdateCompanionBuilder,
      (DeviceEvent, BaseReferences<_$AppDb, $DeviceEventsTable, DeviceEvent>),
      DeviceEvent,
      PrefetchHooks Function()
    >;
typedef $$SleepSessionsTableCreateCompanionBuilder =
    SleepSessionsCompanion Function({
      Value<int> startTs,
      required int endTs,
      required int totalMin,
      required int deepMin,
      required int lightMin,
      required int awakeMin,
      Value<bool> uploaded,
    });
typedef $$SleepSessionsTableUpdateCompanionBuilder =
    SleepSessionsCompanion Function({
      Value<int> startTs,
      Value<int> endTs,
      Value<int> totalMin,
      Value<int> deepMin,
      Value<int> lightMin,
      Value<int> awakeMin,
      Value<bool> uploaded,
    });

class $$SleepSessionsTableFilterComposer
    extends Composer<_$AppDb, $SleepSessionsTable> {
  $$SleepSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get startTs => $composableBuilder(
    column: $table.startTs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endTs => $composableBuilder(
    column: $table.endTs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMin => $composableBuilder(
    column: $table.totalMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deepMin => $composableBuilder(
    column: $table.deepMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lightMin => $composableBuilder(
    column: $table.lightMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakeMin => $composableBuilder(
    column: $table.awakeMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepSessionsTableOrderingComposer
    extends Composer<_$AppDb, $SleepSessionsTable> {
  $$SleepSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get startTs => $composableBuilder(
    column: $table.startTs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endTs => $composableBuilder(
    column: $table.endTs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMin => $composableBuilder(
    column: $table.totalMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deepMin => $composableBuilder(
    column: $table.deepMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lightMin => $composableBuilder(
    column: $table.lightMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakeMin => $composableBuilder(
    column: $table.awakeMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get uploaded => $composableBuilder(
    column: $table.uploaded,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepSessionsTableAnnotationComposer
    extends Composer<_$AppDb, $SleepSessionsTable> {
  $$SleepSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get startTs =>
      $composableBuilder(column: $table.startTs, builder: (column) => column);

  GeneratedColumn<int> get endTs =>
      $composableBuilder(column: $table.endTs, builder: (column) => column);

  GeneratedColumn<int> get totalMin =>
      $composableBuilder(column: $table.totalMin, builder: (column) => column);

  GeneratedColumn<int> get deepMin =>
      $composableBuilder(column: $table.deepMin, builder: (column) => column);

  GeneratedColumn<int> get lightMin =>
      $composableBuilder(column: $table.lightMin, builder: (column) => column);

  GeneratedColumn<int> get awakeMin =>
      $composableBuilder(column: $table.awakeMin, builder: (column) => column);

  GeneratedColumn<bool> get uploaded =>
      $composableBuilder(column: $table.uploaded, builder: (column) => column);
}

class $$SleepSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SleepSessionsTable,
          SleepSession,
          $$SleepSessionsTableFilterComposer,
          $$SleepSessionsTableOrderingComposer,
          $$SleepSessionsTableAnnotationComposer,
          $$SleepSessionsTableCreateCompanionBuilder,
          $$SleepSessionsTableUpdateCompanionBuilder,
          (
            SleepSession,
            BaseReferences<_$AppDb, $SleepSessionsTable, SleepSession>,
          ),
          SleepSession,
          PrefetchHooks Function()
        > {
  $$SleepSessionsTableTableManager(_$AppDb db, $SleepSessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> startTs = const Value.absent(),
                Value<int> endTs = const Value.absent(),
                Value<int> totalMin = const Value.absent(),
                Value<int> deepMin = const Value.absent(),
                Value<int> lightMin = const Value.absent(),
                Value<int> awakeMin = const Value.absent(),
                Value<bool> uploaded = const Value.absent(),
              }) => SleepSessionsCompanion(
                startTs: startTs,
                endTs: endTs,
                totalMin: totalMin,
                deepMin: deepMin,
                lightMin: lightMin,
                awakeMin: awakeMin,
                uploaded: uploaded,
              ),
          createCompanionCallback:
              ({
                Value<int> startTs = const Value.absent(),
                required int endTs,
                required int totalMin,
                required int deepMin,
                required int lightMin,
                required int awakeMin,
                Value<bool> uploaded = const Value.absent(),
              }) => SleepSessionsCompanion.insert(
                startTs: startTs,
                endTs: endTs,
                totalMin: totalMin,
                deepMin: deepMin,
                lightMin: lightMin,
                awakeMin: awakeMin,
                uploaded: uploaded,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SleepSessionsTable,
      SleepSession,
      $$SleepSessionsTableFilterComposer,
      $$SleepSessionsTableOrderingComposer,
      $$SleepSessionsTableAnnotationComposer,
      $$SleepSessionsTableCreateCompanionBuilder,
      $$SleepSessionsTableUpdateCompanionBuilder,
      (
        SleepSession,
        BaseReferences<_$AppDb, $SleepSessionsTable, SleepSession>,
      ),
      SleepSession,
      PrefetchHooks Function()
    >;
typedef $$SyncStatesTableCreateCompanionBuilder =
    SyncStatesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SyncStatesTableUpdateCompanionBuilder =
    SyncStatesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SyncStatesTableFilterComposer
    extends Composer<_$AppDb, $SyncStatesTable> {
  $$SyncStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStatesTableOrderingComposer
    extends Composer<_$AppDb, $SyncStatesTable> {
  $$SyncStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStatesTableAnnotationComposer
    extends Composer<_$AppDb, $SyncStatesTable> {
  $$SyncStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SyncStatesTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SyncStatesTable,
          SyncState,
          $$SyncStatesTableFilterComposer,
          $$SyncStatesTableOrderingComposer,
          $$SyncStatesTableAnnotationComposer,
          $$SyncStatesTableCreateCompanionBuilder,
          $$SyncStatesTableUpdateCompanionBuilder,
          (SyncState, BaseReferences<_$AppDb, $SyncStatesTable, SyncState>),
          SyncState,
          PrefetchHooks Function()
        > {
  $$SyncStatesTableTableManager(_$AppDb db, $SyncStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SyncStatesTable,
      SyncState,
      $$SyncStatesTableFilterComposer,
      $$SyncStatesTableOrderingComposer,
      $$SyncStatesTableAnnotationComposer,
      $$SyncStatesTableCreateCompanionBuilder,
      $$SyncStatesTableUpdateCompanionBuilder,
      (SyncState, BaseReferences<_$AppDb, $SyncStatesTable, SyncState>),
      SyncState,
      PrefetchHooks Function()
    >;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$HeartRatesTableTableManager get heartRates =>
      $$HeartRatesTableTableManager(_db, _db.heartRates);
  $$Spo2SamplesTableTableManager get spo2Samples =>
      $$Spo2SamplesTableTableManager(_db, _db.spo2Samples);
  $$SkinTempsTableTableManager get skinTemps =>
      $$SkinTempsTableTableManager(_db, _db.skinTemps);
  $$ActivityEpochsTableTableManager get activityEpochs =>
      $$ActivityEpochsTableTableManager(_db, _db.activityEpochs);
  $$DeviceEventsTableTableManager get deviceEvents =>
      $$DeviceEventsTableTableManager(_db, _db.deviceEvents);
  $$SleepSessionsTableTableManager get sleepSessions =>
      $$SleepSessionsTableTableManager(_db, _db.sleepSessions);
  $$SyncStatesTableTableManager get syncStates =>
      $$SyncStatesTableTableManager(_db, _db.syncStates);
}
