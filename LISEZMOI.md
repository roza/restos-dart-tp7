# Restos de Marseille — TP7

Point de départ du TP7. L'énoncé est dans `TP7.pdf`.

```bash
dart pub get
dart run bin/decouverte.dart
dart test
```

- `bin/decouverte.dart` : premier contact avec `async` / `await`
- `test/data/page_13207.json` : une **vraie réponse** de l'API (5 restaurants
  du 7e arrondissement), enregistrée pour tester sans réseau
- `lib/restaurant_query.dart` et `test/restaurant_query_test.dart` : la
  classe qui construit les requêtes, **fournie** (partie 4 de l'énoncé)

## Travailler dans le navigateur (GitHub Codespaces)

Sans Dart sur votre ordinateur, ouvrez **votre** dépôt sur GitHub, puis
**Code** > **Codespaces** > **Create codespace on main**. Un VS Code
s'ouvre dans le navigateur, avec Dart déjà installé : `dart test`,
`dart run` et git fonctionnent comme au lycée.

**À la fin de chaque séance : push, puis Stop.**

1. `git status`, puis `git push` : ce qui n'est pas poussé ne reste que
   dans le codespace.
2. Arrêtez le codespace : `Ctrl+Maj+P` > **Codespaces: Stop Current
   Codespace**, ou sur <https://github.com/codespaces> : **…** >
   **Stop codespace**. Fermer l'onglet ne suffit pas : il continuerait de
   consommer votre temps gratuit pendant 30 minutes.
3. Une fois le travail poussé, vous pouvez aussi le supprimer (**…** >
   **Delete**) : il suffira d'en recréer un la prochaine fois.
