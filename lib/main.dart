import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screen_a.dart';
import 'screen_b.dart';
import 'screen_c.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter _router = GoRouter(
      routes: [
        GoRoute(path: '/', redirect: (_, __) => '/a'),
        GoRoute(path: '/a', builder: (context, state) => const ScreenA()),
        GoRoute(
          path: '/b',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            return ScreenB(
              phrase: extra?['phrase'] as String?,
              hashtags: extra?['hashtags'] as String?,
            );
          },
        ),
        GoRoute(path: '/c', builder: (context, state) => const ScreenC()),
      ],
    );

    return MaterialApp.router(routerConfig: _router);
  }
}
