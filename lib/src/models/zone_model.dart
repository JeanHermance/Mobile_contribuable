class ZoneStats {
  final String nomZone;
  final int placesDisponibles;
  final int placesTotales;
  final List<double> prixPlaces;
  final Map<double, List<int>> boxDisponibles; 
  ZoneStats({
    required this.nomZone,
    required this.placesDisponibles,
    required this.placesTotales,
    required this.prixPlaces,
    required this.boxDisponibles,
  });
}
