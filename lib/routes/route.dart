import 'package:flutter/material.dart';
import 'package:garibook_test_app/modules/home/view/home_view.dart';
import 'package:garibook_test_app/modules/home/view/saved_location_view.dart';
import 'package:garibook_test_app/modules/map/view/map_view.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes:[
    GoRoute(
      path: '/',
      name: 'home',
      builder: (BuildContext context, GoRouterState state){
        return const HomeView();
      },
      routes:[
        GoRoute(
          path: 'map_screen',
          name: 'map_screen',
          builder: (BuildContext context, GoRouterState state){
            return const MapView();
          }
        ),
        GoRoute(
  path: '/locations',
  name: 'saved_locations',
  builder: (context, state) => const SavedLocationsView(),
),
      ]
    )
  ]
);