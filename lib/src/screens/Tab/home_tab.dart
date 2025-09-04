import 'package:contribuable/src/core/app_color.dart';
import 'package:contribuable/src/data/zone_data.dart';
import 'package:contribuable/src/models/zone_model.dart';
import 'package:contribuable/src/widgets/Home/hero_section.dart';
import 'package:contribuable/src/widgets/Zones/zone_card.dart';
import 'package:contribuable/src/widgets/Zones/zone_header.dart';
import 'package:contribuable/src/widgets/common/search_bar_widget.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String _searchQuery = '';
  List<ZoneStats> _filteredZones = [];

  @override
  void initState() {
    super.initState();
    _filteredZones = ZonesData.getZoneStats();
  }

  /// 🔎 Filtrer les zones par nom ou prix
  void _filterZones(String query) {
    setState(() {
      _searchQuery = query;
      final allZones = ZonesData.getZoneStats();

      if (query.isEmpty) {
        _filteredZones = allZones;
        return;
      }

      final prixRecherche = double.tryParse(query);

      _filteredZones = allZones.where((zone) {
        if (prixRecherche != null) {
          // Recherche uniquement par prix
          return zone.prixPlaces.any((prix) => prix == prixRecherche);
        } else {
          // Recherche uniquement par nom
          return zone.nomZone.toLowerCase().contains(query.toLowerCase());
        }
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final accentColors = [
      Colors.blue,
      Colors.redAccent,
      Colors.purple,
    ];

    return Scaffold(
      backgroundColor: AppColors.getBackground(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Section Hero + Barre recherche
            Stack(
              clipBehavior: Clip.none,
              children: [
                const HeroSection(),
                Positioned(
                  bottom: -30,
                  left: 16,
                  right: 16,
                  child: SearchBarWidget(
                    placeholder: 'Rechercher une zone ou un prix...',
                    onChanged: _filterZones,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50.0),
            const ZoneHeader(),

            // Résultats recherche
            if (_searchQuery.isNotEmpty)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  '${_filteredZones.length} zone(s) trouvée(s) pour "$_searchQuery"',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),

            // Liste zones + prix
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: _filteredZones.isEmpty
                  ? _buildEmptyState()
                  : Column(
                      children: _filteredZones.asMap().entries.expand((entry) {
                        int index = entry.key;
                        var zone = entry.value;

                        // 🔹 Crée une carte pour chaque prix d’une zone
                        return zone.prixPlaces.map((prix) {
                          return ZoneCard(
                            sector: zone.nomZone,
                            occupied: zone.placesDisponibles,
                            total: zone.placesTotales,
                            price: "$prix Ar",
                            accentColor:
                                accentColors[index % accentColors.length],
                          );
                        }).toList();
                      }).toList(),
                    ),
            ),

            const SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }

  /// 🔹 Widget affiché si aucun résultat trouvé
  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun résultat trouvé',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Essayez avec un autre terme de recherche',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
