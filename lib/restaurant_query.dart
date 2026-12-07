/// Critères de recherche, traduits en clause `where` pour l'API.
class RestaurantQuery {
  final int? arrondissement;
  final String? cuisine;
  final String? nameContains;
  final bool vegetarianOnly;

  RestaurantQuery({
    this.arrondissement,
    this.cuisine,
    this.nameContains,
    this.vegetarianOnly = false,
  }) {
    final arr = arrondissement;
    if (arr != null && (arr < 1 || arr > 16)) {
      throw ArgumentError.value(
        arr,
        'arrondissement',
        'doit être entre 1 et 16',
      );
    }
  }

  String toWhere() {
    final conditions = ['type="restaurant"'];

    final arr = arrondissement;
    if (arr == null) {
      conditions.add('startswith(meta_code_com, "132")');
    } else {
      conditions.add('meta_code_com="${13200 + arr}"');
    }

    final c = cuisine;
    if (c != null) conditions.add('cuisine="$c"');

    final n = nameContains;
    if (n != null) conditions.add('search(name, "$n")');

    if (vegetarianOnly) {
      conditions.add('(vegetarian="yes" or vegetarian="only")');
    }

    return conditions.join(' and ');
  }
}
