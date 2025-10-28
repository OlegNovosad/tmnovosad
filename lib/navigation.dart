import 'package:go_router/go_router.dart';
import 'package:tmnovosad/ui/screens/auth_screen.dart';
import 'package:tmnovosad/ui/screens/home_screen.dart';
import 'package:tmnovosad/ui/screens/welcome_screen.dart';

final registered = true;

final router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: "/",
  routes: [
    GoRoute(
      path: "/",
      builder: (context, state) {
        return WelcomeScreen();
      },
    ),
    GoRoute(
      path: "/auth",
      builder: (context, state) {
        return AuthScreen();
      },
    ),
    GoRoute(
      path: "/home",
      builder: (context, state) {
        final name = state.uri.queryParameters["name"] as String;
        return HomeScreen(name: name);
      },
    ),
  ],
);
