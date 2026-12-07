import 'package:flutter/material.dart';
import 'package:flutter_case/data/screens/favourite_products_screen.dart';
import 'package:flutter_case/data/screens/products_screen.dart';
import 'package:flutter_case/data/screens/splash_screen.dart';
import 'package:go_router/go_router.dart';

class PageRouter {
  GoRouter? _router;
  final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
    debugLabel: "rootNav",
  );

  GoRouter? get routerConfig => _router;
  GlobalKey<NavigatorState> get rootNavigatorKey => _rootNavigatorKey;

  void makeRoute({required String initialLocation}) {
    _router = GoRouter(
      initialLocation: initialLocation,
      navigatorKey: _rootNavigatorKey,
      routes: [
        GoRoute(
          path: "/splash",
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: SplashScreen()),
        ),
        GoRoute(
          path: "/products",
          builder: (context, state) => const ProductsScreen(),
        ),
        GoRoute(
          path: "/favourites",
          builder: (context, state) => const FavouriteProductsScreen(),
        ),
      ],
    );
  }
}
