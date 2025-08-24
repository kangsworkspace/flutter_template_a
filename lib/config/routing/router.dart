import 'package:flutter_template_a/config/routing/routes.dart';
import 'package:flutter_template_a/ui/common/main_scaffold.dart';
import 'package:flutter_template_a/ui/home/view/home_screen_main.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  initialLocation: Routes.home,
  routes: <RouteBase>[
    ShellRoute(
      builder: (context, state, child) {
        return MainScaffold(child: child);
      },
      routes: [
        GoRoute(
          path: Routes.home,
          builder: (context, state) => const HomeScreenMain(),
        ),
        GoRoute(
          path: Routes.sub1,
          builder: (context, state) => const HomeScreenMain(),
        ),
        GoRoute(
          path: Routes.sub2,
          builder: (context, state) => const HomeScreenMain(),
        ),
        GoRoute(
          path: Routes.sub3,
          builder: (context, state) => const HomeScreenMain(),
        ),
        GoRoute(
          path: Routes.sub4,
          builder: (context, state) => const HomeScreenMain(),
        ),
      ],
    ),
  ],
);