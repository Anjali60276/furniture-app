import 'package:go_router/go_router.dart';

import '../pages/home_page.dart';
import '../pages/cart_page.dart';

final GoRouter appRouter = GoRouter(
  routes: [

    GoRoute(
      path: '/',
      builder: (context, state) {
        return const HomePage();
      },
    ),

    GoRoute(
      path: '/cart',
      builder: (context, state) {
        return const CartPage();
      },
    ),

  ],
);