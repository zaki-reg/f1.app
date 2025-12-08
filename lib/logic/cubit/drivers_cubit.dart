import 'package:f1_app/data/models/driver.dart';
import 'package:f1_app/data/repositories/drivers_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'drivers_state.dart';

class DriversCubit extends Cubit<DriversState> {
  final DriversRepository driversRepository;

  DriversCubit(this.driversRepository) : super(DriversInitial());

  Future<void> getAllDrivers() async {
    // 1. Emit loading state first
    emit(DriversLoading());

    try {
      final drivers = await driversRepository.getAllDrivers();

      // OpenF1 'latest' might return duplicates (e.g. from multiple practice sessions if not filtered).
      // This simple logic removes duplicates based on driver number.
      final uniqueDrivers = <int, Driver>{};
      for (var d in drivers) {
        uniqueDrivers[d.driverNumber] = d;
      }

      emit(DriversLoaded(uniqueDrivers.values.toList()));
    } catch (e) {
      emit(DriversError(error: 'Failed to load drivers: $e'));
    }
  }
}
