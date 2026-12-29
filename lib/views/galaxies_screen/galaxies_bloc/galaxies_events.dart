abstract class GalaxiesEvents {}

class GalaxiesFetchData extends GalaxiesEvents {}

class GalaxiesFromLocalDatabase extends GalaxiesEvents {}

class GalaxiesLocalSearch extends GalaxiesEvents {
  String? searchText;

  GalaxiesLocalSearch(this.searchText);
}