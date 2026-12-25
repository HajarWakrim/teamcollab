import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teamcollab/design/app_theme.dart';
import 'package:teamcollab/design/components/workspace_dropdown.dart';

void main() {
  for (final teams in [true, false]) {
    testWidgets('Sélection avec teams=$teams', (tester) async {
      String? selected;
      await tester.pumpWidget(MaterialApp(
        theme: teams ? AppTheme.light() : AppTheme.dark(),
        home: Scaffold(
            body: Center(
                child: SizedBox(
          width: 260,
          child: StatefulBuilder(
              builder: (context, update) => WorkspaceDropdown(
                    teams: teams,
                    label: teams ? 'Équipe' : 'Membre responsable',
                    value: selected,
                    options: const [
                      (id: '1', name: 'Atlas', detail: 'Design'),
                      (
                        id: '2',
                        name: 'Un nom particulièrement long pour le menu',
                        detail: 'Développement'
                      ),
                    ],
                    onChanged: (id) => update(() => selected = id),
                  )),
        ))),
      ));
      await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Développement'), findsOneWidget);
      await tester.tap(find.text('Design'));
      await tester.pumpAndSettle();
      expect(selected, '1');
      expect(find.text('Atlas'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
