import 'package:flutter/material.dart';

class TagScroller extends StatelessWidget {
  final Iterable<String> tags;
  final EdgeInsets padding;
  const TagScroller({
    super.key,
    required this.tags,
    this.padding = const EdgeInsets.symmetric(horizontal: 0),
  });

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: padding,
        scrollDirection: Axis.horizontal,
        itemBuilder: (c, i) => Chip(
          label: Text(tags.elementAt(i)),
          backgroundColor: WidgetStateProperty.all(
            Theme.of(context).colorScheme.surfaceBright,
          ).resolve(WidgetState.values.toSet()),
        ),
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: tags.length,
      ),
    );
  }
}
