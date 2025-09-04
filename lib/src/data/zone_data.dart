import 'package:contribuable/src/models/zone_model.dart';

class ZonesData {
  static List<ZoneStats> getZoneStats() {
    return [
      ZoneStats(
        nomZone: "Zone A",
        placesDisponibles: 25,
        placesTotales: 50,
        prixPlaces: [500.0, 1000.0, 1500.0],
        boxDisponibles: {
          500.0: [1, 2, 3, 4, 5],
          1000.0: [6, 7, 8, 9],
          1500.0: [10, 11],
        },
      ),
      ZoneStats(
        nomZone: "Zone B",
        placesDisponibles: 10,
        placesTotales: 40,
        prixPlaces: [500.0,750.0, 1200.0, 1800.0],
        boxDisponibles: {
          500.0: [1, 2, 3, 4, 5],
          750.0: [1, 2, 3],
          1200.0: [4, 5],
          1800.0: [6],
        },
      ),
    ];
  }
}
