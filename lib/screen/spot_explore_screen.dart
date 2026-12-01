import 'package:flutter/material.dart';
import '../data/spot_catalog.dart';
import '../models/spot_model.dart';
import '../widgets/spot_tile.dart';

class SpotExploreScreen extends StatefulWidget {
  const SpotExploreScreen({super.key});

  @override
  State<SpotExploreScreen> createState() => _SpotExploreScreenState();
}

class _SpotExploreScreenState extends State<SpotExploreScreen> {
  final List<SpotModel> _spots = catalogSpots;
  final List<String> _types = const ['Semua', 'Alam', 'Bahari', 'Kuliner & Budaya'];

  String _activeType = 'Semua';
  String _query = '';
  bool _savedOnly = false;
  bool _sortLowToHigh = true;

  List<SpotModel> get _visibleSpots {
    final filtered = _spots.where((spot) {
      final matchesType = _activeType == 'Semua' || spot.type == _activeType;
      final matchesSaved = !_savedOnly || spot.isSaved;
      final term = _query.trim().toLowerCase();
      final matchesQuery = term.isEmpty ||
          spot.title.toLowerCase().contains(term) ||
          spot.city.toLowerCase().contains(term) ||
          spot.type.toLowerCase().contains(term) ||
          spot.note.toLowerCase().contains(term);
      return matchesType && matchesSaved && matchesQuery;
    }).toList();

    filtered.sort((a, b) => _sortLowToHigh
        ? a.ticketPrice.compareTo(b.ticketPrice)
        : b.ticketPrice.compareTo(a.ticketPrice));
    return filtered;
  }

  void _toggleSaved(String id) {
    setState(() {
      final idx = _spots.indexWhere((s) => s.id == id);
      if (idx != -1) {
        _spots[idx].isSaved = !_spots[idx].isSaved;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = _visibleSpots;
    final savedCount = _spots.where((s) => s.isSaved).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -18,
                      bottom: -18,
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFEA580C).withValues(alpha: 0.25),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'RuteLokal',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Eksplor spot wisata, kuliner & rute favorit.',
                                  style: TextStyle(
                                    color: Color(0xFFCBD5E1),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEA580C),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.bookmark_rounded, color: Colors.white, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  '$savedCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFCBD5E1)),
                      ),
                      child: TextField(
                        onChanged: (val) => setState(() => _query = val),
                        decoration: const InputDecoration(
                          hintText: 'Cari spot atau daerah...',
                          prefixIcon: Icon(Icons.search_rounded, color: Color(0xFFEA580C)),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => _savedOnly = !_savedOnly),
                    child: Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: _savedOnly ? const Color(0xFFEA580C) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _savedOnly ? const Color(0xFFEA580C) : const Color(0xFFCBD5E1),
                        ),
                      ),
                      child: Icon(
                        Icons.bookmark_rounded,
                        color: _savedOnly ? Colors.white : const Color(0xFF475569),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _types.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final type = _types[index];
                    final selected = _activeType == type;
                    return ChoiceChip(
                      label: Text(type),
                      selected: selected,
                      selectedColor: const Color(0xFFEA580C),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : const Color(0xFF334155),
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() => _activeType = type),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${list.length} spot tersedia',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() => _sortLowToHigh = !_sortLowToHigh),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.sort_rounded, size: 15, color: Color(0xFFEA580C)),
                        const SizedBox(width: 4),
                        Text(
                          _sortLowToHigh ? 'Harga: Rendah-Tinggi' : 'Harga: Tinggi-Rendah',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: list.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.map_outlined, size: 42, color: Color(0xFF94A3B8)),
                            SizedBox(height: 8),
                            Text(
                              'Belum ada spot yang cocok',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final spot = list[index];
                          return SpotTile(
                            spot: spot,
                            onToggleSave: () => _toggleSaved(spot.id),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}