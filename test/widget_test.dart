import 'package:teamcollab/design/components/status_dropdown.dart';
import 'package:teamcollab/models/contribution.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:teamcollab/main.dart';
import 'package:teamcollab/providers/collab_provider.dart';

void main() {
  testWidgets('Le filtre de statut permet de revenir à tous les statuts',
      (tester) async {
    ContributionStatus? status;
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: StatefulBuilder(
      builder: (context, update) => StatusDropdown(
          filter: true,
          value: status,
          onChanged: (choice) => update(() => status = choice)),
    ))));
    for (final choice in [...ContributionStatus.values, null]) {
      await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text(choice?.label ?? 'Tous les statuts').last);
      await tester.pumpAndSettle();
      expect(status, choice);
    }
  });
  testWidgets('Accueil et changement de thème', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(ChangeNotifierProvider(
        create: (_) => CollabProvider(), child: const TeamCollabApp()));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour, l’équipe'), findsOneWidget);
    final header = find.ancestor(
        of: find.text('TeamCollab'), matching: find.byType(BackdropFilter));
    expect(tester.getSize(header).height, 68);
    await tester.dragFrom(const Offset(180, 420), const Offset(0, -160));
    await tester.pumpAndSettle();
    expect(tester.getSize(header).height, 56);
    await tester.dragFrom(const Offset(180, 240), const Offset(0, 350));
    await tester.pumpAndSettle();
    expect(tester.getSize(header).height, 68);
    await tester.tap(find.byTooltip('Choisir le thème'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mode sombre'));
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(find.text('Bonjour, l’équipe'))).brightness,
        Brightness.dark);
    await tester.tap(find.byTooltip('Échéances'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Aujourd’hui'));
    await tester.tap(find.text('Aujourd’hui'));
    await tester.pumpAndSettle();
    expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Aujourd’hui'))
            .selected,
        isTrue);
    await tester.ensureVisible(find.text('Tout'));
    await tester.tap(find.text('Tout'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Historique'));
    await tester.pumpAndSettle();
    expect(find.text('Filtres'), findsOneWidget);
    await tester.tap(find.byTooltip('Équipes'));
    await tester.pumpAndSettle();
    expect(find.text('Vos équipes'), findsOneWidget);
    await tester.tap(find.byTooltip('Nouvelle contribution'));
    await tester.pumpAndSettle();
    expect(find.text('Nouvelle contribution'), findsOneWidget);
  });
}
