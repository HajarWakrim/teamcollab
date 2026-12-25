import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/collab_provider.dart';
import '../models/contribution.dart';
import '../design/components/premium_ui.dart';
import '../design/components/workspace_hero.dart';
import '../design/app_animations.dart';
import '../design/app_colors.dart';
import '../widgets/contribution_tile.dart';
import 'contribution_form.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onTeams;
  final VoidCallback onHistory;
  const DashboardScreen({super.key, required this.onTeams, required this.onHistory});
  @override
  Widget build(BuildContext context) {
    final store = context.watch<CollabProvider>();
    final recent = store.contributions.toList()..sort((a, b) => b.date.compareTo(a.date));
    final scheme = Theme.of(context).colorScheme;
    return PageBody(children: [
      PageHeading(icon: Icons.waving_hand_rounded, title: 'Bonjour, l’équipe', subtitle: MaterialLocalizations.of(context).formatFullDate(DateTime.now()),
        action: PremiumButton(text: 'Nouvelle contribution', onPressed: () =>
          Navigator.push(context, AppAnimations.form(const ContributionForm())))),
      const SizedBox(height: 20),
      WorkspaceHero(completed: store.count(ContributionStatus.terminee), total: store.contributions.length),
      const SectionTitle('Votre espace en chiffres'),
      ResponsiveGrid(children: [
        StatTile(label: 'Équipes', value: store.teams.length, icon: Icons.groups_rounded, color: scheme.primary),
        StatTile(label: 'Membres', value: store.members.length, icon: Icons.people_outline_rounded, color: AppColors.info(context)),
        StatTile(label: 'Terminées', value: store.count(ContributionStatus.terminee), icon: Icons.check_circle_outline_rounded, color: AppColors.success(context)),
        StatTile(label: 'Contributions', value: store.contributions.length, icon: Icons.layers_outlined, color: AppColors.info(context)),
        StatTile(label: 'À faire', value: store.count(ContributionStatus.aFaire), icon: Icons.pending_actions_rounded, color: AppColors.warning(context)),
        StatTile(label: 'En cours', value: store.count(ContributionStatus.enCours), icon: Icons.timelapse_rounded, color: scheme.primary),
      ]),
      SectionTitle('Vos équipes', action: TextButton(onPressed: onTeams, child: const Text('Tout voir'))),
      if (store.teams.isEmpty)
        EmptyState(icon: Icons.groups_rounded, title: 'Aucune équipe', message: 'Créez votre première équipe.', action: PremiumButton(text: 'Créer une équipe', onPressed: onTeams))
      else
        ResponsiveGrid(minTileWidth: 240, children: store.teams.take(4).map((t) =>
          PremiumCard(onTap: onTeams, child: Row(children: [
            AccentIcon(Icons.hub_rounded, color: teamTint(context, t.name)), const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.name, style: Theme.of(context).textTheme.titleMedium),
              Text('${store.membersOf(t.id).length} membres · ${t.project}'),
            ])), const Icon(Icons.chevron_right_rounded),
          ]))).toList()),
      SectionTitle('Activité récente', action: TextButton(onPressed: onHistory, child: const Text('Historique'))),
      if (recent.isEmpty)
        const EmptyState(icon: Icons.edit_note_rounded, title: 'Pas encore d’activité', message: 'Ajoutez une contribution pour démarrer.')
      else
        ...recent.take(4).map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child:
          ContributionTile(contribution: c, onEdit: () => Navigator.push(context, AppAnimations.form(ContributionForm(initial: c)))))),
    ]);
  }
}
