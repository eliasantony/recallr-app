import 'package:flutter/material.dart';
import 'package:recallr/core/widgets/tag_scroller.dart';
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
        // Title
        Row(
          children: [
            const Icon(Icons.restaurant_menu),
            const SizedBox(width: 8),
            Text('Recipe', style: Theme.of(context).textTheme.titleLarge),
          ],
        ),

        const SizedBox(height: 8),

        // TAGS — moved to the top
        if (model.tags.isNotEmpty) ...[
          TagScroller(tags: model.tags),
          const SizedBox(height: 12),
        ],

        // IMPORTANT INFO with icons, shown one below the other
        if (model.servings != null || model.totalTimeMinutes != null)
          Card(
            elevation: 0,
            color: Theme.of(
              context,
            ).colorScheme.surfaceVariant.withOpacity(0.4),
            child: Column(
              children: [
                if (model.servings != null)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.people_alt),
                    title: Text('${model.servings} servings'),
                  ),
                if (model.totalTimeMinutes != null)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.schedule),
                    title: Text('${model.totalTimeMinutes} min total'),
                  ),
              ],
            ),
          ),

        const SizedBox(height: 12),

        // INGREDIENTS
        Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        ...model.ingredients.map(
          (ing) => ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: Text(_emojiFor(ing), style: const TextStyle(fontSize: 20)),
            title: Text(_fmtIng(ing)),
          ),
        ),

        const SizedBox(height: 12),

        // STEPS
        Text('Steps', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 6),
        ...model.steps.map(
          (s) => ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: CircleAvatar(
              radius: 14,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
              child: Text(
                '${s.index}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            title: Text(s.instruction),
            subtitle: s.timerMinutes != null
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.timer_outlined, size: 14),
                      const SizedBox(width: 4),
                      Text('${s.timerMinutes} min'),
                    ],
                  )
                : null,
          ),
        ),

        const SizedBox(height: 12),

        // RAW JSON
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

  String _emojiFor(Ingredient i) {
    final name = i.name.toLowerCase();
    if (name.contains('egg')) return '🥚';
    if (name.contains('milk') || name.contains('cream')) return '🥛';
    if (name.contains('butter')) return '🧈';
    if (name.contains('cheese')) return '🧀';
    if (name.contains('tomato')) return '🍅';
    if (name.contains('onion')) return '🧅';
    if (name.contains('garlic')) return '🧄';
    if (name.contains('bread')) return '🍞';
    if (name.contains('rice')) return '🍚';
    if (name.contains('pasta')) return '🍝';
    if (name.contains('chicken')) return '🍗';
    if (name.contains('beef') || name.contains('steak')) return '🥩';
    if (name.contains('fish') ||
        name.contains('salmon') ||
        name.contains('tuna')) {
      return '🐟';
    }
    if (name.contains('salt')) return '🧂';
    if (name.contains('pepper') || name.contains('chili')) return '🌶️';
    if (name.contains('lemon') || name.contains('lime')) return '🍋';
    if (name.contains('apple')) return '🍎';
    if (name.contains('banana')) return '🍌';
    // Default utensil
    return '🥄';
  }
}
