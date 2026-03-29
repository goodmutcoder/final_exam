import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import '../features/notes/presentation/pages/add_edit_note_page.dart';
import '../features/notes/presentation/pages/note_detail_page.dart';
import '../features/notes/presentation/pages/notes_list_page.dart';

class AppRouter {
  static RootStackRouter create() {
    return RootStackRouter.build(
      defaultRouteType: const RouteType.material(),
      routes: [
        NamedRouteDef(
          name: 'NotesListRoute',
          path: '/',
          builder: (context, data) => const NotesListPage(),
        ),
        NamedRouteDef(
          name: 'AddNoteRoute',
          path: '/add',
          builder: (context, data) {
            final editId = data.queryParams.optString('editId');
            return AddEditNotePage(existingNoteId: editId);
          },
        ),
        NamedRouteDef(
          name: 'NoteDetailRoute',
          path: '/detail/:id',
          builder: (context, data) => NoteDetailPage(noteId: data.pathParams.getString('id')),
        ),
      ],
    );
  }
}

extension AppRouterX on BuildContext {
  StackRouter get appRouter => AutoRouter.of(this);
}
