import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';
import 'route_guards.dart';

/// The global router configuration using go_router.
final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  redirect: authGuard,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) =>
          const Scaffold(body: Center(child: Text('Splash Screen'))),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) =>
          const Scaffold(body: Center(child: Text('Login Screen'))),
    ),
    GoRoute(
      path: RouteNames.home,
      builder: (context, state) =>
          const Scaffold(body: Center(child: Text('Home Screen'))),
    ),
  ],
  errorBuilder: (context, state) =>
      const Scaffold(body: Center(child: Text('404 Not Found'))),
);
