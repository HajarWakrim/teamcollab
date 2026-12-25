import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contribution.dart';
import '../providers/collab_provider.dart';
import '../design/components/premium_ui.dart';
import '../design/app_animations.dart';
import '../widgets/contribution_tile.dart';
import 'contribution_form.dart';

class DeadlinesScreen extends StatefulWidget {
  const DeadlinesScreen({super.key});
  @override
  State<DeadlinesScreen> createState() => _DeadlinesScreenState();
}

class _DeadlinesScreenState extends State<DeadlinesScreen> {
  DateTime? selected;
  @override
  Widget build(BuildContext context) {
    final entries = context.watch<CollabProvider>().contributions.toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = {today, for (final c in entries) DateUtils.dateOnly(c.dueDate)}
        .toList()
      ..sort();
    final all = selected == null
        ? entries
        : entries
            .where((c) => DateUtils.isSameDay(c.dueDate, selected))
            .toList();
    final overdue = all
        .where((c) =>
            c.status != ContributionStatus.terminee &&
            c.dueDate.isBefore(today))
        .toList();
    final upcoming = all
        .where((c) =>
            c.status != ContributionStatus.terminee &&
            !c.dueDate.isBefore(today))
        .toList();
    final done =
        all.where((c) => c.status == ContributionStatus.terminee).toList();
    List<Widget> group(List<Contribution> values) => values
        .map((c) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ContributionTile(
                contribution: c,
                onEdit: () => Navigator.push(context,
                    AppAnimations.form(ContributionForm(initial: c))))))
        .toList();
    return PageBody(children: [
      PageHeading(
          icon: Icons.calendar_month_rounded,
          title: 'Échéances',
          subtitle: 'Gardez le cap et identifiez vos priorités.',
          action: PremiumButton(
              text: 'Planifier une contribution',
              onPressed: () => Navigator.push(
                  context, AppAnimations.form(const ContributionForm())))),
      const SizedBox(height: 20),
      if (entries.isNotEmpty || selected != null) ...[
        SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              ChoiceChip(
                  label: const Text('Tout'),
                  selected: selected == null,
                  onSelected: (_) => setState(() => selected = null)),
              for (final day in days)
                Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                      selected: selected == day,
                      showCheckmark: false,
                      selectedColor: Theme.of(context).colorScheme.primary,
                      labelStyle: TextStyle(
                          color: selected == day
                              ? Theme.of(context).colorScheme.onPrimary
                              : Theme.of(context).colorScheme.onSurface),
                      avatar: day == today
                          ? Icon(Icons.today_rounded,
                              size: 17,
                              color: selected == day
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : Theme.of(context).colorScheme.primary)
                          : null,
                      label: Text(day == today
                          ? 'Aujourd’hui'
                          : MaterialLocalizations.of(context)
                              .formatShortDate(day)),
                      onSelected: (active) =>
                          setState(() => selected = active ? day : null),
                    )),
            ])),
        const SizedBox(height: 14),
      ],
      ResponsiveGrid(children: [
        StatTile(
            label: 'En retard',
            value: overdue.length,
            icon: Icons.warning_amber_rounded,
            color: Theme.of(context).colorScheme.error),
        StatTile(
            label: 'À venir',
            value: upcoming.length,
            icon: Icons.calendar_today_rounded,
            color: Theme.of(context).colorScheme.primary),
      ]),
      if (all.isEmpty) ...[
        const SizedBox(height: 20),
        EmptyState(
            icon: Icons.event_rounded,
            title: 'Aucune échéance',
            message: selected == null
                ? 'Planifiez votre première contribution.'
                : 'Aucune échéance pour cette journée.')
      ] else ...[
        if (overdue.isNotEmpty) ...[
          SectionTitle('En retard (${overdue.length})',
              leading: Icon(Icons.warning_amber_rounded,
                  color: Theme.of(context).colorScheme.error)),
          ...group(overdue)
        ],
        if (upcoming.isNotEmpty) ...[
          SectionTitle('À venir (${upcoming.length})',
              leading: Icon(Icons.schedule_rounded,
                  color: Theme.of(context).colorScheme.primary)),
          ...group(upcoming)
        ],
        if (done.isNotEmpty) ...[
          SectionTitle('Terminées (${done.length})',
              leading: Icon(Icons.check_circle_rounded,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF55D6B3)
                      : const Color(0xFF087654))),
          ...group(done)
        ],
      ],
    ]);
  }
}
