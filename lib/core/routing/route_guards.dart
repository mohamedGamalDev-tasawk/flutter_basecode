import 'package:flutter/material.dart';
import 'dart:async';
import 'package:go_router/go_router.dart';
import '../di/injection_container.dart';
import '../services/auth/firebase_auth_service.dart';
import 'route_names.dart';

/// Contains logic to redirect users based on auth state.
FutureOr<String?> authGuard(BuildContext context, GoRouterState state) {
  final authService = getIt<FirebaseAuthService>();
  final isLoggedIn = authService.currentUser != null;

  final isGoingToLogin = state.matchedLocation == RouteNames.login;
  final isGoingToSplash = state.matchedLocation == RouteNames.splash;

  if (!isLoggedIn && !isGoingToLogin && !isGoingToSplash) {
    return RouteNames.login;
  }

  if (isLoggedIn && isGoingToLogin) {
    return RouteNames.home;
  }

  return null;
}
