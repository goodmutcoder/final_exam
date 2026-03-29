// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NoteRecordsTable extends NoteRecords
    with TableInfo<$NoteRecordsTable, NoteRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NoteRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _extractedTextMeta = const VerificationMeta(
    'extractedText',
  );
  @override
  late final GeneratedColumn<String> extractedText = GeneratedColumn<String>(
    'extracted_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _quizMeta = const VerificationMeta('quiz');
  @override
  late final GeneratedColumn<String> quiz = GeneratedColumn<String>(
    'quiz',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _summaryStyleMeta = const VerificationMeta(
    'summaryStyle',
  );
  @override
  late final GeneratedColumn<String> summaryStyle = GeneratedColumn<String>(
    'summary_style',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bullet'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    extractedText,
    summary,
    imagePath,
    createdAt,
    tagsJson,
    quiz,
    summaryStyle,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<NoteRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('extracted_text')) {
      context.handle(
        _extractedTextMeta,
        extractedText.isAcceptableOrUnknown(
          data['extracted_text']!,
          _extractedTextMeta,
        ),
      );
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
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
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('quiz')) {
      context.handle(
        _quizMeta,
        quiz.isAcceptableOrUnknown(data['quiz']!, _quizMeta),
      );
    }
    if (data.containsKey('summary_style')) {
      context.handle(
        _summaryStyleMeta,
        summaryStyle.isAcceptableOrUnknown(
          data['summary_style']!,
          _summaryStyleMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      extractedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extracted_text'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      quiz: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiz'],
      )!,
      summaryStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_style'],
      )!,
    );
  }

  @override
  $NoteRecordsTable createAlias(String alias) {
    return $NoteRecordsTable(attachedDatabase, alias);
  }
}

class NoteRecord extends DataClass implements Insertable<NoteRecord> {
  final String id;
  final String title;
  final String extractedText;
  final String summary;
  final String imagePath;
  final DateTime createdAt;
  final String tagsJson;
  final String quiz;
  final String summaryStyle;
  const NoteRecord({
    required this.id,
    required this.title,
    required this.extractedText,
    required this.summary,
    required this.imagePath,
    required this.createdAt,
    required this.tagsJson,
    required this.quiz,
    required this.summaryStyle,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['extracted_text'] = Variable<String>(extractedText);
    map['summary'] = Variable<String>(summary);
    map['image_path'] = Variable<String>(imagePath);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['tags_json'] = Variable<String>(tagsJson);
    map['quiz'] = Variable<String>(quiz);
    map['summary_style'] = Variable<String>(summaryStyle);
    return map;
  }

  NoteRecordsCompanion toCompanion(bool nullToAbsent) {
    return NoteRecordsCompanion(
      id: Value(id),
      title: Value(title),
      extractedText: Value(extractedText),
      summary: Value(summary),
      imagePath: Value(imagePath),
      createdAt: Value(createdAt),
      tagsJson: Value(tagsJson),
      quiz: Value(quiz),
      summaryStyle: Value(summaryStyle),
    );
  }

  factory NoteRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteRecord(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      extractedText: serializer.fromJson<String>(json['extractedText']),
      summary: serializer.fromJson<String>(json['summary']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      quiz: serializer.fromJson<String>(json['quiz']),
      summaryStyle: serializer.fromJson<String>(json['summaryStyle']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'extractedText': serializer.toJson<String>(extractedText),
      'summary': serializer.toJson<String>(summary),
      'imagePath': serializer.toJson<String>(imagePath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'quiz': serializer.toJson<String>(quiz),
      'summaryStyle': serializer.toJson<String>(summaryStyle),
    };
  }

  NoteRecord copyWith({
    String? id,
    String? title,
    String? extractedText,
    String? summary,
    String? imagePath,
    DateTime? createdAt,
    String? tagsJson,
    String? quiz,
    String? summaryStyle,
  }) => NoteRecord(
    id: id ?? this.id,
    title: title ?? this.title,
    extractedText: extractedText ?? this.extractedText,
    summary: summary ?? this.summary,
    imagePath: imagePath ?? this.imagePath,
    createdAt: createdAt ?? this.createdAt,
    tagsJson: tagsJson ?? this.tagsJson,
    quiz: quiz ?? this.quiz,
    summaryStyle: summaryStyle ?? this.summaryStyle,
  );
  NoteRecord copyWithCompanion(NoteRecordsCompanion data) {
    return NoteRecord(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      extractedText: data.extractedText.present
          ? data.extractedText.value
          : this.extractedText,
      summary: data.summary.present ? data.summary.value : this.summary,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      quiz: data.quiz.present ? data.quiz.value : this.quiz,
      summaryStyle: data.summaryStyle.present
          ? data.summaryStyle.value
          : this.summaryStyle,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteRecord(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('extractedText: $extractedText, ')
          ..write('summary: $summary, ')
          ..write('imagePath: $imagePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('quiz: $quiz, ')
          ..write('summaryStyle: $summaryStyle')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    extractedText,
    summary,
    imagePath,
    createdAt,
    tagsJson,
    quiz,
    summaryStyle,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteRecord &&
          other.id == this.id &&
          other.title == this.title &&
          other.extractedText == this.extractedText &&
          other.summary == this.summary &&
          other.imagePath == this.imagePath &&
          other.createdAt == this.createdAt &&
          other.tagsJson == this.tagsJson &&
          other.quiz == this.quiz &&
          other.summaryStyle == this.summaryStyle);
}

class NoteRecordsCompanion extends UpdateCompanion<NoteRecord> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> extractedText;
  final Value<String> summary;
  final Value<String> imagePath;
  final Value<DateTime> createdAt;
  final Value<String> tagsJson;
  final Value<String> quiz;
  final Value<String> summaryStyle;
  final Value<int> rowid;
  const NoteRecordsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.extractedText = const Value.absent(),
    this.summary = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.quiz = const Value.absent(),
    this.summaryStyle = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NoteRecordsCompanion.insert({
    required String id,
    required String title,
    this.extractedText = const Value.absent(),
    this.summary = const Value.absent(),
    this.imagePath = const Value.absent(),
    required DateTime createdAt,
    this.tagsJson = const Value.absent(),
    this.quiz = const Value.absent(),
    this.summaryStyle = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<NoteRecord> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? extractedText,
    Expression<String>? summary,
    Expression<String>? imagePath,
    Expression<DateTime>? createdAt,
    Expression<String>? tagsJson,
    Expression<String>? quiz,
    Expression<String>? summaryStyle,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (extractedText != null) 'extracted_text': extractedText,
      if (summary != null) 'summary': summary,
      if (imagePath != null) 'image_path': imagePath,
      if (createdAt != null) 'created_at': createdAt,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (quiz != null) 'quiz': quiz,
      if (summaryStyle != null) 'summary_style': summaryStyle,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NoteRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? extractedText,
    Value<String>? summary,
    Value<String>? imagePath,
    Value<DateTime>? createdAt,
    Value<String>? tagsJson,
    Value<String>? quiz,
    Value<String>? summaryStyle,
    Value<int>? rowid,
  }) {
    return NoteRecordsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      extractedText: extractedText ?? this.extractedText,
      summary: summary ?? this.summary,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      tagsJson: tagsJson ?? this.tagsJson,
      quiz: quiz ?? this.quiz,
      summaryStyle: summaryStyle ?? this.summaryStyle,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (extractedText.present) {
      map['extracted_text'] = Variable<String>(extractedText.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (quiz.present) {
      map['quiz'] = Variable<String>(quiz.value);
    }
    if (summaryStyle.present) {
      map['summary_style'] = Variable<String>(summaryStyle.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NoteRecordsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('extractedText: $extractedText, ')
          ..write('summary: $summary, ')
          ..write('imagePath: $imagePath, ')
          ..write('createdAt: $createdAt, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('quiz: $quiz, ')
          ..write('summaryStyle: $summaryStyle, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NoteRecordsTable noteRecords = $NoteRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [noteRecords];
}

typedef $$NoteRecordsTableCreateCompanionBuilder =
    NoteRecordsCompanion Function({
      required String id,
      required String title,
      Value<String> extractedText,
      Value<String> summary,
      Value<String> imagePath,
      required DateTime createdAt,
      Value<String> tagsJson,
      Value<String> quiz,
      Value<String> summaryStyle,
      Value<int> rowid,
    });
typedef $$NoteRecordsTableUpdateCompanionBuilder =
    NoteRecordsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> extractedText,
      Value<String> summary,
      Value<String> imagePath,
      Value<DateTime> createdAt,
      Value<String> tagsJson,
      Value<String> quiz,
      Value<String> summaryStyle,
      Value<int> rowid,
    });

class $$NoteRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $NoteRecordsTable> {
  $$NoteRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extractedText => $composableBuilder(
    column: $table.extractedText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quiz => $composableBuilder(
    column: $table.quiz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryStyle => $composableBuilder(
    column: $table.summaryStyle,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NoteRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $NoteRecordsTable> {
  $$NoteRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extractedText => $composableBuilder(
    column: $table.extractedText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quiz => $composableBuilder(
    column: $table.quiz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryStyle => $composableBuilder(
    column: $table.summaryStyle,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NoteRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NoteRecordsTable> {
  $$NoteRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get extractedText => $composableBuilder(
    column: $table.extractedText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get quiz =>
      $composableBuilder(column: $table.quiz, builder: (column) => column);

  GeneratedColumn<String> get summaryStyle => $composableBuilder(
    column: $table.summaryStyle,
    builder: (column) => column,
  );
}

class $$NoteRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NoteRecordsTable,
          NoteRecord,
          $$NoteRecordsTableFilterComposer,
          $$NoteRecordsTableOrderingComposer,
          $$NoteRecordsTableAnnotationComposer,
          $$NoteRecordsTableCreateCompanionBuilder,
          $$NoteRecordsTableUpdateCompanionBuilder,
          (
            NoteRecord,
            BaseReferences<_$AppDatabase, $NoteRecordsTable, NoteRecord>,
          ),
          NoteRecord,
          PrefetchHooks Function()
        > {
  $$NoteRecordsTableTableManager(_$AppDatabase db, $NoteRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NoteRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NoteRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NoteRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> extractedText = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> quiz = const Value.absent(),
                Value<String> summaryStyle = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NoteRecordsCompanion(
                id: id,
                title: title,
                extractedText: extractedText,
                summary: summary,
                imagePath: imagePath,
                createdAt: createdAt,
                tagsJson: tagsJson,
                quiz: quiz,
                summaryStyle: summaryStyle,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> extractedText = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> imagePath = const Value.absent(),
                required DateTime createdAt,
                Value<String> tagsJson = const Value.absent(),
                Value<String> quiz = const Value.absent(),
                Value<String> summaryStyle = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NoteRecordsCompanion.insert(
                id: id,
                title: title,
                extractedText: extractedText,
                summary: summary,
                imagePath: imagePath,
                createdAt: createdAt,
                tagsJson: tagsJson,
                quiz: quiz,
                summaryStyle: summaryStyle,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NoteRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NoteRecordsTable,
      NoteRecord,
      $$NoteRecordsTableFilterComposer,
      $$NoteRecordsTableOrderingComposer,
      $$NoteRecordsTableAnnotationComposer,
      $$NoteRecordsTableCreateCompanionBuilder,
      $$NoteRecordsTableUpdateCompanionBuilder,
      (
        NoteRecord,
        BaseReferences<_$AppDatabase, $NoteRecordsTable, NoteRecord>,
      ),
      NoteRecord,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NoteRecordsTableTableManager get noteRecords =>
      $$NoteRecordsTableTableManager(_db, _db.noteRecords);
}
