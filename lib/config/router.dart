import 'package:go_router/go_router.dart';
import 'package:movie_demo_app/presentation/explore/pages/explore_list.dart';
import 'package:movie_demo_app/presentation/home/pages/movie_detail.dart';
import 'package:movie_demo_app/presentation/home/pages/movie_list.dart';
import 'package:movie_demo_app/presentation/navigation_bar.dart';
import 'package:movie_demo_app/presentation/profile/pages/profile.dart';
import 'package:movie_demo_app/presentation/spash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigation) {
        return BottomNavigationBar(navigation: navigation);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(path: "/home", builder: (context, state) => const MovieList()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: "/explore",
              builder: (context, state) => const ExploreList(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: "/profile", builder: (context, state) => Profile()),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/movie/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return MovieDetail(movieId: id);
      },
    ),
  ],
);
