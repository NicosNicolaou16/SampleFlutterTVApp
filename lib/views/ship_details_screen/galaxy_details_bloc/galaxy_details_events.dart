abstract class GalaxyDetailsEvents {}

class GalaxyDetailsLocalQuery extends GalaxyDetailsEvents {
  final int galaxyId;

  GalaxyDetailsLocalQuery(this.galaxyId);
}