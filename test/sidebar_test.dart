import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teamcollab/design/components/workspace_shell.dart';

void main() {
  testWidgets('Barre latérale dépliée et compacte', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1120, 770);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var page = 0;
    var mode = ThemeMode.system;
    await tester.pumpWidget(MaterialApp(
        home: StatefulBuilder(
      builder: (context, update) => WorkspaceShell(
        selected: page,
        mode: mode,
        onSelected: (i) => update(() => page = i),
        onTheme: (m) => update(() => mode = m),
        child: const SizedBox(),
      ),
    )));
    await tester.tap(find.text('Équipes'));
    await tester.pumpAndSettle();
    expect(page, 1);
    await tester.tap(find.byTooltip('Réduire le menu'));
    await tester.pumpAndSettle();
    expect(find.text('Équipes'), findsNothing);
    await tester.tap(find.byIcon(Icons.history_rounded));
    await tester.pumpAndSettle();
    expect(page, 3);
    await tester.tap(find.byTooltip('Mode sombre'));
    await tester.pumpAndSettle();
    expect(mode, ThemeMode.dark);
    await tester.tap(find.byTooltip('Développer le menu'));
    await tester.pumpAndSettle();
    expect(find.text('Historique'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
