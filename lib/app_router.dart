import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:f1_app/constants/strings.dart';
import 'package:f1_app/data/models/driver.dart'; // Import this
import 'package:f1_app/data/repositories/drivers_repository.dart';
import 'package:f1_app/data/services/drivers_service.dart';
import 'package:f1_app/logic/cubit/drivers_cubit.dart';
import 'package:f1_app/presentation/screens/home_screen.dart';
// Recommend renaming this file to driver_details_screen.dart
import 'package:f1_app/presentation/screens/character_details_screen.dart';

class AppRouter {
  late DriversRepository driversRepository;
  late DriversCubit driversCubit;

  AppRouter() {
    driversRepository = DriversRepository(driversService: DriversService());
    driversCubit = DriversCubit(driversRepository);
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value:
                driversCubit, // Use .value since the instance is created in AppRouter
            child: const HomeScreen(),
          ),
        );

      case characterDetailsScreen:
        // Extract the driver object passed from HomeScreen
        final driver = settings.arguments as Driver;
        return MaterialPageRoute(
          builder: (_) => CharacterDetailsScreen(driver: driver),
        );

      default:
        return null;
    }
  }
}
