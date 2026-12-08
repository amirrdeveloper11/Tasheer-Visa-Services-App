import 'package:flutter/material.dart';

/// Small label showing where a fact comes from (or that it is demo-only).
class ProvenanceChip extends StatelessWidget {
  const ProvenanceChip({super.key, required this.label, this.demo = false});

  final String label;
  final bool demo;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Chip(
      avatar: Icon(
        demo ? Icons.science_outlined : Icons.verified_outlined,
        size: 16,
        color: demo ? scheme.onTertiaryContainer : scheme.onSecondaryContainer,
      ),
      label: Text(label),
      backgroundColor:
          demo ? scheme.tertiaryContainer : scheme.secondaryContainer,
      labelStyle: Theme.of(context).textTheme.labelSmall,
      visualDensity: VisualDensity.compact,
    );
  }
}
