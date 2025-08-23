import 'package:flutter/material.dart';
import 'dart:convert';
import '../../data/models/recipe.dart';

class RecipeSection extends StatelessWidget {
  final Map<String, dynamic> rawRecipe;
  const RecipeSection({super.key, required this.rawRecipe});

  @override
  Widget build(BuildContext context) {
    final model = RecipeModel.fromJson(rawRecipe);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 32),
        Row(
          children: [
            const Icon(Icons.restaurant_menu),
            const SizedBox(width: 8),
            Text('Recipe', style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 8),
        if (model.servings != null || model.totalTimeMinutes != null)
          Wrap(
            spacing: 12,
            children: [
              if (model.servings != null)
                Chip(label: Text('Servings: ${model.servings}')),
              if (model.totalTimeMinutes != null)
                Chip(label: Text('Time: ${model.totalTimeMinutes} min')),
            ],
          ),
        const SizedBox(height: 12),
        Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        ...model.ingredients.map((ing) => Text('• ${_fmtIng(ing)}')),
        const SizedBox(height: 12),
        Text('Steps', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        ...model.steps.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              '${s.index}. ${s.instruction}${s.timerMinutes != null ? ' (${s.timerMinutes} min)' : ''}',
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (model.tags.isNotEmpty)
          Wrap(
            spacing: 8,
            children: model.tags.map((t) => Chip(label: Text(t))).toList(),
          ),
        const SizedBox(height: 12),
        ExpansionTile(
          title: const Text('Raw JSON'),
          children: [
            SelectableText(
              const JsonEncoder.withIndent('  ').convert(rawRecipe),
            ),
          ],
        ),
      ],
    );
  }

  String _fmtIng(Ingredient i) {
    final q = i.quantity != null
        ? (i.quantity! % 1 == 0
              ? i.quantity!.toStringAsFixed(0)
              : i.quantity!.toString())
        : '';
    final u = i.unit ?? '';
    final n = i.name;
    final note = (i.notes ?? '').isNotEmpty ? ' (${i.notes})' : '';
    return '${[q, u, n].where((e) => e.isNotEmpty).join(' ')}$note';
  }
}
