import 'package:shared_preferences/shared_preferences.dart';

class RecentSurasService {
  static const String _storageKey = 'recent_sura_indices';
  static const int _maxRecentSuras = 5;

  static Future<List<int>> getRecentSuras() async {
    final preferences = await SharedPreferences.getInstance();
    final savedIndices = preferences.getStringList(_storageKey) ?? <String>[];

    return savedIndices
        .map(int.tryParse)
        .whereType<int>()
        .where((index) => index >= 0 && index < 114)
        .toSet()
        .take(_maxRecentSuras)
        .toList();
  }

  static Future<void> addRecentSura(int suraIndex) async {
    if (suraIndex < 0 || suraIndex >= 114) return;

    final preferences = await SharedPreferences.getInstance();
    final recentSuras = await getRecentSuras();
    recentSuras
      ..remove(suraIndex)
      ..insert(0, suraIndex);

    await preferences.setStringList(
      _storageKey,
      recentSuras.take(_maxRecentSuras).map((index) => '$index').toList(),
    );
  }
}
