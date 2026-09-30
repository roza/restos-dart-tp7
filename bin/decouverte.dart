/// Découverte de l'asynchronisme : un restaurant qui prépare des plats.
Future<String> preparer(String plat) async {
  await Future.delayed(Duration(seconds: 2));
  return '$plat prêt !';
}

Future<void> main() async {
  print('1. Je commande une bouillabaisse');
  final commande = preparer('bouillabaisse');
  print('2. En attendant, je lis le menu');
  print('3. ${await commande}');
}
