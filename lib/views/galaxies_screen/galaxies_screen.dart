import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:samplefluttertvapp/data/models/galaxies/galaxies_data_model.dart';
import 'package:samplefluttertvapp/utils/alerts_dialog/alerts_dialog.dart';
import 'package:samplefluttertvapp/views/galaxies_screen/galaxies_bloc/galaxies_bloc.dart';
import 'package:samplefluttertvapp/views/galaxies_screen/galaxies_bloc/galaxies_events.dart';
import 'package:samplefluttertvapp/views/galaxies_screen/galaxies_bloc/galaxies_states.dart';
import 'package:samplefluttertvapp/views/ship_details_screen/galaxy_details_screen.dart';

class GalaxiesScreen extends StatefulWidget {
  const GalaxiesScreen({super.key});

  @override
  State<GalaxiesScreen> createState() => _GalaxiesScreenState();
}

class _GalaxiesScreenState extends State<GalaxiesScreen> {
  void _init(BuildContext context) {
    context.read<GalaxiesBloc>().add(GalaxiesFetchData());
    context.read<GalaxiesBloc>().add(GalaxiesFromLocalDatabase());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          title: const Text(
            "Galaxies List",
            style: TextStyle(
              fontSize: 21,
            ),
          ),
        ),
        body: BlocProvider(
          create: (_) => GalaxiesBloc(),
          child: BlocConsumer<GalaxiesBloc, GalaxiesStates>(
            listener: (context, state) {
              if (state.galaxiesStatus == GalaxiesStatus.error) {
                AlertsDialog.showAlertDialog(state.error ?? "", context);
              }
            },
            builder: (context, state) {
              return _states(state, context);
            },
          ),
        ),
      ),
    );
  }

  Widget _states(GalaxiesStates state, BuildContext context) {
    if (state.galaxiesStatus == GalaxiesStatus.initial) {
      _init(context);
    } else if (state.galaxiesStatus == GalaxiesStatus.loaded) {
      return _mainView(state, context);
    } else if (state.galaxiesStatus == GalaxiesStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    return _mainView(state, context);
  }

  Widget _mainView(GalaxiesStates state, BuildContext context) {
    return _listOfGalaxies(state.galaxiesDataModelList);
  }

  Widget _listOfGalaxies(List<GalaxiesDataModel> galaxiesDataModelList) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: galaxiesDataModelList.length,
          itemBuilder: (context, index) {
            GalaxiesDataModel galaxiesDataModel = galaxiesDataModelList[index];
            return Container(
              height: 250,
              width: double.infinity,
              margin: EdgeInsets.all(5),
              child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: galaxiesDataModel.galaxiesInnerDataModel.length,
                  itemBuilder: (context, index) {
                    GalaxiesInnerDataModel galaxiesInnerDataModel =
                    galaxiesDataModel.galaxiesInnerDataModel[index];
                    return _cardView(galaxiesInnerDataModel);
                  }),
            );
          }),
    );
  }

  Widget _cardView(GalaxiesInnerDataModel galaxiesInnerDataModel) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => GalaxyDetailsScreen(
                galaxyId: galaxiesInnerDataModel.galaxiesEntity.id ?? -1,
              )),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(15),
        height: 200,
        width: 300,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          color: Colors.grey,
          elevation: 9,
          child: Column(
            children: [
              const SizedBox(
                height: 5,
              ),
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(15)),
                child: CachedNetworkImage(
                  imageUrl: galaxiesInnerDataModel.galaxiesEntity.image ?? "",
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) =>
                  const CircularProgressIndicator(),
                  errorWidget: (context, url, error) => const Icon(Icons.image),
                  height: 150,
                  width: 150,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                width: 200,
                child: Text(
                  galaxiesInnerDataModel.galaxiesEntity.name ?? "",
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                  ),
                ),
              ),
              SizedBox(
                width: 200,
                child: Text(
                  galaxiesInnerDataModel.galaxiesEntity.galaxyType ?? "",
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}