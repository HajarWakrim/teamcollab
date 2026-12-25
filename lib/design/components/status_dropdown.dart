import 'package:flutter/material.dart';
import '../../models/contribution.dart';
import '../app_colors.dart';

extension StatusStyle on ContributionStatus {
  Color tint(BuildContext context) => switch (this) {
        ContributionStatus.aFaire => AppColors.warning(context),
        ContributionStatus.enCours => Theme.of(context).colorScheme.primary,
        ContributionStatus.terminee => AppColors.success(context),
      };

  IconData get symbol => switch (this) {
        ContributionStatus.aFaire => Icons.schedule_rounded,
        ContributionStatus.enCours => Icons.timelapse_rounded,
        ContributionStatus.terminee => Icons.task_alt_rounded,
      };
}

class StatusOption extends StatelessWidget {
  const StatusOption(this.status, {super.key, required this.selected});
  final ContributionStatus? status;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tint = status?.tint(context) ?? AppColors.info(context);
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: selected ? tint.withAlpha(28) : null,
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [tint.withAlpha(50), tint.withAlpha(14)]),
            border: Border.all(color: tint.withAlpha(58)),
          ),
          child: Icon(status?.symbol ?? Icons.layers_rounded,
              color: tint, size: 20),
        ),
        const SizedBox(width: 10),
        Flexible(
            fit: FlexFit.tight,
            child: Text(status?.label ?? 'Tous les statuts',
                style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: selected ? tint : theme.colorScheme.onSurface))),
        if (selected) Icon(Icons.check_rounded, color: tint, size: 20),
      ]),
    );
  }
}

class StatusDropdown extends StatelessWidget {
  const StatusDropdown(
      {super.key,
      required this.value,
      required this.onChanged,
      this.filter = false});
  final ContributionStatus? value;
  final bool filter;
  final ValueChanged<ContributionStatus?> onChanged;

  @override
  Widget build(BuildContext context) {
    final tint = value?.tint(context) ?? AppColors.info(context);
    final choices = [if (filter) null, ...ContributionStatus.values];
    return DropdownButtonFormField<String>(
      key: ValueKey(value?.name ?? ''),
      initialValue: value?.name ?? '',
      isExpanded: true,
      itemHeight: null,
      elevation: 6,
      borderRadius: BorderRadius.circular(20),
      dropdownColor: Color.alphaBlend(
          tint.withAlpha(8), Theme.of(context).colorScheme.surface),
      icon: Icon(Icons.keyboard_arrow_down_rounded, color: tint),
      decoration: InputDecoration(
          labelText: 'Statut',
          prefixIcon: Icon(value?.symbol ?? Icons.layers_rounded, color: tint)),
      selectedItemBuilder: (_) => [
        for (final s in choices)
          Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(s?.label ?? 'Tous les statuts',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: tint, fontWeight: FontWeight.w600))),
      ],
      items: [
        for (final s in choices)
          DropdownMenuItem(
              value: s?.name ?? '',
              child: StatusOption(s, selected: s == value)),
      ],
      onChanged: (id) {
        if (id != null)
          onChanged(id.isEmpty ? null : ContributionStatus.values.byName(id));
      },
    );
  }
}
