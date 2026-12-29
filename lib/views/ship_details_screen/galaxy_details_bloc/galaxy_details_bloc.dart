import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:samplefluttertvapp/data/models/galaxy_details/galaxy_details_data_model.dart';
import 'package:samplefluttertvapp/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_events.dart';
import 'package:samplefluttertvapp/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_states.dart';

class GalaxyDetailsBloc extends Bloc<GalaxyDetailsEvents, GalaxyDetailsStates> {
  GalaxyDetailsBloc() : super(GalaxyDetailsStates()) {
    on<GalaxyDetailsLocalQuery>(_onGalaxyDetailsLocalQuery);
  }

  Future<void> _onGalaxyDetailsLocalQuery(
      GalaxyDetailsLocalQuery event,
      Emitter<GalaxyDetailsStates> emit,
      ) async {
    if (event.galaxyId != -1) {
      emit(state.copyWith(
          galaxyDetailsStatus: GalaxyDetailsStatus.loaded,
          galaxyDetailsDataModelList:
          await GalaxyDetailsDataModel.createGalaxyDetailsDataModel(
              event.galaxyId)));
    } else {
      emit(state.copyWith(
        galaxyDetailsStatus: GalaxyDetailsStatus.error,
      ));
    }
  }
}