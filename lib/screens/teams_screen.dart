import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/team.dart';
import '../providers/collab_provider.dart';
import '../design/components/premium_ui.dart';
import '../design/components/team_banner.dart';
import '../design/app_animations.dart';
import '../widgets/app_helpers.dart';
import 'members_screen.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final teams = context.watch<CollabProvider>().teams;
    return PageBody(children: [
      PageHeading(title: 'Vos équipes', subtitle: 'Rassemblez les talents et définissez les projets.',
        action: PremiumButton(text: 'Créer une équipe', onPressed: () =>
          Navigator.push(context, AppAnimations.form(const TeamForm())))),
      const SizedBox(height: 20), const TeamBanner(),
      SectionTitle('${teams.length} équipe(s)'),
      if (teams.isEmpty) const EmptyState(icon: Icons.groups_rounded, title: 'Aucune équipe', message: 'Commencez par créer une équipe.')
      else ResponsiveGrid(minTileWidth: 300, children: teams.map((team) => TeamTile(team: team)).toList()),
    ]);
  }
}

class TeamTile extends StatelessWidget {
  final Team team;
  const TeamTile({super.key, required this.team});
  @override
  Widget build(BuildContext context) {
    final store = context.watch<CollabProvider>();
    final members = store.membersOf(team.id);
    final contributions = store.filtered(teamId: team.id);
    return PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        AccentIcon(Icons.groups_rounded, color: teamTint(context, team.name)), const Spacer(),
        IconButton(tooltip: 'Modifier l’équipe', icon: const Icon(Icons.edit_outlined),
          onPressed: () => Navigator.push(context, AppAnimations.form(TeamForm(initial: team)))),
      ]),
      const SizedBox(height: 14),
      Text(team.name, style: Theme.of(context).textTheme.headlineMedium),
      Text(team.project),
      const SizedBox(height: 16),
      MemberStack(members.map((m) => m.name).toList()),
      const SizedBox(height: 10),
      Text('${members.length} membre(s) · ${contributions.length} contribution(s)'),
      const SizedBox(height: 18),
      PremiumButton(text: 'Voir les membres', icon: Icons.arrow_forward_rounded,
        onPressed: () => Navigator.push(context, AppAnimations.route(MembersScreen(teamId: team.id)))),
    ]));
  }
}

class TeamForm extends StatefulWidget {
  final Team? initial;
  const TeamForm({super.key, this.initial});
  @override
  State<TeamForm> createState() => _TeamFormState();
}

class _TeamFormState extends State<TeamForm> {
  final key = GlobalKey<FormState>();
  late final TextEditingController name;
  late final TextEditingController project;
  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.initial?.name);
    project = TextEditingController(text: widget.initial?.project);
  }
  @override
  void dispose() {
    name.dispose(); project.dispose(); super.dispose();
  }
  void save() {
    if (!key.currentState!.validate()) return;
    final store = context.read<CollabProvider>();
    final error = store.saveTeam(Team(id: widget.initial?.id ?? store.newId(), name: name.text.trim(), project: project.text.trim()));
    if (error != null) { feedback(context, error); return; }
    feedback(context, 'Équipe enregistrée', success: true);
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Équipe')),
    body: Form(key: key, child: PageBody(children: [
      PageHeading(icon: Icons.auto_awesome_rounded, title: widget.initial == null ? 'Nouvelle équipe' : 'Modifier l’équipe', subtitle: 'Donnez un nom à votre espace de travail.'),
      const SizedBox(height: 24),
      PremiumCard(child: Column(children: [
        PremiumTextField(validator: requiredField, controller: name, label: 'Nom de l’équipe', icon: Icons.groups_outlined),
        const SizedBox(height: 16),
        PremiumTextField(validator: requiredField, controller: project, label: 'Nom du projet', icon: Icons.folder_outlined),
        const SizedBox(height: 24),
        SizedBox(width: double.infinity, child: PremiumButton(text: 'Enregistrer', icon: Icons.check_rounded, onPressed: save)),
      ])),
    ])));
}
