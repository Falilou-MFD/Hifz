import 'package:drift/drift.dart';

class Passages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get riwaya => text()(); // hafs | warsh
  IntColumn get surah => integer()();
  IntColumn get ayahStart => integer()();
  IntColumn get ayahEnd => integer()();
  TextColumn get state => text().withDefault(const Constant('nouveau'))();
  DateTimeColumn get dueAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get reviewStep => integer().withDefault(const Constant(0))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {riwaya, surah, ayahStart, ayahEnd},
      ];
}

class Evaluations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get passageId => integer().nullable()();
  TextColumn get riwaya => text()();
  IntColumn get surah => integer()();
  IntColumn get ayahStart => integer()();
  IntColumn get ayahEnd => integer()();
  TextColumn get evaluatorType => text()(); // self | responsable
  IntColumn get accuracyScore => integer().nullable()(); // 1-4
  IntColumn get fluencyScore => integer().nullable()(); // 1-4
  TextColumn get aidLevel => text().nullable()(); // A0-A5
  TextColumn get sLevel => text().nullable()(); // S0-S3
  TextColumn get fEvents => text().nullable()(); // json/text summary
  BoolColumn get autoCorrige => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class ReferenceRecordings extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get riwaya => text().withDefault(const Constant('hafs'))();
  IntColumn get surah => integer()();
  IntColumn get ayahStart => integer()();
  IntColumn get ayahEnd => integer()();
  TextColumn get filePath => text()();
  TextColumn get sha256 => text().nullable()();
  TextColumn get consentRef => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
