import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/member.dart';
import '../providers/collab_provider.dart';
import '../design/components/premium_ui.dart';
import '../design/app_animations.dart';
import '../widgets/app_helpers.dart';
import 'contribution_form.dart';

class MembersScreen extends StatelessWidget {
  final String teamId;
  const MembersScreen({super.key, required this.teamId});

  Future<void> remove(BuildContext context, Member member) async {
    final confirm = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('Retirer ce membre ?'),
      content: Text('Souhaitez-vous retirer ${member.name} de cette équipe ?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Annuler')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Retirer')),
      ],
    ));
    if (confirm != true || !context.mounted) return;
    final error = context.read<CollabProvider>().removeMember(member.id);
    feedback(context, error ?? 'Membre retiré', success: error == null);
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<CollabProvider>();
    final members = store.membersOf(teamId);
    return Scaffold(appBar: AppBar(title: const Text('Membres et rôles')),
      body: PageBody(children: [
        PageHeading(icon: Icons.groups_rounded, title: store.teamById(teamId)?.name ?? 'Équipe', subtitle: '${members.length} membre(s) · ${store.teamById(teamId)?.project ?? ''}'),
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8, children: [
          PremiumButton(text: 'Ajouter un membre', onPressed: () =>
            Navigator.push(context, AppAnimations.form(MemberForm(teamId: teamId)))),
          OutlinedButton.icon(icon: const Icon(Icons.add_task), label: const Text('Contribution'), onPressed: members.isEmpty ? null : () =>
            Navigator.push(context, AppAnimations.form(ContributionForm(teamId: teamId)))),
        ]),
        const SectionTitle('Les collaborateurs'),
        if (members.isEmpty) const EmptyState(icon: Icons.person_add_rounded, title: 'Aucun membre', message: 'Ajoutez des membres pour leur attribuer des contributions.')
        else ...members.map((m) => Padding(padding: const EdgeInsets.only(bottom: 12), child: PremiumCard(child: Row(children: [
          PremiumAvatar(m.name), const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(m.name, style: Theme.of(context).textTheme.titleMedium), Text(m.role),
            Text('${store.filtered(memberId: m.id).length} contribution(s)'),
          ])),
          PopupMenuButton<String>(tooltip: 'Actions du membre', onSelected: (action) {
            if (action == 'edit') {
              Navigator.push(context, AppAnimations.form(MemberForm(teamId: teamId, initial: m)));
            } else { remove(context, m); }
          }, itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('Modifier le rôle / nom')),
            PopupMenuItem(value: 'remove', child: Text('Retirer le membre')),
          ]),
        ])))),
      ]));
  }
}

class MemberForm extends StatefulWidget {
  final String teamId;
  final Member? initial;
  const MemberForm({super.key, required this.teamId, this.initial});
  @override
  State<MemberForm> createState() => _MemberFormState();
}

class _MemberFormState extends State<MemberForm> {
  final key = GlobalKey<FormState>();
  late final TextEditingController name;
  late final TextEditingController role;
  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.initial?.name);
    role = TextEditingController(text: widget.initial?.role);
  }
  @override
  void dispose() {
    name.dispose(); role.dispose(); super.dispose();
  }
  void save() {
    if (!key.currentState!.validate()) return;
    final store = context.read<CollabProvider>();
    final error = store.saveMember(Member(id: widget.initial?.id ?? store.newId(), teamId: widget.teamId, name: name.text.trim(), role: role.text.trim()));
    if (error != null) { feedback(context, error); return; }
    feedback(context, 'Membre enregistré', success: true);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Membre')),
    body: Form(key: key, child: PageBody(children: [
      PageHeading(icon: Icons.waving_hand_rounded, title: widget.initial == null ? 'Nouveau membre' : 'Modifier le membre', subtitle: 'Définissez son identité et son rôle dans l’équipe.'),
      const SizedBox(height: 24),
      PremiumCard(child: Column(children: [
        PremiumTextField(validator: requiredField, controller: name, label: 'Nom complet', icon: Icons.person_outline_rounded),
        const SizedBox(height: 16),
        PremiumTextField(validator: requiredField, controller: role, label: 'Rôle (ex. développeur)', icon: Icons.badge_outlined),
        const SizedBox(height: 24),
        SizedBox(width: double.infinity, child: PremiumButton(text: 'Enregistrer', icon: Icons.check_rounded, onPressed: save)),
      ])),
    ])));
}
