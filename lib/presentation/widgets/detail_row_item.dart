import 'package:flutter/material.dart';

class DetailRowItem extends StatelessWidget {
  final String label;
  final String value;

  const DetailRowItem({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.labelMedium
                ?.copyWith(color: Theme.of(context).colorScheme.outline),
          ),
          Text(value, style: textTheme.bodyLarge),
        ],
      ),
    );
  }
}
