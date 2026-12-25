import 'package:flutter/material.dart';
import '../app_colors.dart';

typedef WorkspaceOption = ({String id, String name, String detail});

class WorkspaceDropdown extends StatelessWidget {
  const WorkspaceDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.teams = false,
    this.validator,
  });

  final String label;
  final String? value;
  final List<WorkspaceOption> options;
  final ValueChanged<String?>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool teams;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = teams ? colors.primary : AppColors.info(context);
    final enabled = onChanged != null && options.isNotEmpty;
    final icon = teams ? Icons.workspaces_rounded : Icons.person_rounded;

    Widget emblem(String id) {
      final tint = enabled ? accent : theme.disabledColor;
      return Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(11),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [tint.withAlpha(48), tint.withAlpha(13)],
          ),
          border: Border.all(color: tint.withAlpha(58)),
        ),
        child: Icon(id.isEmpty ? Icons.groups_rounded : icon,
            color: tint, size: 20),
      );
    }

    return DropdownButtonFormField<String>(
      initialValue: value,
      validator: validator,
      onChanged: enabled ? onChanged : null,
      isExpanded: true,
      itemHeight: null,
      menuMaxHeight: 350,
      elevation: 6,
      borderRadius: BorderRadius.circular(20),
      dropdownColor: Color.alphaBlend(accent.withAlpha(8), colors.surface),
      icon: Icon(Icons.keyboard_arrow_down_rounded,
          size: 24, color: enabled ? accent : theme.disabledColor),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: emblem(value ?? 'unselected'),
        ),
      ),
      selectedItemBuilder: (_) => [
        for (final option in options)
          Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(option.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600))),
      ],
      items: [
        for (final option in options)
          DropdownMenuItem<String>(
            value: option.id,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 3),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: option.id == value ? accent.withAlpha(29) : null,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                emblem(option.id),
                const SizedBox(width: 10),
                Expanded(
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(option.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: option.id == value
                                  ? accent
                                  : colors.onSurface)),
                      if (option.detail.isNotEmpty)
                        Text(option.detail,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: colors.onSurfaceVariant)),
                    ])),
                if (option.id == value) ...[
                  const SizedBox(width: 6),
                  Icon(Icons.check_circle_rounded, size: 20, color: accent),
                ],
              ]),
            ),
          ),
      ],
    );
  }
}
