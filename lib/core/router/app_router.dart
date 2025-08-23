import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/home_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/collections/collections_screen.dart';
import '../../features/collections/collection_detail_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/items/item_detail_screen.dart';
import '../../features/ingest/add_content_screen.dart';
import '../widgets/app_scaffold.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            pageBuilder: (c, s) => const NoTransitionPage(child: HomeScreen()),
          ),
          GoRoute(
            path: '/search',
            name: 'search',
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: SearchScreen()),
          ),
          GoRoute(
            path: '/collections',
            name: 'collections',
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: CollectionsScreen()),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: ProfileScreen()),
          ),
        ],
      ),
      GoRoute(
        path: '/items/:id',
        name: 'itemDetail',
        builder: (context, state) =>
            ItemDetailScreen(itemId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/collections/:id',
        name: 'collectionDetail',
        builder: (context, state) =>
            CollectionDetailScreen(collectionId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/add',
        name: 'add',
        builder: (context, state) => const AddContentScreen(),
      ),
    ],
  );
});
