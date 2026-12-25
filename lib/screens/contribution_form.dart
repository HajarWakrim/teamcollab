import '../design/components/status_dropdown.dart';
import '../design/components/workspace_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/contribution.dart';
import '../providers/collab_provider.dart';
import '../design/components/premium_ui.dart';
import '../widgets/app_helpers.dart';

class ContributionForm extends StatefulWidget {
  final Contribution? initial;
  final String? teamId;
  const ContributionForm({super.key, this.initial, this.teamId});
  @override
  State<ContributionForm> createState() => _ContributionFormState();
}

class _ContributionFormState extends State<ContributionForm> {
  final key = GlobalKey<FormState>();
  late final TextEditingController title;
  String? teamId;
  String? memberId;
  late DateTime date;
  late DateTime dueDate;
  late ContributionStatus status;
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    title = TextEditingController(text: widget.initial?.title);
    teamId = widget.initial?.teamId ?? widget.teamId;
    memberId = widget.initial?.memberId;
    date = widget.initial?.date ?? DateTime(now.year, now.month, now.day);
    dueDate = widget.initial?.dueDate ?? date.add(const Duration(days: 1));
    status = widget.initial?.status ?? ContributionStatus.aFaire;
  }
  @override
  void dispose() { title.dispose(); super.dispose(); }

  Future<void> selectDate() async {
    final selected = await showDatePicker(context: context, initialDate: dueDate,
      firstDate: date, lastDate: DateTime(date.year + 30, 12, 31),
      helpText: 'Choisir une échéance');
    if (selected != null && mounted) setState(() => dueDate = selected);
  }

  void save() {
    if (!key.currentState!.validate()) return;
    final store = context.read<CollabProvider>();
    final error = store.saveContribution(Contribution(
      id: widget.initial?.id ?? store.newId(), teamId: teamId ?? '',
      memberId: memberId ?? '', title: title.text.trim(), date: date,
      dueDate: dueDate, status: status));
    if (error != null) { feedback(context, error); return; }
    feedback(context, 'Contribution enregistrée', success: true);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<CollabProvider>();
    final members = store.membersOf(teamId ?? '');
    return Scaffold(appBar: AppBar(title: const Text('Contribution')),
      body: Form(key: key, child: PageBody(children: [
        PageHeading(icon: Icons.rocket_launch_rounded, title: widget.initial == null ? 'Nouvelle contribution' : 'Modifier la contribution',
          subtitle: 'Attribuez une responsabilité et définissez son échéance.'),
        const SizedBox(height: 24),
        if (store.teams.isEmpty) const EmptyState(icon: Icons.groups_rounded, title: 'Équipe requise', message: 'Créez une équipe et ajoutez un membre avant d’enregistrer une contribution.')
        else PremiumCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          PremiumTextField(validator: requiredField, controller: title, label: 'Titre de la contribution', icon: Icons.edit_note_rounded),
          const SizedBox(height: 16),
          WorkspaceDropdown(
            label: 'Équipe', teams: true, value: teamId,
            options: [for (final t in store.teams) (id: t.id, name: t.name, detail: t.project)],
            onChanged: (id) => setState(() {
              if (id != teamId) memberId = null;
              teamId = id;
            }),
            validator: (value) => value == null ? 'Choisissez une équipe.' : null,
          ),
          const SizedBox(height: 16),
          WorkspaceDropdown(
            key: ValueKey(teamId), label: 'Membre responsable', value: memberId,
            options: [for (final m in members) (id: m.id, name: m.name, detail: m.role)],
            onChanged: (id) => setState(() => memberId = id),
            validator: (value) => value == null ? 'Choisissez un membre valide.' : null,
          ),
          if (teamId != null && members.isEmpty) const Padding(padding: EdgeInsets.only(top: 8), child: Text('Cette équipe ne contient aucun membre.')),
          const SizedBox(height: 16),
          StatusDropdown(value: status,
            onChanged: (value) { if (value != null) setState(() => status = value); }),
          const SizedBox(height: 20),
          Text('Créée le ${formatDate(date)}'),
          const SizedBox(height: 10),
          OutlinedButton.icon(onPressed: selectDate, icon: const Icon(Icons.calendar_month_outlined), label: Text('Échéance : ${formatDate(dueDate)}')),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, child: PremiumButton(text: 'Enregistrer', icon: Icons.check_rounded, onPressed: save)),
        ])),
      ])));
  }
}
