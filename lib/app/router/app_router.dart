import 'package:go_router/go_router.dart';
import '../../features/user/presentation/pages/user_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const UserPage(),
      ),
    ],
  );
}