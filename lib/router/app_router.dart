import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_go_route_and_route_transition_hero_widget_0/button_baker.dart';
import 'package:test_go_route_and_route_transition_hero_widget_0/router/named_router.dart'
    show NamedRouter;
import 'package:test_go_route_and_route_transition_hero_widget_0/screen_button_one.dart';
import 'package:test_go_route_and_route_transition_hero_widget_0/screen_button_two.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    debugLogDiagnostics: true,
    initialLocation: NamedRouter.buttonBaker,

    routes: [
      _route(NamedRouter.buttonBaker, ButtonBaker(), NamedRouter.buttonBaker),
      _route(
        NamedRouter.screenButtonOne,
        ScreenButtonOne(),
        NamedRouter.screenButtonOne,
      ),
      _route(
        NamedRouter.screenButtonTwo,
        ScreenButtonTwo(),
        NamedRouter.screenButtonTwo,
      ),
    ],
  );
  static GoRoute _route(
    String path,
    Widget screen,
    String? name, {
    FutureOr<String?> Function(BuildContext, GoRouterState)? redirect,
  }) {
    return GoRoute(
      redirect: redirect,
      path: path,
      name: name,
      builder: (context, state) => screen,
    );
  }
}
