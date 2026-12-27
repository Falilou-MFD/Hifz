// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PassagesTable extends Passages with TableInfo<$PassagesTable, Passage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PassagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _riwayaMeta = const VerificationMeta('riwaya');
  @override
  late final GeneratedColumn<String> riwaya = GeneratedColumn<String>(
    'riwaya',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahStartMeta = const VerificationMeta(
    'ayahStart',
  );
  @override
  late final GeneratedColumn<int> ayahStart = GeneratedColumn<int>(
    'ayah_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahEndMeta = const VerificationMeta(
    'ayahEnd',
  );
  @override
  late final GeneratedColumn<int> ayahEnd = GeneratedColumn<int>(
    'ayah_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('nouveau'),
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewStepMeta = const VerificationMeta(
    'reviewStep',
  );
  @override
  late final GeneratedColumn<int> reviewStep = GeneratedColumn<int>(
    'review_step',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    riwaya,
    surah,
    ayahStart,
    ayahEnd,
    state,
    dueAt,
    updatedAt,
    reviewStep,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'passages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Passage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('riwaya')) {
      context.handle(
        _riwayaMeta,
        riwaya.isAcceptableOrUnknown(data['riwaya']!, _riwayaMeta),
      );
    } else if (isInserting) {
      context.missing(_riwayaMeta);
    }
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    } else if (isInserting) {
      context.missing(_surahMeta);
    }
    if (data.containsKey('ayah_start')) {
      context.handle(
        _ayahStartMeta,
        ayahStart.isAcceptableOrUnknown(data['ayah_start']!, _ayahStartMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahStartMeta);
    }
    if (data.containsKey('ayah_end')) {
      context.handle(
        _ayahEndMeta,
        ayahEnd.isAcceptableOrUnknown(data['ayah_end']!, _ayahEndMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahEndMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('review_step')) {
      context.handle(
        _reviewStepMeta,
        reviewStep.isAcceptableOrUnknown(data['review_step']!, _reviewStepMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {riwaya, surah, ayahStart, ayahEnd},
  ];
  @override
  Passage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Passage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      riwaya: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}riwaya'],
      )!,
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      )!,
      ayahStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_start'],
      )!,
      ayahEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_end'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      reviewStep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}review_step'],
      )!,
    );
  }

  @override
  $PassagesTable createAlias(String alias) {
    return $PassagesTable(attachedDatabase, alias);
  }
}

class Passage extends DataClass implements Insertable<Passage> {
  final int id;
  final String riwaya;
  final int surah;
  final int ayahStart;
  final int ayahEnd;
  final String state;
  final DateTime? dueAt;
  final DateTime? updatedAt;
  final int reviewStep;
  const Passage({
    required this.id,
    required this.riwaya,
    required this.surah,
    required this.ayahStart,
    required this.ayahEnd,
    required this.state,
    this.dueAt,
    this.updatedAt,
    required this.reviewStep,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['riwaya'] = Variable<String>(riwaya);
    map['surah'] = Variable<int>(surah);
    map['ayah_start'] = Variable<int>(ayahStart);
    map['ayah_end'] = Variable<int>(ayahEnd);
    map['state'] = Variable<String>(state);
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['review_step'] = Variable<int>(reviewStep);
    return map;
  }

  PassagesCompanion toCompanion(bool nullToAbsent) {
    return PassagesCompanion(
      id: Value(id),
      riwaya: Value(riwaya),
      surah: Value(surah),
      ayahStart: Value(ayahStart),
      ayahEnd: Value(ayahEnd),
      state: Value(state),
      dueAt: dueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(dueAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      reviewStep: Value(reviewStep),
    );
  }

  factory Passage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Passage(
      id: serializer.fromJson<int>(json['id']),
      riwaya: serializer.fromJson<String>(json['riwaya']),
      surah: serializer.fromJson<int>(json['surah']),
      ayahStart: serializer.fromJson<int>(json['ayahStart']),
      ayahEnd: serializer.fromJson<int>(json['ayahEnd']),
      state: serializer.fromJson<String>(json['state']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      reviewStep: serializer.fromJson<int>(json['reviewStep']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'riwaya': serializer.toJson<String>(riwaya),
      'surah': serializer.toJson<int>(surah),
      'ayahStart': serializer.toJson<int>(ayahStart),
      'ayahEnd': serializer.toJson<int>(ayahEnd),
      'state': serializer.toJson<String>(state),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'reviewStep': serializer.toJson<int>(reviewStep),
    };
  }

  Passage copyWith({
    int? id,
    String? riwaya,
    int? surah,
    int? ayahStart,
    int? ayahEnd,
    String? state,
    Value<DateTime?> dueAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    int? reviewStep,
  }) => Passage(
    id: id ?? this.id,
    riwaya: riwaya ?? this.riwaya,
    surah: surah ?? this.surah,
    ayahStart: ayahStart ?? this.ayahStart,
    ayahEnd: ayahEnd ?? this.ayahEnd,
    state: state ?? this.state,
    dueAt: dueAt.present ? dueAt.value : this.dueAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    reviewStep: reviewStep ?? this.reviewStep,
  );
  Passage copyWithCompanion(PassagesCompanion data) {
    return Passage(
      id: data.id.present ? data.id.value : this.id,
      riwaya: data.riwaya.present ? data.riwaya.value : this.riwaya,
      surah: data.surah.present ? data.surah.value : this.surah,
      ayahStart: data.ayahStart.present ? data.ayahStart.value : this.ayahStart,
      ayahEnd: data.ayahEnd.present ? data.ayahEnd.value : this.ayahEnd,
      state: data.state.present ? data.state.value : this.state,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      reviewStep: data.reviewStep.present
          ? data.reviewStep.value
          : this.reviewStep,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Passage(')
          ..write('id: $id, ')
          ..write('riwaya: $riwaya, ')
          ..write('surah: $surah, ')
          ..write('ayahStart: $ayahStart, ')
          ..write('ayahEnd: $ayahEnd, ')
          ..write('state: $state, ')
          ..write('dueAt: $dueAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('reviewStep: $reviewStep')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    riwaya,
    surah,
    ayahStart,
    ayahEnd,
    state,
    dueAt,
    updatedAt,
    reviewStep,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Passage &&
          other.id == this.id &&
          other.riwaya == this.riwaya &&
          other.surah == this.surah &&
          other.ayahStart == this.ayahStart &&
          other.ayahEnd == this.ayahEnd &&
          other.state == this.state &&
          other.dueAt == this.dueAt &&
          other.updatedAt == this.updatedAt &&
          other.reviewStep == this.reviewStep);
}

class PassagesCompanion extends UpdateCompanion<Passage> {
  final Value<int> id;
  final Value<String> riwaya;
  final Value<int> surah;
  final Value<int> ayahStart;
  final Value<int> ayahEnd;
  final Value<String> state;
  final Value<DateTime?> dueAt;
  final Value<DateTime?> updatedAt;
  final Value<int> reviewStep;
  const PassagesCompanion({
    this.id = const Value.absent(),
    this.riwaya = const Value.absent(),
    this.surah = const Value.absent(),
    this.ayahStart = const Value.absent(),
    this.ayahEnd = const Value.absent(),
    this.state = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.reviewStep = const Value.absent(),
  });
  PassagesCompanion.insert({
    this.id = const Value.absent(),
    required String riwaya,
    required int surah,
    required int ayahStart,
    required int ayahEnd,
    this.state = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.reviewStep = const Value.absent(),
  }) : riwaya = Value(riwaya),
       surah = Value(surah),
       ayahStart = Value(ayahStart),
       ayahEnd = Value(ayahEnd);
  static Insertable<Passage> custom({
    Expression<int>? id,
    Expression<String>? riwaya,
    Expression<int>? surah,
    Expression<int>? ayahStart,
    Expression<int>? ayahEnd,
    Expression<String>? state,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? reviewStep,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (riwaya != null) 'riwaya': riwaya,
      if (surah != null) 'surah': surah,
      if (ayahStart != null) 'ayah_start': ayahStart,
      if (ayahEnd != null) 'ayah_end': ayahEnd,
      if (state != null) 'state': state,
      if (dueAt != null) 'due_at': dueAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (reviewStep != null) 'review_step': reviewStep,
    });
  }

  PassagesCompanion copyWith({
    Value<int>? id,
    Value<String>? riwaya,
    Value<int>? surah,
    Value<int>? ayahStart,
    Value<int>? ayahEnd,
    Value<String>? state,
    Value<DateTime?>? dueAt,
    Value<DateTime?>? updatedAt,
    Value<int>? reviewStep,
  }) {
    return PassagesCompanion(
      id: id ?? this.id,
      riwaya: riwaya ?? this.riwaya,
      surah: surah ?? this.surah,
      ayahStart: ayahStart ?? this.ayahStart,
      ayahEnd: ayahEnd ?? this.ayahEnd,
      state: state ?? this.state,
      dueAt: dueAt ?? this.dueAt,
      updatedAt: updatedAt ?? this.updatedAt,
      reviewStep: reviewStep ?? this.reviewStep,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (riwaya.present) {
      map['riwaya'] = Variable<String>(riwaya.value);
    }
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayahStart.present) {
      map['ayah_start'] = Variable<int>(ayahStart.value);
    }
    if (ayahEnd.present) {
      map['ayah_end'] = Variable<int>(ayahEnd.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (reviewStep.present) {
      map['review_step'] = Variable<int>(reviewStep.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PassagesCompanion(')
          ..write('id: $id, ')
          ..write('riwaya: $riwaya, ')
          ..write('surah: $surah, ')
          ..write('ayahStart: $ayahStart, ')
          ..write('ayahEnd: $ayahEnd, ')
          ..write('state: $state, ')
          ..write('dueAt: $dueAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('reviewStep: $reviewStep')
          ..write(')'))
        .toString();
  }
}

class $EvaluationsTable extends Evaluations
    with TableInfo<$EvaluationsTable, Evaluation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvaluationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _passageIdMeta = const VerificationMeta(
    'passageId',
  );
  @override
  late final GeneratedColumn<int> passageId = GeneratedColumn<int>(
    'passage_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _riwayaMeta = const VerificationMeta('riwaya');
  @override
  late final GeneratedColumn<String> riwaya = GeneratedColumn<String>(
    'riwaya',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahStartMeta = const VerificationMeta(
    'ayahStart',
  );
  @override
  late final GeneratedColumn<int> ayahStart = GeneratedColumn<int>(
    'ayah_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahEndMeta = const VerificationMeta(
    'ayahEnd',
  );
  @override
  late final GeneratedColumn<int> ayahEnd = GeneratedColumn<int>(
    'ayah_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evaluatorTypeMeta = const VerificationMeta(
    'evaluatorType',
  );
  @override
  late final GeneratedColumn<String> evaluatorType = GeneratedColumn<String>(
    'evaluator_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyScoreMeta = const VerificationMeta(
    'accuracyScore',
  );
  @override
  late final GeneratedColumn<int> accuracyScore = GeneratedColumn<int>(
    'accuracy_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fluencyScoreMeta = const VerificationMeta(
    'fluencyScore',
  );
  @override
  late final GeneratedColumn<int> fluencyScore = GeneratedColumn<int>(
    'fluency_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aidLevelMeta = const VerificationMeta(
    'aidLevel',
  );
  @override
  late final GeneratedColumn<String> aidLevel = GeneratedColumn<String>(
    'aid_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sLevelMeta = const VerificationMeta('sLevel');
  @override
  late final GeneratedColumn<String> sLevel = GeneratedColumn<String>(
    's_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fEventsMeta = const VerificationMeta(
    'fEvents',
  );
  @override
  late final GeneratedColumn<String> fEvents = GeneratedColumn<String>(
    'f_events',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoCorrigeMeta = const VerificationMeta(
    'autoCorrige',
  );
  @override
  late final GeneratedColumn<bool> autoCorrige = GeneratedColumn<bool>(
    'auto_corrige',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_corrige" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    passageId,
    riwaya,
    surah,
    ayahStart,
    ayahEnd,
    evaluatorType,
    accuracyScore,
    fluencyScore,
    aidLevel,
    sLevel,
    fEvents,
    autoCorrige,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evaluations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Evaluation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('passage_id')) {
      context.handle(
        _passageIdMeta,
        passageId.isAcceptableOrUnknown(data['passage_id']!, _passageIdMeta),
      );
    }
    if (data.containsKey('riwaya')) {
      context.handle(
        _riwayaMeta,
        riwaya.isAcceptableOrUnknown(data['riwaya']!, _riwayaMeta),
      );
    } else if (isInserting) {
      context.missing(_riwayaMeta);
    }
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    } else if (isInserting) {
      context.missing(_surahMeta);
    }
    if (data.containsKey('ayah_start')) {
      context.handle(
        _ayahStartMeta,
        ayahStart.isAcceptableOrUnknown(data['ayah_start']!, _ayahStartMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahStartMeta);
    }
    if (data.containsKey('ayah_end')) {
      context.handle(
        _ayahEndMeta,
        ayahEnd.isAcceptableOrUnknown(data['ayah_end']!, _ayahEndMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahEndMeta);
    }
    if (data.containsKey('evaluator_type')) {
      context.handle(
        _evaluatorTypeMeta,
        evaluatorType.isAcceptableOrUnknown(
          data['evaluator_type']!,
          _evaluatorTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evaluatorTypeMeta);
    }
    if (data.containsKey('accuracy_score')) {
      context.handle(
        _accuracyScoreMeta,
        accuracyScore.isAcceptableOrUnknown(
          data['accuracy_score']!,
          _accuracyScoreMeta,
        ),
      );
    }
    if (data.containsKey('fluency_score')) {
      context.handle(
        _fluencyScoreMeta,
        fluencyScore.isAcceptableOrUnknown(
          data['fluency_score']!,
          _fluencyScoreMeta,
        ),
      );
    }
    if (data.containsKey('aid_level')) {
      context.handle(
        _aidLevelMeta,
        aidLevel.isAcceptableOrUnknown(data['aid_level']!, _aidLevelMeta),
      );
    }
    if (data.containsKey('s_level')) {
      context.handle(
        _sLevelMeta,
        sLevel.isAcceptableOrUnknown(data['s_level']!, _sLevelMeta),
      );
    }
    if (data.containsKey('f_events')) {
      context.handle(
        _fEventsMeta,
        fEvents.isAcceptableOrUnknown(data['f_events']!, _fEventsMeta),
      );
    }
    if (data.containsKey('auto_corrige')) {
      context.handle(
        _autoCorrigeMeta,
        autoCorrige.isAcceptableOrUnknown(
          data['auto_corrige']!,
          _autoCorrigeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Evaluation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Evaluation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      passageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}passage_id'],
      ),
      riwaya: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}riwaya'],
      )!,
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      )!,
      ayahStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_start'],
      )!,
      ayahEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_end'],
      )!,
      evaluatorType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evaluator_type'],
      )!,
      accuracyScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accuracy_score'],
      ),
      fluencyScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fluency_score'],
      ),
      aidLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aid_level'],
      ),
      sLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}s_level'],
      ),
      fEvents: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}f_events'],
      ),
      autoCorrige: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_corrige'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EvaluationsTable createAlias(String alias) {
    return $EvaluationsTable(attachedDatabase, alias);
  }
}

class Evaluation extends DataClass implements Insertable<Evaluation> {
  final int id;
  final int? passageId;
  final String riwaya;
  final int surah;
  final int ayahStart;
  final int ayahEnd;
  final String evaluatorType;
  final int? accuracyScore;
  final int? fluencyScore;
  final String? aidLevel;
  final String? sLevel;
  final String? fEvents;
  final bool autoCorrige;
  final String? notes;
  final DateTime createdAt;
  const Evaluation({
    required this.id,
    this.passageId,
    required this.riwaya,
    required this.surah,
    required this.ayahStart,
    required this.ayahEnd,
    required this.evaluatorType,
    this.accuracyScore,
    this.fluencyScore,
    this.aidLevel,
    this.sLevel,
    this.fEvents,
    required this.autoCorrige,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || passageId != null) {
      map['passage_id'] = Variable<int>(passageId);
    }
    map['riwaya'] = Variable<String>(riwaya);
    map['surah'] = Variable<int>(surah);
    map['ayah_start'] = Variable<int>(ayahStart);
    map['ayah_end'] = Variable<int>(ayahEnd);
    map['evaluator_type'] = Variable<String>(evaluatorType);
    if (!nullToAbsent || accuracyScore != null) {
      map['accuracy_score'] = Variable<int>(accuracyScore);
    }
    if (!nullToAbsent || fluencyScore != null) {
      map['fluency_score'] = Variable<int>(fluencyScore);
    }
    if (!nullToAbsent || aidLevel != null) {
      map['aid_level'] = Variable<String>(aidLevel);
    }
    if (!nullToAbsent || sLevel != null) {
      map['s_level'] = Variable<String>(sLevel);
    }
    if (!nullToAbsent || fEvents != null) {
      map['f_events'] = Variable<String>(fEvents);
    }
    map['auto_corrige'] = Variable<bool>(autoCorrige);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EvaluationsCompanion toCompanion(bool nullToAbsent) {
    return EvaluationsCompanion(
      id: Value(id),
      passageId: passageId == null && nullToAbsent
          ? const Value.absent()
          : Value(passageId),
      riwaya: Value(riwaya),
      surah: Value(surah),
      ayahStart: Value(ayahStart),
      ayahEnd: Value(ayahEnd),
      evaluatorType: Value(evaluatorType),
      accuracyScore: accuracyScore == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyScore),
      fluencyScore: fluencyScore == null && nullToAbsent
          ? const Value.absent()
          : Value(fluencyScore),
      aidLevel: aidLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(aidLevel),
      sLevel: sLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(sLevel),
      fEvents: fEvents == null && nullToAbsent
          ? const Value.absent()
          : Value(fEvents),
      autoCorrige: Value(autoCorrige),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Evaluation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Evaluation(
      id: serializer.fromJson<int>(json['id']),
      passageId: serializer.fromJson<int?>(json['passageId']),
      riwaya: serializer.fromJson<String>(json['riwaya']),
      surah: serializer.fromJson<int>(json['surah']),
      ayahStart: serializer.fromJson<int>(json['ayahStart']),
      ayahEnd: serializer.fromJson<int>(json['ayahEnd']),
      evaluatorType: serializer.fromJson<String>(json['evaluatorType']),
      accuracyScore: serializer.fromJson<int?>(json['accuracyScore']),
      fluencyScore: serializer.fromJson<int?>(json['fluencyScore']),
      aidLevel: serializer.fromJson<String?>(json['aidLevel']),
      sLevel: serializer.fromJson<String?>(json['sLevel']),
      fEvents: serializer.fromJson<String?>(json['fEvents']),
      autoCorrige: serializer.fromJson<bool>(json['autoCorrige']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'passageId': serializer.toJson<int?>(passageId),
      'riwaya': serializer.toJson<String>(riwaya),
      'surah': serializer.toJson<int>(surah),
      'ayahStart': serializer.toJson<int>(ayahStart),
      'ayahEnd': serializer.toJson<int>(ayahEnd),
      'evaluatorType': serializer.toJson<String>(evaluatorType),
      'accuracyScore': serializer.toJson<int?>(accuracyScore),
      'fluencyScore': serializer.toJson<int?>(fluencyScore),
      'aidLevel': serializer.toJson<String?>(aidLevel),
      'sLevel': serializer.toJson<String?>(sLevel),
      'fEvents': serializer.toJson<String?>(fEvents),
      'autoCorrige': serializer.toJson<bool>(autoCorrige),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Evaluation copyWith({
    int? id,
    Value<int?> passageId = const Value.absent(),
    String? riwaya,
    int? surah,
    int? ayahStart,
    int? ayahEnd,
    String? evaluatorType,
    Value<int?> accuracyScore = const Value.absent(),
    Value<int?> fluencyScore = const Value.absent(),
    Value<String?> aidLevel = const Value.absent(),
    Value<String?> sLevel = const Value.absent(),
    Value<String?> fEvents = const Value.absent(),
    bool? autoCorrige,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Evaluation(
    id: id ?? this.id,
    passageId: passageId.present ? passageId.value : this.passageId,
    riwaya: riwaya ?? this.riwaya,
    surah: surah ?? this.surah,
    ayahStart: ayahStart ?? this.ayahStart,
    ayahEnd: ayahEnd ?? this.ayahEnd,
    evaluatorType: evaluatorType ?? this.evaluatorType,
    accuracyScore: accuracyScore.present
        ? accuracyScore.value
        : this.accuracyScore,
    fluencyScore: fluencyScore.present ? fluencyScore.value : this.fluencyScore,
    aidLevel: aidLevel.present ? aidLevel.value : this.aidLevel,
    sLevel: sLevel.present ? sLevel.value : this.sLevel,
    fEvents: fEvents.present ? fEvents.value : this.fEvents,
    autoCorrige: autoCorrige ?? this.autoCorrige,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Evaluation copyWithCompanion(EvaluationsCompanion data) {
    return Evaluation(
      id: data.id.present ? data.id.value : this.id,
      passageId: data.passageId.present ? data.passageId.value : this.passageId,
      riwaya: data.riwaya.present ? data.riwaya.value : this.riwaya,
      surah: data.surah.present ? data.surah.value : this.surah,
      ayahStart: data.ayahStart.present ? data.ayahStart.value : this.ayahStart,
      ayahEnd: data.ayahEnd.present ? data.ayahEnd.value : this.ayahEnd,
      evaluatorType: data.evaluatorType.present
          ? data.evaluatorType.value
          : this.evaluatorType,
      accuracyScore: data.accuracyScore.present
          ? data.accuracyScore.value
          : this.accuracyScore,
      fluencyScore: data.fluencyScore.present
          ? data.fluencyScore.value
          : this.fluencyScore,
      aidLevel: data.aidLevel.present ? data.aidLevel.value : this.aidLevel,
      sLevel: data.sLevel.present ? data.sLevel.value : this.sLevel,
      fEvents: data.fEvents.present ? data.fEvents.value : this.fEvents,
      autoCorrige: data.autoCorrige.present
          ? data.autoCorrige.value
          : this.autoCorrige,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Evaluation(')
          ..write('id: $id, ')
          ..write('passageId: $passageId, ')
          ..write('riwaya: $riwaya, ')
          ..write('surah: $surah, ')
          ..write('ayahStart: $ayahStart, ')
          ..write('ayahEnd: $ayahEnd, ')
          ..write('evaluatorType: $evaluatorType, ')
          ..write('accuracyScore: $accuracyScore, ')
          ..write('fluencyScore: $fluencyScore, ')
          ..write('aidLevel: $aidLevel, ')
          ..write('sLevel: $sLevel, ')
          ..write('fEvents: $fEvents, ')
          ..write('autoCorrige: $autoCorrige, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    passageId,
    riwaya,
    surah,
    ayahStart,
    ayahEnd,
    evaluatorType,
    accuracyScore,
    fluencyScore,
    aidLevel,
    sLevel,
    fEvents,
    autoCorrige,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Evaluation &&
          other.id == this.id &&
          other.passageId == this.passageId &&
          other.riwaya == this.riwaya &&
          other.surah == this.surah &&
          other.ayahStart == this.ayahStart &&
          other.ayahEnd == this.ayahEnd &&
          other.evaluatorType == this.evaluatorType &&
          other.accuracyScore == this.accuracyScore &&
          other.fluencyScore == this.fluencyScore &&
          other.aidLevel == this.aidLevel &&
          other.sLevel == this.sLevel &&
          other.fEvents == this.fEvents &&
          other.autoCorrige == this.autoCorrige &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class EvaluationsCompanion extends UpdateCompanion<Evaluation> {
  final Value<int> id;
  final Value<int?> passageId;
  final Value<String> riwaya;
  final Value<int> surah;
  final Value<int> ayahStart;
  final Value<int> ayahEnd;
  final Value<String> evaluatorType;
  final Value<int?> accuracyScore;
  final Value<int?> fluencyScore;
  final Value<String?> aidLevel;
  final Value<String?> sLevel;
  final Value<String?> fEvents;
  final Value<bool> autoCorrige;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const EvaluationsCompanion({
    this.id = const Value.absent(),
    this.passageId = const Value.absent(),
    this.riwaya = const Value.absent(),
    this.surah = const Value.absent(),
    this.ayahStart = const Value.absent(),
    this.ayahEnd = const Value.absent(),
    this.evaluatorType = const Value.absent(),
    this.accuracyScore = const Value.absent(),
    this.fluencyScore = const Value.absent(),
    this.aidLevel = const Value.absent(),
    this.sLevel = const Value.absent(),
    this.fEvents = const Value.absent(),
    this.autoCorrige = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EvaluationsCompanion.insert({
    this.id = const Value.absent(),
    this.passageId = const Value.absent(),
    required String riwaya,
    required int surah,
    required int ayahStart,
    required int ayahEnd,
    required String evaluatorType,
    this.accuracyScore = const Value.absent(),
    this.fluencyScore = const Value.absent(),
    this.aidLevel = const Value.absent(),
    this.sLevel = const Value.absent(),
    this.fEvents = const Value.absent(),
    this.autoCorrige = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : riwaya = Value(riwaya),
       surah = Value(surah),
       ayahStart = Value(ayahStart),
       ayahEnd = Value(ayahEnd),
       evaluatorType = Value(evaluatorType);
  static Insertable<Evaluation> custom({
    Expression<int>? id,
    Expression<int>? passageId,
    Expression<String>? riwaya,
    Expression<int>? surah,
    Expression<int>? ayahStart,
    Expression<int>? ayahEnd,
    Expression<String>? evaluatorType,
    Expression<int>? accuracyScore,
    Expression<int>? fluencyScore,
    Expression<String>? aidLevel,
    Expression<String>? sLevel,
    Expression<String>? fEvents,
    Expression<bool>? autoCorrige,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (passageId != null) 'passage_id': passageId,
      if (riwaya != null) 'riwaya': riwaya,
      if (surah != null) 'surah': surah,
      if (ayahStart != null) 'ayah_start': ayahStart,
      if (ayahEnd != null) 'ayah_end': ayahEnd,
      if (evaluatorType != null) 'evaluator_type': evaluatorType,
      if (accuracyScore != null) 'accuracy_score': accuracyScore,
      if (fluencyScore != null) 'fluency_score': fluencyScore,
      if (aidLevel != null) 'aid_level': aidLevel,
      if (sLevel != null) 's_level': sLevel,
      if (fEvents != null) 'f_events': fEvents,
      if (autoCorrige != null) 'auto_corrige': autoCorrige,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EvaluationsCompanion copyWith({
    Value<int>? id,
    Value<int?>? passageId,
    Value<String>? riwaya,
    Value<int>? surah,
    Value<int>? ayahStart,
    Value<int>? ayahEnd,
    Value<String>? evaluatorType,
    Value<int?>? accuracyScore,
    Value<int?>? fluencyScore,
    Value<String?>? aidLevel,
    Value<String?>? sLevel,
    Value<String?>? fEvents,
    Value<bool>? autoCorrige,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return EvaluationsCompanion(
      id: id ?? this.id,
      passageId: passageId ?? this.passageId,
      riwaya: riwaya ?? this.riwaya,
      surah: surah ?? this.surah,
      ayahStart: ayahStart ?? this.ayahStart,
      ayahEnd: ayahEnd ?? this.ayahEnd,
      evaluatorType: evaluatorType ?? this.evaluatorType,
      accuracyScore: accuracyScore ?? this.accuracyScore,
      fluencyScore: fluencyScore ?? this.fluencyScore,
      aidLevel: aidLevel ?? this.aidLevel,
      sLevel: sLevel ?? this.sLevel,
      fEvents: fEvents ?? this.fEvents,
      autoCorrige: autoCorrige ?? this.autoCorrige,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (passageId.present) {
      map['passage_id'] = Variable<int>(passageId.value);
    }
    if (riwaya.present) {
      map['riwaya'] = Variable<String>(riwaya.value);
    }
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayahStart.present) {
      map['ayah_start'] = Variable<int>(ayahStart.value);
    }
    if (ayahEnd.present) {
      map['ayah_end'] = Variable<int>(ayahEnd.value);
    }
    if (evaluatorType.present) {
      map['evaluator_type'] = Variable<String>(evaluatorType.value);
    }
    if (accuracyScore.present) {
      map['accuracy_score'] = Variable<int>(accuracyScore.value);
    }
    if (fluencyScore.present) {
      map['fluency_score'] = Variable<int>(fluencyScore.value);
    }
    if (aidLevel.present) {
      map['aid_level'] = Variable<String>(aidLevel.value);
    }
    if (sLevel.present) {
      map['s_level'] = Variable<String>(sLevel.value);
    }
    if (fEvents.present) {
      map['f_events'] = Variable<String>(fEvents.value);
    }
    if (autoCorrige.present) {
      map['auto_corrige'] = Variable<bool>(autoCorrige.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvaluationsCompanion(')
          ..write('id: $id, ')
          ..write('passageId: $passageId, ')
          ..write('riwaya: $riwaya, ')
          ..write('surah: $surah, ')
          ..write('ayahStart: $ayahStart, ')
          ..write('ayahEnd: $ayahEnd, ')
          ..write('evaluatorType: $evaluatorType, ')
          ..write('accuracyScore: $accuracyScore, ')
          ..write('fluencyScore: $fluencyScore, ')
          ..write('aidLevel: $aidLevel, ')
          ..write('sLevel: $sLevel, ')
          ..write('fEvents: $fEvents, ')
          ..write('autoCorrige: $autoCorrige, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ReferenceRecordingsTable extends ReferenceRecordings
    with TableInfo<$ReferenceRecordingsTable, ReferenceRecording> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReferenceRecordingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _riwayaMeta = const VerificationMeta('riwaya');
  @override
  late final GeneratedColumn<String> riwaya = GeneratedColumn<String>(
    'riwaya',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('hafs'),
  );
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahStartMeta = const VerificationMeta(
    'ayahStart',
  );
  @override
  late final GeneratedColumn<int> ayahStart = GeneratedColumn<int>(
    'ayah_start',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahEndMeta = const VerificationMeta(
    'ayahEnd',
  );
  @override
  late final GeneratedColumn<int> ayahEnd = GeneratedColumn<int>(
    'ayah_end',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentRefMeta = const VerificationMeta(
    'consentRef',
  );
  @override
  late final GeneratedColumn<String> consentRef = GeneratedColumn<String>(
    'consent_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    riwaya,
    surah,
    ayahStart,
    ayahEnd,
    filePath,
    sha256,
    consentRef,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reference_recordings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReferenceRecording> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('riwaya')) {
      context.handle(
        _riwayaMeta,
        riwaya.isAcceptableOrUnknown(data['riwaya']!, _riwayaMeta),
      );
    }
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    } else if (isInserting) {
      context.missing(_surahMeta);
    }
    if (data.containsKey('ayah_start')) {
      context.handle(
        _ayahStartMeta,
        ayahStart.isAcceptableOrUnknown(data['ayah_start']!, _ayahStartMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahStartMeta);
    }
    if (data.containsKey('ayah_end')) {
      context.handle(
        _ayahEndMeta,
        ayahEnd.isAcceptableOrUnknown(data['ayah_end']!, _ayahEndMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahEndMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    } else if (isInserting) {
      context.missing(_filePathMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    }
    if (data.containsKey('consent_ref')) {
      context.handle(
        _consentRefMeta,
        consentRef.isAcceptableOrUnknown(data['consent_ref']!, _consentRefMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReferenceRecording map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReferenceRecording(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      riwaya: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}riwaya'],
      )!,
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      )!,
      ayahStart: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_start'],
      )!,
      ayahEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_end'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      ),
      consentRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_ref'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ReferenceRecordingsTable createAlias(String alias) {
    return $ReferenceRecordingsTable(attachedDatabase, alias);
  }
}

class ReferenceRecording extends DataClass
    implements Insertable<ReferenceRecording> {
  final int id;
  final String riwaya;
  final int surah;
  final int ayahStart;
  final int ayahEnd;
  final String filePath;
  final String? sha256;
  final String? consentRef;
  final String status;
  final DateTime createdAt;
  const ReferenceRecording({
    required this.id,
    required this.riwaya,
    required this.surah,
    required this.ayahStart,
    required this.ayahEnd,
    required this.filePath,
    this.sha256,
    this.consentRef,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['riwaya'] = Variable<String>(riwaya);
    map['surah'] = Variable<int>(surah);
    map['ayah_start'] = Variable<int>(ayahStart);
    map['ayah_end'] = Variable<int>(ayahEnd);
    map['file_path'] = Variable<String>(filePath);
    if (!nullToAbsent || sha256 != null) {
      map['sha256'] = Variable<String>(sha256);
    }
    if (!nullToAbsent || consentRef != null) {
      map['consent_ref'] = Variable<String>(consentRef);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReferenceRecordingsCompanion toCompanion(bool nullToAbsent) {
    return ReferenceRecordingsCompanion(
      id: Value(id),
      riwaya: Value(riwaya),
      surah: Value(surah),
      ayahStart: Value(ayahStart),
      ayahEnd: Value(ayahEnd),
      filePath: Value(filePath),
      sha256: sha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(sha256),
      consentRef: consentRef == null && nullToAbsent
          ? const Value.absent()
          : Value(consentRef),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory ReferenceRecording.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReferenceRecording(
      id: serializer.fromJson<int>(json['id']),
      riwaya: serializer.fromJson<String>(json['riwaya']),
      surah: serializer.fromJson<int>(json['surah']),
      ayahStart: serializer.fromJson<int>(json['ayahStart']),
      ayahEnd: serializer.fromJson<int>(json['ayahEnd']),
      filePath: serializer.fromJson<String>(json['filePath']),
      sha256: serializer.fromJson<String?>(json['sha256']),
      consentRef: serializer.fromJson<String?>(json['consentRef']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'riwaya': serializer.toJson<String>(riwaya),
      'surah': serializer.toJson<int>(surah),
      'ayahStart': serializer.toJson<int>(ayahStart),
      'ayahEnd': serializer.toJson<int>(ayahEnd),
      'filePath': serializer.toJson<String>(filePath),
      'sha256': serializer.toJson<String?>(sha256),
      'consentRef': serializer.toJson<String?>(consentRef),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ReferenceRecording copyWith({
    int? id,
    String? riwaya,
    int? surah,
    int? ayahStart,
    int? ayahEnd,
    String? filePath,
    Value<String?> sha256 = const Value.absent(),
    Value<String?> consentRef = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => ReferenceRecording(
    id: id ?? this.id,
    riwaya: riwaya ?? this.riwaya,
    surah: surah ?? this.surah,
    ayahStart: ayahStart ?? this.ayahStart,
    ayahEnd: ayahEnd ?? this.ayahEnd,
    filePath: filePath ?? this.filePath,
    sha256: sha256.present ? sha256.value : this.sha256,
    consentRef: consentRef.present ? consentRef.value : this.consentRef,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  ReferenceRecording copyWithCompanion(ReferenceRecordingsCompanion data) {
    return ReferenceRecording(
      id: data.id.present ? data.id.value : this.id,
      riwaya: data.riwaya.present ? data.riwaya.value : this.riwaya,
      surah: data.surah.present ? data.surah.value : this.surah,
      ayahStart: data.ayahStart.present ? data.ayahStart.value : this.ayahStart,
      ayahEnd: data.ayahEnd.present ? data.ayahEnd.value : this.ayahEnd,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      consentRef: data.consentRef.present
          ? data.consentRef.value
          : this.consentRef,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReferenceRecording(')
          ..write('id: $id, ')
          ..write('riwaya: $riwaya, ')
          ..write('surah: $surah, ')
          ..write('ayahStart: $ayahStart, ')
          ..write('ayahEnd: $ayahEnd, ')
          ..write('filePath: $filePath, ')
          ..write('sha256: $sha256, ')
          ..write('consentRef: $consentRef, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    riwaya,
    surah,
    ayahStart,
    ayahEnd,
    filePath,
    sha256,
    consentRef,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReferenceRecording &&
          other.id == this.id &&
          other.riwaya == this.riwaya &&
          other.surah == this.surah &&
          other.ayahStart == this.ayahStart &&
          other.ayahEnd == this.ayahEnd &&
          other.filePath == this.filePath &&
          other.sha256 == this.sha256 &&
          other.consentRef == this.consentRef &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ReferenceRecordingsCompanion extends UpdateCompanion<ReferenceRecording> {
  final Value<int> id;
  final Value<String> riwaya;
  final Value<int> surah;
  final Value<int> ayahStart;
  final Value<int> ayahEnd;
  final Value<String> filePath;
  final Value<String?> sha256;
  final Value<String?> consentRef;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const ReferenceRecordingsCompanion({
    this.id = const Value.absent(),
    this.riwaya = const Value.absent(),
    this.surah = const Value.absent(),
    this.ayahStart = const Value.absent(),
    this.ayahEnd = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.consentRef = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReferenceRecordingsCompanion.insert({
    this.id = const Value.absent(),
    this.riwaya = const Value.absent(),
    required int surah,
    required int ayahStart,
    required int ayahEnd,
    required String filePath,
    this.sha256 = const Value.absent(),
    this.consentRef = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : surah = Value(surah),
       ayahStart = Value(ayahStart),
       ayahEnd = Value(ayahEnd),
       filePath = Value(filePath);
  static Insertable<ReferenceRecording> custom({
    Expression<int>? id,
    Expression<String>? riwaya,
    Expression<int>? surah,
    Expression<int>? ayahStart,
    Expression<int>? ayahEnd,
    Expression<String>? filePath,
    Expression<String>? sha256,
    Expression<String>? consentRef,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (riwaya != null) 'riwaya': riwaya,
      if (surah != null) 'surah': surah,
      if (ayahStart != null) 'ayah_start': ayahStart,
      if (ayahEnd != null) 'ayah_end': ayahEnd,
      if (filePath != null) 'file_path': filePath,
      if (sha256 != null) 'sha256': sha256,
      if (consentRef != null) 'consent_ref': consentRef,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReferenceRecordingsCompanion copyWith({
    Value<int>? id,
    Value<String>? riwaya,
    Value<int>? surah,
    Value<int>? ayahStart,
    Value<int>? ayahEnd,
    Value<String>? filePath,
    Value<String?>? sha256,
    Value<String?>? consentRef,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return ReferenceRecordingsCompanion(
      id: id ?? this.id,
      riwaya: riwaya ?? this.riwaya,
      surah: surah ?? this.surah,
      ayahStart: ayahStart ?? this.ayahStart,
      ayahEnd: ayahEnd ?? this.ayahEnd,
      filePath: filePath ?? this.filePath,
      sha256: sha256 ?? this.sha256,
      consentRef: consentRef ?? this.consentRef,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (riwaya.present) {
      map['riwaya'] = Variable<String>(riwaya.value);
    }
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayahStart.present) {
      map['ayah_start'] = Variable<int>(ayahStart.value);
    }
    if (ayahEnd.present) {
      map['ayah_end'] = Variable<int>(ayahEnd.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (consentRef.present) {
      map['consent_ref'] = Variable<String>(consentRef.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReferenceRecordingsCompanion(')
          ..write('id: $id, ')
          ..write('riwaya: $riwaya, ')
          ..write('surah: $surah, ')
          ..write('ayahStart: $ayahStart, ')
          ..write('ayahEnd: $ayahEnd, ')
          ..write('filePath: $filePath, ')
          ..write('sha256: $sha256, ')
          ..write('consentRef: $consentRef, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PassagesTable passages = $PassagesTable(this);
  late final $EvaluationsTable evaluations = $EvaluationsTable(this);
  late final $ReferenceRecordingsTable referenceRecordings =
      $ReferenceRecordingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    passages,
    evaluations,
    referenceRecordings,
  ];
}

typedef $$PassagesTableCreateCompanionBuilder =
    PassagesCompanion Function({
      Value<int> id,
      required String riwaya,
      required int surah,
      required int ayahStart,
      required int ayahEnd,
      Value<String> state,
      Value<DateTime?> dueAt,
      Value<DateTime?> updatedAt,
      Value<int> reviewStep,
    });
typedef $$PassagesTableUpdateCompanionBuilder =
    PassagesCompanion Function({
      Value<int> id,
      Value<String> riwaya,
      Value<int> surah,
      Value<int> ayahStart,
      Value<int> ayahEnd,
      Value<String> state,
      Value<DateTime?> dueAt,
      Value<DateTime?> updatedAt,
      Value<int> reviewStep,
    });

class $$PassagesTableFilterComposer
    extends Composer<_$AppDatabase, $PassagesTable> {
  $$PassagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riwaya => $composableBuilder(
    column: $table.riwaya,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahStart => $composableBuilder(
    column: $table.ayahStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahEnd => $composableBuilder(
    column: $table.ayahEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewStep => $composableBuilder(
    column: $table.reviewStep,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PassagesTableOrderingComposer
    extends Composer<_$AppDatabase, $PassagesTable> {
  $$PassagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riwaya => $composableBuilder(
    column: $table.riwaya,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahStart => $composableBuilder(
    column: $table.ayahStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahEnd => $composableBuilder(
    column: $table.ayahEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewStep => $composableBuilder(
    column: $table.reviewStep,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PassagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PassagesTable> {
  $$PassagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get riwaya =>
      $composableBuilder(column: $table.riwaya, builder: (column) => column);

  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayahStart =>
      $composableBuilder(column: $table.ayahStart, builder: (column) => column);

  GeneratedColumn<int> get ayahEnd =>
      $composableBuilder(column: $table.ayahEnd, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get reviewStep => $composableBuilder(
    column: $table.reviewStep,
    builder: (column) => column,
  );
}

class $$PassagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PassagesTable,
          Passage,
          $$PassagesTableFilterComposer,
          $$PassagesTableOrderingComposer,
          $$PassagesTableAnnotationComposer,
          $$PassagesTableCreateCompanionBuilder,
          $$PassagesTableUpdateCompanionBuilder,
          (Passage, BaseReferences<_$AppDatabase, $PassagesTable, Passage>),
          Passage,
          PrefetchHooks Function()
        > {
  $$PassagesTableTableManager(_$AppDatabase db, $PassagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PassagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PassagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PassagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> riwaya = const Value.absent(),
                Value<int> surah = const Value.absent(),
                Value<int> ayahStart = const Value.absent(),
                Value<int> ayahEnd = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> reviewStep = const Value.absent(),
              }) => PassagesCompanion(
                id: id,
                riwaya: riwaya,
                surah: surah,
                ayahStart: ayahStart,
                ayahEnd: ayahEnd,
                state: state,
                dueAt: dueAt,
                updatedAt: updatedAt,
                reviewStep: reviewStep,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String riwaya,
                required int surah,
                required int ayahStart,
                required int ayahEnd,
                Value<String> state = const Value.absent(),
                Value<DateTime?> dueAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> reviewStep = const Value.absent(),
              }) => PassagesCompanion.insert(
                id: id,
                riwaya: riwaya,
                surah: surah,
                ayahStart: ayahStart,
                ayahEnd: ayahEnd,
                state: state,
                dueAt: dueAt,
                updatedAt: updatedAt,
                reviewStep: reviewStep,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PassagesTable, Passage>(table),
                  BaseReferences<_$AppDatabase, $PassagesTable, Passage>(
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

typedef $$PassagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PassagesTable,
      Passage,
      $$PassagesTableFilterComposer,
      $$PassagesTableOrderingComposer,
      $$PassagesTableAnnotationComposer,
      $$PassagesTableCreateCompanionBuilder,
      $$PassagesTableUpdateCompanionBuilder,
      (Passage, BaseReferences<_$AppDatabase, $PassagesTable, Passage>),
      Passage,
      PrefetchHooks Function()
    >;
typedef $$EvaluationsTableCreateCompanionBuilder =
    EvaluationsCompanion Function({
      Value<int> id,
      Value<int?> passageId,
      required String riwaya,
      required int surah,
      required int ayahStart,
      required int ayahEnd,
      required String evaluatorType,
      Value<int?> accuracyScore,
      Value<int?> fluencyScore,
      Value<String?> aidLevel,
      Value<String?> sLevel,
      Value<String?> fEvents,
      Value<bool> autoCorrige,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$EvaluationsTableUpdateCompanionBuilder =
    EvaluationsCompanion Function({
      Value<int> id,
      Value<int?> passageId,
      Value<String> riwaya,
      Value<int> surah,
      Value<int> ayahStart,
      Value<int> ayahEnd,
      Value<String> evaluatorType,
      Value<int?> accuracyScore,
      Value<int?> fluencyScore,
      Value<String?> aidLevel,
      Value<String?> sLevel,
      Value<String?> fEvents,
      Value<bool> autoCorrige,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

class $$EvaluationsTableFilterComposer
    extends Composer<_$AppDatabase, $EvaluationsTable> {
  $$EvaluationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riwaya => $composableBuilder(
    column: $table.riwaya,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahStart => $composableBuilder(
    column: $table.ayahStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahEnd => $composableBuilder(
    column: $table.ayahEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evaluatorType => $composableBuilder(
    column: $table.evaluatorType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accuracyScore => $composableBuilder(
    column: $table.accuracyScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fluencyScore => $composableBuilder(
    column: $table.fluencyScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aidLevel => $composableBuilder(
    column: $table.aidLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sLevel => $composableBuilder(
    column: $table.sLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fEvents => $composableBuilder(
    column: $table.fEvents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoCorrige => $composableBuilder(
    column: $table.autoCorrige,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EvaluationsTableOrderingComposer
    extends Composer<_$AppDatabase, $EvaluationsTable> {
  $$EvaluationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get passageId => $composableBuilder(
    column: $table.passageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riwaya => $composableBuilder(
    column: $table.riwaya,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahStart => $composableBuilder(
    column: $table.ayahStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahEnd => $composableBuilder(
    column: $table.ayahEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evaluatorType => $composableBuilder(
    column: $table.evaluatorType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accuracyScore => $composableBuilder(
    column: $table.accuracyScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fluencyScore => $composableBuilder(
    column: $table.fluencyScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aidLevel => $composableBuilder(
    column: $table.aidLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sLevel => $composableBuilder(
    column: $table.sLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fEvents => $composableBuilder(
    column: $table.fEvents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoCorrige => $composableBuilder(
    column: $table.autoCorrige,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EvaluationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvaluationsTable> {
  $$EvaluationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get passageId =>
      $composableBuilder(column: $table.passageId, builder: (column) => column);

  GeneratedColumn<String> get riwaya =>
      $composableBuilder(column: $table.riwaya, builder: (column) => column);

  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayahStart =>
      $composableBuilder(column: $table.ayahStart, builder: (column) => column);

  GeneratedColumn<int> get ayahEnd =>
      $composableBuilder(column: $table.ayahEnd, builder: (column) => column);

  GeneratedColumn<String> get evaluatorType => $composableBuilder(
    column: $table.evaluatorType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accuracyScore => $composableBuilder(
    column: $table.accuracyScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fluencyScore => $composableBuilder(
    column: $table.fluencyScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aidLevel =>
      $composableBuilder(column: $table.aidLevel, builder: (column) => column);

  GeneratedColumn<String> get sLevel =>
      $composableBuilder(column: $table.sLevel, builder: (column) => column);

  GeneratedColumn<String> get fEvents =>
      $composableBuilder(column: $table.fEvents, builder: (column) => column);

  GeneratedColumn<bool> get autoCorrige => $composableBuilder(
    column: $table.autoCorrige,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$EvaluationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EvaluationsTable,
          Evaluation,
          $$EvaluationsTableFilterComposer,
          $$EvaluationsTableOrderingComposer,
          $$EvaluationsTableAnnotationComposer,
          $$EvaluationsTableCreateCompanionBuilder,
          $$EvaluationsTableUpdateCompanionBuilder,
          (
            Evaluation,
            BaseReferences<_$AppDatabase, $EvaluationsTable, Evaluation>,
          ),
          Evaluation,
          PrefetchHooks Function()
        > {
  $$EvaluationsTableTableManager(_$AppDatabase db, $EvaluationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvaluationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvaluationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvaluationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> passageId = const Value.absent(),
                Value<String> riwaya = const Value.absent(),
                Value<int> surah = const Value.absent(),
                Value<int> ayahStart = const Value.absent(),
                Value<int> ayahEnd = const Value.absent(),
                Value<String> evaluatorType = const Value.absent(),
                Value<int?> accuracyScore = const Value.absent(),
                Value<int?> fluencyScore = const Value.absent(),
                Value<String?> aidLevel = const Value.absent(),
                Value<String?> sLevel = const Value.absent(),
                Value<String?> fEvents = const Value.absent(),
                Value<bool> autoCorrige = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EvaluationsCompanion(
                id: id,
                passageId: passageId,
                riwaya: riwaya,
                surah: surah,
                ayahStart: ayahStart,
                ayahEnd: ayahEnd,
                evaluatorType: evaluatorType,
                accuracyScore: accuracyScore,
                fluencyScore: fluencyScore,
                aidLevel: aidLevel,
                sLevel: sLevel,
                fEvents: fEvents,
                autoCorrige: autoCorrige,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> passageId = const Value.absent(),
                required String riwaya,
                required int surah,
                required int ayahStart,
                required int ayahEnd,
                required String evaluatorType,
                Value<int?> accuracyScore = const Value.absent(),
                Value<int?> fluencyScore = const Value.absent(),
                Value<String?> aidLevel = const Value.absent(),
                Value<String?> sLevel = const Value.absent(),
                Value<String?> fEvents = const Value.absent(),
                Value<bool> autoCorrige = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EvaluationsCompanion.insert(
                id: id,
                passageId: passageId,
                riwaya: riwaya,
                surah: surah,
                ayahStart: ayahStart,
                ayahEnd: ayahEnd,
                evaluatorType: evaluatorType,
                accuracyScore: accuracyScore,
                fluencyScore: fluencyScore,
                aidLevel: aidLevel,
                sLevel: sLevel,
                fEvents: fEvents,
                autoCorrige: autoCorrige,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EvaluationsTable, Evaluation>(table),
                  BaseReferences<_$AppDatabase, $EvaluationsTable, Evaluation>(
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

typedef $$EvaluationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EvaluationsTable,
      Evaluation,
      $$EvaluationsTableFilterComposer,
      $$EvaluationsTableOrderingComposer,
      $$EvaluationsTableAnnotationComposer,
      $$EvaluationsTableCreateCompanionBuilder,
      $$EvaluationsTableUpdateCompanionBuilder,
      (
        Evaluation,
        BaseReferences<_$AppDatabase, $EvaluationsTable, Evaluation>,
      ),
      Evaluation,
      PrefetchHooks Function()
    >;
typedef $$ReferenceRecordingsTableCreateCompanionBuilder =
    ReferenceRecordingsCompanion Function({
      Value<int> id,
      Value<String> riwaya,
      required int surah,
      required int ayahStart,
      required int ayahEnd,
      required String filePath,
      Value<String?> sha256,
      Value<String?> consentRef,
      Value<String> status,
      Value<DateTime> createdAt,
    });
typedef $$ReferenceRecordingsTableUpdateCompanionBuilder =
    ReferenceRecordingsCompanion Function({
      Value<int> id,
      Value<String> riwaya,
      Value<int> surah,
      Value<int> ayahStart,
      Value<int> ayahEnd,
      Value<String> filePath,
      Value<String?> sha256,
      Value<String?> consentRef,
      Value<String> status,
      Value<DateTime> createdAt,
    });

class $$ReferenceRecordingsTableFilterComposer
    extends Composer<_$AppDatabase, $ReferenceRecordingsTable> {
  $$ReferenceRecordingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riwaya => $composableBuilder(
    column: $table.riwaya,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahStart => $composableBuilder(
    column: $table.ayahStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahEnd => $composableBuilder(
    column: $table.ayahEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentRef => $composableBuilder(
    column: $table.consentRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReferenceRecordingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReferenceRecordingsTable> {
  $$ReferenceRecordingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riwaya => $composableBuilder(
    column: $table.riwaya,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahStart => $composableBuilder(
    column: $table.ayahStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahEnd => $composableBuilder(
    column: $table.ayahEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentRef => $composableBuilder(
    column: $table.consentRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReferenceRecordingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReferenceRecordingsTable> {
  $$ReferenceRecordingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get riwaya =>
      $composableBuilder(column: $table.riwaya, builder: (column) => column);

  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayahStart =>
      $composableBuilder(column: $table.ayahStart, builder: (column) => column);

  GeneratedColumn<int> get ayahEnd =>
      $composableBuilder(column: $table.ayahEnd, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<String> get consentRef => $composableBuilder(
    column: $table.consentRef,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ReferenceRecordingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReferenceRecordingsTable,
          ReferenceRecording,
          $$ReferenceRecordingsTableFilterComposer,
          $$ReferenceRecordingsTableOrderingComposer,
          $$ReferenceRecordingsTableAnnotationComposer,
          $$ReferenceRecordingsTableCreateCompanionBuilder,
          $$ReferenceRecordingsTableUpdateCompanionBuilder,
          (
            ReferenceRecording,
            BaseReferences<
              _$AppDatabase,
              $ReferenceRecordingsTable,
              ReferenceRecording
            >,
          ),
          ReferenceRecording,
          PrefetchHooks Function()
        > {
  $$ReferenceRecordingsTableTableManager(
    _$AppDatabase db,
    $ReferenceRecordingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReferenceRecordingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReferenceRecordingsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReferenceRecordingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> riwaya = const Value.absent(),
                Value<int> surah = const Value.absent(),
                Value<int> ayahStart = const Value.absent(),
                Value<int> ayahEnd = const Value.absent(),
                Value<String> filePath = const Value.absent(),
                Value<String?> sha256 = const Value.absent(),
                Value<String?> consentRef = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ReferenceRecordingsCompanion(
                id: id,
                riwaya: riwaya,
                surah: surah,
                ayahStart: ayahStart,
                ayahEnd: ayahEnd,
                filePath: filePath,
                sha256: sha256,
                consentRef: consentRef,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> riwaya = const Value.absent(),
                required int surah,
                required int ayahStart,
                required int ayahEnd,
                required String filePath,
                Value<String?> sha256 = const Value.absent(),
                Value<String?> consentRef = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ReferenceRecordingsCompanion.insert(
                id: id,
                riwaya: riwaya,
                surah: surah,
                ayahStart: ayahStart,
                ayahEnd: ayahEnd,
                filePath: filePath,
                sha256: sha256,
                consentRef: consentRef,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReferenceRecordingsTable, ReferenceRecording>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ReferenceRecordingsTable,
                    ReferenceRecording
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReferenceRecordingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReferenceRecordingsTable,
      ReferenceRecording,
      $$ReferenceRecordingsTableFilterComposer,
      $$ReferenceRecordingsTableOrderingComposer,
      $$ReferenceRecordingsTableAnnotationComposer,
      $$ReferenceRecordingsTableCreateCompanionBuilder,
      $$ReferenceRecordingsTableUpdateCompanionBuilder,
      (
        ReferenceRecording,
        BaseReferences<
          _$AppDatabase,
          $ReferenceRecordingsTable,
          ReferenceRecording
        >,
      ),
      ReferenceRecording,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PassagesTableTableManager get passages =>
      $$PassagesTableTableManager(_db, _db.passages);
  $$EvaluationsTableTableManager get evaluations =>
      $$EvaluationsTableTableManager(_db, _db.evaluations);
  $$ReferenceRecordingsTableTableManager get referenceRecordings =>
      $$ReferenceRecordingsTableTableManager(_db, _db.referenceRecordings);
}
