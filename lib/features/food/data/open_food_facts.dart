import 'dart:convert';

import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:http/http.dart' as http;

/// Read-only Open Food Facts client. OFF asks apps to identify themselves;
/// this agent is generic on purpose (no personal contact details).
/// Limits: ~10 searches/min and ~100 product reads/min per client.
class OpenFoodFacts {
  OpenFoodFacts({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const _headers = {'User-Agent': 'FuelCrew/0.1 (private friends app)'};
  static const _fields =
      'code,product_name,brands,nutriments,serving_quantity,serving_size';
  static const _timeout = Duration(seconds: 8);

  /// Products matching [query], best first. Products without energy are skipped.
  Future<List<FoodItem>> search(String query) async {
    final uri = Uri.https('search.openfoodfacts.org', '/search', {
      'q': query,
      'page_size': '20',
      'fields': _fields,
    });
    final body = await _getJson(uri);
    return [
      for (final hit in body['hits'] as List<dynamic>? ?? const [])
        ?offProductToFood(hit as Map<String, dynamic>),
    ];
  }

  /// The product for [barcode], or null if OFF does not know it.
  Future<FoodItem?> product(String barcode) async {
    final uri = Uri.https(
      'world.openfoodfacts.org',
      '/api/v2/product/$barcode.json',
      {'fields': _fields},
    );
    final body = await _getJson(uri, allowNotFound: true);
    if (body['status'] != 1 || body['product'] is! Map<String, dynamic>) {
      return null;
    }
    return offProductToFood({
      'code': barcode,
      ...body['product'] as Map<String, dynamic>,
    });
  }

  Future<Map<String, dynamic>> _getJson(
    Uri uri, {
    bool allowNotFound = false,
  }) async {
    final response = await _client
        .get(uri, headers: _headers)
        .timeout(_timeout);
    if (response.statusCode == 404 && allowNotFound) {
      return const {};
    }
    if (response.statusCode != 200) {
      throw http.ClientException('Open Food Facts ${response.statusCode}', uri);
    }
    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
  }
}

/// Converts an OFF product to a [FoodItem] (id `off:<barcode>` until it is
/// cached in `foods`). Returns null when there is no name or no energy value.
FoodItem? offProductToFood(Map<String, dynamic> product) {
  final name = (product['product_name'] as String? ?? '').trim();
  final nutriments = product['nutriments'];
  if (name.isEmpty || nutriments is! Map<String, dynamic>) {
    return null;
  }

  double? per100g(String key) {
    // Packets like instant noodles often only list "as prepared" values.
    for (final field in ['${key}_100g', '${key}_prepared_100g']) {
      if (nutriments[field] case final num value) {
        return value.toDouble();
      }
    }
    return null;
  }

  final kcal = per100g('energy-kcal') ?? _kjToKcal(per100g('energy-kj'));
  if (kcal == null || kcal < 0) {
    return null;
  }

  final code = (product['code'] as String? ?? '').trim();
  final servingGrams = switch (product['serving_quantity']) {
    final num grams => grams.toDouble(),
    final String grams => double.tryParse(grams),
    _ => null,
  };
  final servingSize = (product['serving_size'] as String? ?? '').trim();

  return FoodItem(
    id: 'off:${code.isEmpty ? name : code}',
    name: name,
    brand: _brand(product['brands']),
    subtitle: 'Packaged · Open Food Facts',
    kcalPer100g: kcal,
    proteinPer100g: per100g('proteins') ?? 0,
    carbsPer100g: per100g('carbohydrates') ?? 0,
    fatPer100g: per100g('fat') ?? 0,
    servings: [
      if (servingGrams != null && servingGrams > 0)
        ServingOption(
          label: servingSize.isEmpty ? '1 serving' : servingSize,
          grams: servingGrams,
        ),
      const ServingOption(label: '100 g', grams: 100),
    ],
    source: 'off',
    barcode: code.isEmpty ? null : code,
  );
}

double? _kjToKcal(double? kj) => kj == null ? null : kj / 4.184;

/// The search API returns brands as taxonomy tags (`['xx:Amul']`), the
/// product API as a comma-separated string (`'Amul, GCMMF'`). Take the first.
String? _brand(Object? brands) {
  final first = switch (brands) {
    final List<dynamic> list when list.isNotEmpty => list.first.toString(),
    final String text => text.split(',').first,
    _ => '',
  };
  final cleaned = first.replaceFirst(RegExp('^[a-z]{2}:'), '').trim();
  return cleaned.isEmpty ? null : cleaned;
}
