import '../design/components/status_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contribution.dart';
import '../providers/collab_provider.dart';
import '../design/components/premium_ui.dart';

import 'app_helpers.dart';

class ContributionTile extends StatelessWidget {
  final Contribution contribution;
  final VoidCallback onEdit;
  const ContributionTile(
      {super.key, required this.contribution, required this.onEdit});
  @override
  Widget build(BuildContext context) {
    final store = context.watch<CollabProvider>();
    final color = contribution.status.tint(context);
    final member = store.memberById(contribution.memberId);
    final late = contribution.status != ContributionStatus.terminee &&
        contribution.dueDate.isBefore(DateUtils.dateOnly(DateTime.now()));
    final dateColor = late
        ? Theme.of(context).colorScheme.error
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return PremiumCard(
        onTap: onEdit,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            AccentIcon(contribution.status.symbol, color: color),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(contribution.title,
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(store.teamById(contribution.teamId)?.name ??
                      'Équipe inconnue'),
                ])),
            PopupMenuButton<ContributionStatus>(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                tooltip: 'Changer le statut',
                initialValue: contribution.status,
                onSelected: (status) {
                  final error = context
                      .read<CollabProvider>()
                      .changeStatus(contribution, status);
                  feedback(context, error ?? 'Statut actualisé',
                      success: error == null);
                },
                itemBuilder: (context) => ContributionStatus.values
                    .map((s) => PopupMenuItem(
                        value: s,
                        child: SizedBox(
                            width: 205,
                            child: StatusOption(s,
                                selected: s == contribution.status))))
                    .toList()),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            if (member != null) ...[
              SizedBox.square(dimension: 32, child: PremiumAvatar(member.name)),
              const SizedBox(width: 8),
            ],
            Expanded(
                child: Text(member?.name ?? 'Non attribué',
                    style: Theme.of(context).textTheme.bodyMedium)),
          ]),
          const SizedBox(height: 14),
          Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                PremiumBadge(label: contribution.status.label, color: color),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(late ? Icons.warning_amber_rounded : Icons.event_rounded,
                      size: 17, color: dateColor),
                  const SizedBox(width: 5),
                  Flexible(
                      child: Text(
                          '${late ? 'En retard · ' : ''}${formatDate(contribution.dueDate)}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: dateColor))),
                ]),
              ]),
          const SizedBox(height: 14),
          // Les segments représentent les trois statuts, sans estimer un pourcentage.
          Row(children: [
            for (final step in ContributionStatus.values)
              Expanded(
                  child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: step.index <= contribution.status.index
                              ? color
                              : color.withAlpha(34)))),
          ]),
        ]));
  }
}
