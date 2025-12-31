import 'package:flutter/material.dart';

PageRouteBuilder CustomRouteBuilder(Widget screen, RouteSettings? settings){
  return PageRouteBuilder(
    pageBuilder: (_context,animation,___){
      return screen;
    },
    settings: settings,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
  );
}