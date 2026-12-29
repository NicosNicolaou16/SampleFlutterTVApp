import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:samplefluttertvapp/data/models/galaxy_details/galaxy_details_data_model.dart';
import 'package:samplefluttertvapp/utils/alerts_dialog/alerts_dialog.dart';
import 'package:samplefluttertvapp/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_bloc.dart';
import 'package:samplefluttertvapp/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_events.dart';
import 'package:samplefluttertvapp/views/galaxy_details_screen/galaxy_details_bloc/galaxy_details_states.dart';

class GalaxyDetailsScreen extends StatefulWidget {
  final int galaxyId;

  const GalaxyDetailsScreen({super.key, required this.galaxyId});

  @override
  State<GalaxyDetailsScreen> createState() => _GalaxyDetailsScreenState();
}

class _GalaxyDetailsScreenState extends State<GalaxyDetailsScreen> {
  void _init(BuildContext context) {
    context
        .read<GalaxyDetailsBloc>()
        .add(GalaxyDetailsLocalQuery(widget.galaxyId));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          elevation: 0,
          title: const Text(
            "Details Screen",
            style: TextStyle(
              fontSize: 21,
            ),
          ),
        ),
        body: BlocProvider(
          create: (_) => GalaxyDetailsBloc(),
          child: BlocConsumer<GalaxyDetailsBloc, GalaxyDetailsStates>(
            listener: (context, state) {
              if (state.galaxyDetailsStatus == GalaxyDetailsStatus.error) {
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

  Widget _states(GalaxyDetailsStates state, BuildContext context) {
    if (state.galaxyDetailsStatus == GalaxyDetailsStatus.initial) {
      _init(context);
    } else if (state.galaxyDetailsStatus == GalaxyDetailsStatus.loaded) {
      return _mainView(state, context);
    } else if (state.galaxyDetailsStatus == GalaxyDetailsStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    return _mainView(state, context);
  }

  Widget _mainView(GalaxyDetailsStates state, BuildContext context) {
    return ListView.builder(
        itemCount: state.galaxyDetailsDataModelList.length,
        itemBuilder: (context, index) {
          GalaxyDetailsDataModel galaxyDetailsDataModel =
          state.galaxyDetailsDataModelList[index];
          if (galaxyDetailsDataModel.galaxyDetailsViewType ==
              GalaxyDetailsViewType.photoViewType) {
            return _imageView(galaxyDetailsDataModel);
          } else {
            return _infoView(galaxyDetailsDataModel);
          }
        });
  }

  Widget _imageView(GalaxyDetailsDataModel galaxyDetailsDataModel) {
    return CachedNetworkImage(
      imageUrl: galaxyDetailsDataModel.galaxiesEntity.image ?? "",
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: imageProvider,
            fit: BoxFit.cover,
          ),
        ),
      ),
      placeholder: (context, url) => const CircularProgressIndicator(),
      errorWidget: (context, url, error) => const Icon(Icons.image),
      height: 300,
      width: 50,
    );
  }

  Widget _infoView(GalaxyDetailsDataModel galaxyDetailsDataModel) {
    return Center(
      child: Column(
        children: [
          Text(
            galaxyDetailsDataModel.galaxiesEntity.name ?? "",
            style: const TextStyle(
              color: Colors.black,
              fontSize: 17,
            ),
          ),
          Text(
            galaxyDetailsDataModel.galaxiesEntity.galaxyType ?? "",
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}