import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/database/app_database.dart';
import '../../features/notes/data/datasources/local_note_data_source.dart';
import '../../features/notes/data/datasources/remote_summary_data_source.dart';
import '../../features/notes/data/repositories/note_repository_impl.dart';
import '../../features/notes/domain/repositories/note_repository.dart';
import '../../features/notes/domain/usecases/add_note.dart';
import '../../features/notes/domain/usecases/delete_note.dart';
import '../../features/notes/domain/usecases/get_notes.dart';
import '../../features/notes/domain/usecases/summarize_note.dart';
import '../../features/notes/domain/usecases/update_note.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  if (sl.isRegistered<SharedPreferences>()) return;

  await Hive.initFlutter();

  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  final summaryBox = await Hive.openBox<String>('summary_cache');
  sl.registerSingleton<Box<String>>(summaryBox);

  if (!kIsWeb) {
    final db = AppDatabase();
    sl.registerSingleton<AppDatabase>(db);
    sl.registerLazySingleton<LocalNoteDataSource>(
      () => LocalNoteDataSource(sl()),
    );
  } else {
    sl.registerLazySingleton<LocalNoteDataSource>(
      () => LocalNoteDataSource.prefs(prefs),
    );
  }

  sl.registerLazySingleton<RemoteSummaryDataSource>(
    () => RemoteSummaryDataSource(summaryBox),
  );

  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(local: sl(), remote: sl()),
  );

  sl.registerLazySingleton(() => AddNote(sl()));
  sl.registerLazySingleton(() => UpdateNote(sl()));
  sl.registerLazySingleton(() => DeleteNote(sl()));
  sl.registerLazySingleton(() => GetNotes(sl()));
  sl.registerLazySingleton(() => SummarizeNote(sl()));
}
