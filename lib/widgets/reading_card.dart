import 'package:flutter/material.dart';
import 'package:med_tracker/l10n/app_localizations.dart';
import 'app_widgets.dart';
import 'formatting.dart';

/// Edit / delete overflow menu used by every list item.
class ItemMenu extends StatelessWidget {
  const ItemMenu({super.key, required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    PopupMenuItem<VoidCallback> item(
            IconData icon, String label, VoidCallback action,
            {Color? color}) =>
        PopupMenuItem(
          value: action,
          child: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 8),
              Flexible(child: Text(label)),
            ],
          ),
        );

    return PopupMenuButton<VoidCallback>(
      onSelected: (action) => action(),
      itemBuilder: (context) => [
        item(Icons.edit, localizations.edit, onEdit),
        item(Icons.delete, localizations.delete, onDelete,
            color: Theme.of(context).colorScheme.error),
      ],
    );
  }
}

/// A single logged reading. Pills wrap, so long labels never overflow.
class ReadingCard extends StatelessWidget {
  const ReadingCard({
    super.key,
    required this.color,
    required this.value,
    required this.timestamp,
    required this.onEdit,
    required this.onDelete,
    this.pills = const [],
    this.status,
    this.notes,
  });

  final Color color;
  final String value;
  final DateTime timestamp;
  final List<Widget> pills;
  final String? status;
  final String? notes;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 4, 14),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(value, style: theme.textTheme.titleLarge),
                    ...pills,
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  formatDateTime(context, timestamp),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (status != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    status!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                if (notes?.isNotEmpty ?? false) ...[
                  const SizedBox(height: 4),
                  Text(
                    notes!,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(fontStyle: FontStyle.italic),
                  ),
                ],
              ],
            ),
          ),
          ItemMenu(onEdit: onEdit, onDelete: onDelete),
        ],
      ),
    );
  }
}
