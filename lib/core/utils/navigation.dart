import 'package:flutter/material.dart';
import 'router_utils.dart';

void navigateTo(BuildContext context,Widget destination, {RouteSettings? settings}) {
  Navigator.of(context).push(
    CustomRouteBuilder(destination, settings)
  );
}

void navigateReplacement(BuildContext context,Widget destination, {RouteSettings? settings}) {
  Navigator.of(context).pushReplacement(
      CustomRouteBuilder(destination, settings)
  );
}