import 'package:hive_flutter/hive_flutter.dart';
import '../models/viewed_coin_model.dart';

/// Service for managing local storage using Hive
class LocalStorageService {
  static const String _boxName = 'viewed_coins';
  static Box? _box;
  static bool _initialized = false;

  /// Initializes Hive and opens the box
  Future<void> init() async {
    if (_initialized && _box != null && _box!.isOpen) return;
    await Hive.initFlutter();
    _box = await Hive.openBox(_boxName);
    _initialized = true;
  }

  /// Adds a viewed coin to storage
  Future<void> addViewedCoin(ViewedCoinModel coin) async {
    if (_box == null) await init();
    final coins = getViewedCoins();
    // Remove duplicate if exists (same coin viewed again)
    coins.removeWhere((c) => c.id == coin.id);
    coins.add(coin);
    await _box!.put('coins', coins.map((c) => c.toJson()).toList());
  }

  /// Gets all viewed coins
  List<ViewedCoinModel> getViewedCoins() {
    if (_box == null) return [];
    final raw = _box!.get('coins');
    if (raw == null || raw is! List) return [];
    try {
      return raw
          .map((json) => ViewedCoinModel.fromJson(
                Map<String, dynamic>.from(json as Map),
              ))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Gets the last N viewed coins
  List<ViewedCoinModel> getLastViewedCoins(int count) {
    final allCoins = getViewedCoins();
    allCoins.sort((a, b) => b.viewedAt.compareTo(a.viewedAt));
    return allCoins.take(count).toList();
  }

  /// Clears all viewed coins
  Future<void> clearViewedCoins() async {
    if (_box == null) await init();
    await _box!.delete('coins');
  }

  /// Gets the count of viewed coins
  int getViewedCoinsCount() {
    return getViewedCoins().length;
  }
}

