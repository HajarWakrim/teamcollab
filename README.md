# TeamCollab 🤝
**Mini-projet Flutter 09 — Collaboration entre développeurs · ENIAD GINF**

Application en français, identité visuelle violette et menthe, deux thèmes, photos originales générées pour le projet, avatars, cartes adaptatives et animations légères.

Ce projet est une implémentation nouvelle du cahier des charges fourni (aucun code source antérieur n'a été transmis). Les comptes, noms, équipes et contributions de démonstration sont fictifs. Aucune API, authentification ou base de données n'est nécessaire : les données sont en mémoire et sont réinitialisées lors d'un redémarrage complet de l'application, conformément au périmètre du sujet.

## Équipe

| Membre | Partie |
|---|---|
| [Hajar Wakrim](https://github.com/HajarWakrim) | Architecture et navigation |
| [Malak Kamel](https://github.com/malak-oss) | Équipes, membres et rôles |
| [Fatima Zahra Nadi](https://github.com/Nadifatimazahra) | Historique et filtres |
| [Daraa Abir](https://github.com/daraaabir) | Accueil, suivi et échéances |
| [Ezzaher Firdaousse](https://github.com/firdaousseezzaher1-droid) | Formulaire et validations |
| [Ourahou Fatima Zahrae](https://github.com/fatyourahou5-debug) | Introduction, modèles Dart et README |

## 1. Installation sur Windows / VS Code

Prérequis : Flutter stable (Flutter 3.24 / Dart 3.5 ou plus récent), extension Flutter de VS Code, Chrome pour le Web ou Android Studio/SDK pour Android.

1. Décompresser le ZIP, ouvrir le dossier `teamcollab` dans VS Code.
2. Ouvrir le terminal intégré (Ctrl+`), puis vérifier Flutter : `flutter doctor`.
3. Initialiser les fichiers de plateformes Android et Web (une seule fois) :

```powershell
flutter create --platforms=android,web --project-name teamcollab --org ma.eniad --no-pub .
flutter pub get
```

Le ZIP contient tous les sources Dart, les ressources locales, les tests et la page Web. Les fichiers natifs Android spécifiques à votre installation (Gradle, wrapper, etc.) sont générés par la commande officielle ci-dessus. Ne pas utiliser `--overwrite`, afin de conserver nos fichiers. Sur Windows, on peut aussi lancer `initialiser_windows.bat`.

4. Pour lancer sur Chrome :

```powershell
flutter run -d chrome
```

Pour un émulateur Android, le démarrer dans Android Studio, puis :

```powershell
flutter devices
flutter run
```

Pour générer un APK après validation : `flutter build apk --release`.

Si la plateforme Web n'est pas reconnue, exécuter `flutter config --enable-web` et relancer l'initialisation.

## 2. Écrans et navigation

- **Accueil** : aperçu, progression, équipes, compteurs dynamiques, activité récente.
- **Équipes** : création, modification et consultation des équipes.
- **Membres et rôles** : accès depuis une équipe ; ajouter/modifier/retirer un membre.
- **Échéances** : contributions triées par date, réparties en retard, à venir et terminées.
- **Contribution** : création et modification, choix équipe, membre, statut et échéance.
- **Historique** : deux filtres cumulables, réinitialisation, modification et changement rapide du statut (menu de chaque carte).

Sur smartphone, navigation inférieure ; à partir de 760 px, navigation latérale. Le menu soleil/lune dans la barre supérieure offre thème clair, sombre et système. Le choix est conservé pendant l'exécution.

## 3. Organisation pédagogique

| Fichier | Rôle |
|---|---|
| lib/main.dart | Point d'entrée, MaterialApp, Provider, navigation, thème |
| lib/models/team.dart | Classe Team |
| lib/models/member.dart | Classe Member |
| lib/models/contribution.dart | Classe Contribution et enum des statuts |
| lib/data/demo_data.dart | Jeu de données fictives |
| lib/providers/collab_provider.dart | Listes, filtres, compteurs, validations et modifications |
| lib/screens/dashboard_screen.dart | Accueil |
| lib/screens/teams_screen.dart | Équipes et formulaire |
| lib/screens/members_screen.dart | Membres, rôles et formulaire |
| lib/screens/deadlines_screen.dart | Suivi des échéances |
| lib/screens/contribution_form.dart | Formulaire des contributions |
| lib/screens/history_screen.dart | Filtres cumulés |
| lib/widgets/contribution_tile.dart | Carte alimentée par les données d'une contribution |
| lib/widgets/app_helpers.dart | Formatage des dates et SnackBar |
| lib/design/app_colors.dart | Palette et couleurs accessibles par thème |
| lib/design/app_theme.dart | ThemeData clair et sombre |
| lib/design/app_typography.dart | Hiérarchie typographique |
| lib/design/app_spacing.dart | Espaces, rayons et largeur maximale |
| lib/design/app_decorations.dart | Bordures, ombres et surfaces |
| lib/design/app_animations.dart | Transitions Navigator |
| lib/design/components/premium_ui.dart | Boutons, cartes, champs, badges, avatars, grille, états vides |
| lib/design/components/workspace_shell.dart | Barre supérieure, navigation responsive, sélecteur de thème |
| lib/design/components/workspace_hero.dart | Illustration et progression |
| lib/design/components/team_banner.dart | Bandeau photo des équipes |
| assets/images/ | Deux photos générées, intégrées au projet |
| test/ | Tests unitaires des règles métier et test widget |

Les écrans appellent les composants du dossier design avec des paramètres simples. Aucune règle de collaboration n'est dans le dossier design. Les formulaires utilisent StatefulWidget, GlobalKey, TextEditingController, validate(), setState(), Navigator et SnackBar. Le Provider est obligatoire dans le cahier des charges et centralise les données.

## 4. Explication du fonctionnement

`ChangeNotifierProvider` instancie une seule fois `CollabProvider` au démarrage. Les écrans utilisent `context.watch<CollabProvider>()` pour lire les listes et être reconstruits automatiquement, et `context.read<CollabProvider>()` pour appeler une méthode liée à un bouton. Après modification, `notifyListeners()` actualise les écrans et les indicateurs.

Exemple : le formulaire d'une contribution vérifie les champs, crée un objet Contribution, puis appelle saveContribution. La méthode vérifie que le membre existe, appartient à l'équipe et que l'échéance est valide. Elle ajoute/modifie la contribution et notifie les widgets.

La méthode filtered combine les conditions avec l'opérateur logique &&. Le retrait est bloqué si une contribution est encore liée au membre. Pour le retirer ensuite, modifier ses contributions dans Historique pour les réaffecter à un autre membre.

## 5. Dépendances

- provider ^6.1.2 : gestion d'état partagée, demandée par le professeur.
- flutter_localizations : traduction des dialogues Material (calendrier, etc.) en français.
- flutter_test et flutter_lints : vérifications de développement.
- Pas de package de design externe, ni de dépendance réseau au moment de l'utilisation.

## 6. Tests à effectuer

```powershell
flutter analyze
flutter test
```

Les fichiers de test couvrent le rejet d'un membre invalide, les filtres combinés, la notification des compteurs, le retrait bloqué puis autorisé après réaffectation, la validation de l'échéance, les modifications d'équipe et le basculement de thème.

**Validation :** tous les tests de `flutter test` réussissent. `flutter analyze` ne signale aucune erreur, seulement 9 remarques de style. L'application a été testée sur l'émulateur Pixel 8.

## 7. Scénario de démonstration (5–7 minutes)

1. Accueil : présenter les équipes, compteurs et basculer entre thèmes clair/sombre.
2. Créer une équipe puis lui ajouter deux membres avec des rôles différents.
3. Enregistrer deux contributions avec des échéances différentes.
4. Historique : filtrer par membre puis par statut simultanément.
5. Changer le statut de l'une des contributions et revenir à l'accueil : les compteurs changent.
6. Tenter de retirer un membre qui possède une contribution : message de blocage.
7. Réaffecter ses contributions, puis retirer le membre ; consulter les échéances.

## 8. Photos et identité

Les deux visuels de collaboration sont des photographies de synthèse générées pour illustrer des personnes et des lieux fictifs. Les personnes des photos ne représentent pas les membres de démonstration. Les émojis et avatars en initiales rendent la navigation plus expressive sans nuire à la lisibilité.
