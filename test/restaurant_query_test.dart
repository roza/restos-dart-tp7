import 'package:restos/restaurant_query.dart';
import 'package:test/test.dart';

void main() {
  test('sans critère : tous les restaurants de Marseille', () {
    expect(
      RestaurantQuery().toWhere(),
      equals('type="restaurant" and startswith(meta_code_com, "132")'),
    );
  });

  test('par arrondissement', () {
    expect(
      RestaurantQuery(arrondissement: 7).toWhere(),
      equals('type="restaurant" and meta_code_com="13207"'),
    );
  });

  test('arrondissement hors de 1..16 : ArgumentError', () {
    expect(() => RestaurantQuery(arrondissement: 17), throwsArgumentError);
    expect(() => RestaurantQuery(arrondissement: 0), throwsArgumentError);
  });

  test('cuisine', () {
    expect(
      RestaurantQuery(cuisine: 'pizza').toWhere(),
      contains('cuisine="pizza"'),
    );
  });

  test('recherche par nom', () {
    expect(
      RestaurantQuery(nameContains: 'chez').toWhere(),
      contains('search(name, "chez")'),
    );
  });

  test('végétarien', () {
    expect(
      RestaurantQuery(vegetarianOnly: true).toWhere(),
      contains('(vegetarian="yes" or vegetarian="only")'),
    );
  });

  test('critères combinés', () {
    final where = RestaurantQuery(
      arrondissement: 1,
      cuisine: 'pizza',
      vegetarianOnly: true,
    ).toWhere();
    expect(
      where,
      equals(
        'type="restaurant" and meta_code_com="13201" and cuisine="pizza"'
        ' and (vegetarian="yes" or vegetarian="only")',
      ),
    );
  });
}
