import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/item_card.dart';
import 'search_providers.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final ctrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollCtrl.hasClients) return;
    final pos = _scrollCtrl.position;
    if (pos.pixels > pos.maxScrollExtent - 200) {
      // Only request more items when in feed mode
      ref
          .read(searchControllerProvider)
          .whenOrNull(
            data: (mode) {
              if (mode is FeedMode) {
                ref.read(searchControllerProvider.notifier).fetchNextFeed();
              }
            },
          );
    }
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchControllerProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: state.when(
          data: (mode) {
            return GestureDetector(
              // dismiss keyboard when scrolling/tapping outside
              onTap: () => FocusScope.of(context).unfocus(),
              child: CustomScrollView(
                controller: _scrollCtrl,
                slivers: [
                  // Header + search field (not inside AppBar)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Search',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 12),
                          _SearchField(
                            controller: ctrl,
                            onChanged: (q) => ref
                                .read(searchControllerProvider.notifier)
                                .search(q),
                            onSubmitted: (q) => ref
                                .read(searchControllerProvider.notifier)
                                .search(q),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Content
                  if (mode is FeedMode) ...[
                    SliverList.builder(
                      itemCount:
                          mode.page.items.length + (mode.page.hasMore ? 1 : 0),
                      itemBuilder: (c, i) {
                        if (i >= mode.page.items.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        return ItemCard(item: mode.page.items[i]);
                      },
                    ),
                  ] else if (mode is SearchMode) ...[
                    if (mode.results.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Text(
                            'No results.',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ),
                      )
                    else
                      SliverList.builder(
                        itemCount: mode.results.length,
                        itemBuilder: (c, i) =>
                            ItemCard.fromSearch(result: mode.results[i]),
                      ),
                  ] else ...[
                    const SliverToBoxAdapter(child: SizedBox.shrink()),
                  ],
                ],
              ),
            );
          },
          loading: () => const Loading(),
          error: (e, st) => ErrorRetry(
            message: e.toString(),
            onRetry: () => ref.read(searchControllerProvider.notifier).retry(),
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return TextField(
      controller: controller,
      textInputAction: TextInputAction.search,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: 'Search…',
        filled: true,
        fillColor: scheme.surfaceBright,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        prefixIcon: const Icon(Icons.search),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) => value.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: 'Clear',
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                    FocusScope.of(context).requestFocus(FocusNode());
                  },
                ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
    );
  }
}
