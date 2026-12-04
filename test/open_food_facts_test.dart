import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/features/food/data/open_food_facts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  group('offProductToFood', () {
    test('search hit: brand tags, kcal and serving (Amul Malai Paneer)', () {
      final food = offProductToFood({
        'code': '8901262180016',
        'product_name': 'Malai Paneer',
        'brands': ['xx:Amul'],
        'nutriments': {
          'energy-kcal_100g': 314.0,
          'proteins_100g': 20.0,
          'carbohydrates_100g': 4.5,
          'fat_100g': 25,
        },
        'serving_quantity': 50.0,
        'serving_size': '50 g',
      })!;

      expect(food.id, 'off:8901262180016');
      expect(food.barcode, '8901262180016');
      expect(food.name, 'Malai Paneer');
      expect(food.brand, 'Amul');
      expect(food.source, 'off');
      expect(food.kcalPer100g, 314);
      expect(food.proteinPer100g, 20);
      expect(food.fatPer100g, 25);
      expect(food.servings.map((s) => (s.label, s.grams)), [
        ('50 g', 50),
        ('100 g', 100),
      ]);
    });

    test('product API: brand string, "as prepared" only values (Maggi)', () {
      final food = offProductToFood({
        'code': '8901058000290',
        'product_name': 'maggi',
        'brands': 'Nestlé, Maggi',
        'nutriments': {
          'energy-kcal_prepared_100g': 384,
          'proteins_prepared_100g': 8.2,
          'carbohydrates_prepared_100g': 59.6,
          'fat_prepared_100g': 12.5,
        },
        'serving_quantity': '70',
        'serving_size': '70 g',
      })!;

      expect(food.brand, 'Nestlé');
      expect(food.kcalPer100g, 384);
      expect(food.carbsPer100g, 59.6);
      expect(food.servings.first.grams, 70);
    });

    test('kJ only is converted to kcal', () {
      final food = offProductToFood({
        'code': '1',
        'product_name': 'Biscuits',
        'nutriments': {'energy-kj_100g': 2092},
      })!;
      expect(food.kcalPer100g, closeTo(500, 0.1));
      expect(food.proteinPer100g, 0);
      expect(food.servings.single.label, '100 g');
    });

    test('skips products without a name or any energy value', () {
      expect(
        offProductToFood({
          'product_name': 'Mystery',
          'nutriments': {'proteins_100g': 3},
        }),
        isNull,
      );
      expect(
        offProductToFood({
          'product_name': '  ',
          'nutriments': {'energy-kcal_100g': 100},
        }),
        isNull,
      );
    });
  });

  group('OpenFoodFacts client', () {
    test('unknown barcode is null, not an error', () async {
      final off = OpenFoodFacts(
        client: MockClient(
          (request) async =>
              http.Response(jsonEncode({'status': 0, 'product': null}), 404),
        ),
      );
      expect(await off.product('0000000000000'), isNull);
    });

    test('server errors throw so the caller can report them', () async {
      final off = OpenFoodFacts(
        client: MockClient((request) async => http.Response('busy', 503)),
      );
      expect(() => off.search('paneer'), throwsA(isA<http.ClientException>()));
    });

    test('search sends a user agent and maps hits', () async {
      late http.Request seen;
      final off = OpenFoodFacts(
        client: MockClient((request) async {
          seen = request;
          return http.Response(
            jsonEncode({
              'hits': [
                {
                  'code': '8901262180016',
                  'product_name': 'Malai Paneer',
                  'brands': ['xx:Amul'],
                  'nutriments': {'energy-kcal_100g': 314},
                },
                {
                  'code': '2',
                  'product_name': 'No energy',
                  'nutriments': <String, Object>{},
                },
              ],
            }),
            200,
          );
        }),
      );

      final foods = await off.search('paneer');

      expect(seen.url.host, 'search.openfoodfacts.org');
      expect(seen.url.queryParameters['q'], 'paneer');
      expect(seen.headers['User-Agent'], startsWith('FuelCrew/'));
      expect(foods.single.name, 'Malai Paneer');
    });
  });
}
