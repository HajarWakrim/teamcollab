import '../design/components/status_dropdown.dart';
import '../design/components/workspace_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contribution.dart';
import '../providers/collab_provider.dart';
import '../design/components/premium_ui.dart';
import '../design/app_animations.dart';
import '../widgets/contribution_tile.dart';
import 'contribution_form.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String? memberId;
  ContributionStatus? status;
  @override
  Widget build(BuildContext context) {
    final store = context.watch<CollabProvider>();
    final activeMember =
        store.memberById(memberId ?? '') == null ? null : memberId;
    final results = store.filtered(memberId: activeMember, status: status)
      ..sort((a, b) => b.date.compareTo(a.date));
    return PageBody(children: [
      PageHeading(
          title: 'Historique',
          subtitle: 'Retrouvez, filtrez et modifiez les contributions.',
          action: PremiumButton(
              text: 'Nouvelle contribution',
              onPressed: () => Navigator.push(
                  context, AppAnimations.form(const ContributionForm())))),
      const SizedBox(height: 20),
      PremiumCard(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.tune_rounded),
          const SizedBox(width: 8),
          Expanded(
              child: Text('Filtres',
                  style: Theme.of(context).textTheme.titleMedium)),
          TextButton(
              onPressed: () => setState(() {
                    memberId = null;
                    status = null;
                  }),
              child: const Text('Réinitialiser')),
        ]),
        const SizedBox(height: 12),
        WorkspaceDropdown(
          key: ValueKey('member-$activeMember'),
          label: 'Membre',
          value: activeMember ?? '',
          options: [
            (id: '', name: 'Tous les membres', detail: ''),
            for (final m in store.members)
              (
                id: m.id,
                name: m.name,
                detail: [m.role, store.teamById(m.teamId)?.name ?? '']
                    .where((part) => part.isNotEmpty)
                    .join(' · ')
              ),
          ],
          onChanged: (value) =>
              setState(() => memberId = value == '' ? null : value),
        ),
        const SizedBox(height: 12),
        StatusDropdown(
            value: status,
            filter: true,
            onChanged: (value) => setState(() => status = value)),
      ])),
      SectionTitle('${results.length} résultat(s)'),
      if (results.isEmpty)
        const EmptyState(
            icon: Icons.search_rounded,
            title: 'Aucun résultat',
            message: 'Modifiez vos filtres ou ajoutez une contribution.')
      else
        for (var i = 0; i < results.length; i++) ...[
          if (i == 0 ||
              !DateUtils.isSameDay(results[i - 1].date, results[i].date))
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(children: [
                  Icon(Icons.circle,
                      size: 12, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(
                          MaterialLocalizations.of(context)
                              .formatFullDate(results[i].date),
                          style: Theme.of(context).textTheme.titleSmall)),
                ])),
          Container(
              margin: const EdgeInsets.only(left: 5),
              padding: const EdgeInsets.only(left: 14, bottom: 12),
              decoration: BoxDecoration(
                  border: Border(
                      left: BorderSide(
                          width: 2,
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withAlpha(55)))),
              child: ContributionTile(
                  contribution: results[i],
                  onEdit: () => Navigator.push(
                      context,
                      AppAnimations.form(
                          ContributionForm(initial: results[i]))))),
        ],
    ]);
  }
}
