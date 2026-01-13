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
      _route(
        NamedRouter.buttonBaker,
        ButtonBaker(),
        NamedRouter.buttonBaker,
        pageBuilder: (context, state) => buildBottomSheetPage(
          state: state,
          child: ButtonBaker(),
          childBack: ButtonBaker(),
        ),
      ),
      _route(
        NamedRouter.screenButtonOne,
        ScreenButtonOne(),
        NamedRouter.screenButtonOne,
        pageBuilder: (context, state) => buildBottomSheetPage(
          state: state,
          child: ScreenButtonOne(),
          childBack: ButtonBaker(),
        ),
      ),
      _route(
        NamedRouter.screenButtonTwo,
        ScreenButtonTwo(),
        NamedRouter.screenButtonTwo,
        pageBuilder: (context, state) => buildBottomSheetPage(
          state: state,
          child: ScreenButtonTwo(),
          childBack: ButtonBaker(),
        ),
      ),
    ],
  );
  static GoRoute _route(
    String path,
    Widget screen,
    String? name, {
    FutureOr<String?> Function(BuildContext, GoRouterState)? redirect,
    Page<dynamic> Function(BuildContext, GoRouterState)? pageBuilder,
  }) {
    return GoRoute(
      pageBuilder: pageBuilder,
      redirect: redirect,
      path: path,
      name: name,
      builder: (context, state) => screen,
    );
  }

  static CustomTransitionPage buildBottomSheetPage({
    required Widget child, // الصفحة الجديدة
    required Widget childBack, // الصفحة القديمة
    required GoRouterState state,
  }) {
    return CustomTransitionPage(
      key: state.pageKey,

      // مدة حركة الدخول
      transitionDuration: const Duration(milliseconds: 300),

      // مدة حركة الرجوع
      reverseTransitionDuration: const Duration(milliseconds: 300),

      child: child,

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // حركة دخول الصفحة الجديدة من أسفل
        final enterSlide = Tween(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));

        // حركة خروج الصفحة القديمة لفوق شوية
        final exitSlide = Tween(
          begin: Offset.zero,
          end: const Offset(0, -0.15),
        ).chain(CurveTween(curve: Curves.easeInOut));

        // شفافية الصفحة الجديدة
        final fadeIn = Tween(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut));

        // تعتيم خفيف للخلفية
        final fadeBack = Tween(
          begin: 1.0,
          end: 0.85,
        ).chain(CurveTween(curve: Curves.easeOut));

        return Stack(
          children: [
            // الصفحة القديمة (الخلفية)
            SlideTransition(
              position: secondaryAnimation.drive(exitSlide),
              child: FadeTransition(
                opacity: secondaryAnimation.drive(fadeBack),
                child: childBack,
              ),
            ),

            // الصفحة الجديدة (Bottom Sheet)
            SlideTransition(
              position: animation.drive(enterSlide),
              child: FadeTransition(
                opacity: animation.drive(fadeIn),
                child: child,
              ),
            ),
          ],
        );
      },
    );
  }
}
