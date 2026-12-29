import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:samplefluttertvapp/data/database/entities/galaxies_entity.dart';
import 'package:samplefluttertvapp/data/models/galaxies/galaxies_data_model.dart';
import 'package:samplefluttertvapp/data/repositories/galaxies_repository.dart';
import 'package:samplefluttertvapp/views/galaxies_screen/galaxies_bloc/galaxies_events.dart';
import 'package:samplefluttertvapp/views/galaxies_screen/galaxies_bloc/galaxies_states.dart';

class GalaxiesBloc extends Bloc<GalaxiesEvents, GalaxiesStates> {
  final GalaxiesRepository _galaxiesRepository = GalaxiesRepository();

  GalaxiesBloc() : super(GalaxiesStates()) {
    on<GalaxiesFetchData>(_onGalaxiesFetched);
    on<GalaxiesFromLocalDatabase>(_galaxiesFromLocalDatabase);
    on<GalaxiesLocalSearch>(_onGalaxiesLocalSearch);
  }

  Future<void> _onGalaxiesFetched(
      GalaxiesFetchData event,
      Emitter<GalaxiesStates> emit,
      ) async {
    emit(state.copyWith(galaxiesStatus: GalaxiesStatus.loading));
    await _galaxiesRepository.requestAndSaveDataLocal().then((value) async {
      List<GalaxiesDataModel> galaxiesDataModelList =
      await GalaxiesDataModel.createGalaxiesDataModel(value);
      emit(state.copyWith(
          galaxiesStatus: GalaxiesStatus.loaded,
          galaxiesDataModelList: galaxiesDataModelList));
    }).catchError((err) async {
      emit(state.copyWith(
        error: "Something went wrong",
        statusCode: -1,
        galaxiesStatus: GalaxiesStatus.error,
      ));
    });
  }

  Future<void> _galaxiesFromLocalDatabase(
      GalaxiesFromLocalDatabase event,
      Emitter<GalaxiesStates> emit,
      ) async {
    emit(state.copyWith(galaxiesStatus: GalaxiesStatus.loading));
    List<GalaxiesEntity> galaxiesEntityList =
    await GalaxiesEntity.getAllGalaxies();
    List<GalaxiesDataModel> galaxiesDataModelList =
    await GalaxiesDataModel.createGalaxiesDataModel(galaxiesEntityList);
    emit(state.copyWith(
        galaxiesStatus: GalaxiesStatus.loaded,
        galaxiesDataModelList: galaxiesDataModelList));
  }

  Future<void> _onGalaxiesLocalSearch(
      GalaxiesLocalSearch event,
      Emitter<GalaxiesStates> emit,
      ) async {
    List<GalaxiesEntity> galaxiesEntityList =
    await GalaxiesEntity.getGalaxiesByName(event.searchText ?? "");
    List<GalaxiesDataModel>? galaxiesDataModelList =
    await GalaxiesDataModel.createGalaxiesDataModel(galaxiesEntityList);
    emit(state.copyWith(
        galaxiesStatus: GalaxiesStatus.loaded,
        galaxiesDataModelList: galaxiesDataModelList));
  }
}