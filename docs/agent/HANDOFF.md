# HANDOFF — TaxiApp-Users

Dernière mise à jour : 01/12/2026 (nettoyage de sécurité).

## Où on en est

- `stg` = la branche de production + `AGENTS.md` + le scan de sécurité commun (déploiement du kit du 01/12/2026, accord du
  propriétaire « Oui, déploie partout ») : `.github/workflows/security.yml` (kit `ApollonASM8977/security-kit`) et `.github/dependabot.yml` (pub `/`, actions `/` ; PR mensuelles vers `stg`).
  Rien ne se déploie depuis `stg`.
- Rapport de sécurité : `docs/agent/SECURITY_REPORT.md` (dépôt public : compteurs seulement).

## Suite

- Le passage du lundi, Dependabot et CodeQL ne travaillent que sur la branche par défaut : ils verront `stg` après une fusion
  vers la branche de production, à faire avec l'accord du propriétaire.
- **Nettoyage du 01/12/2026** (branche `security-cleanup`, demande du propriétaire « vérifie tous les dépôts et nettoie-les ») :
  - Trois clés Google (Firebase et Maps) étaient dans l'historique public de 2024 (`google-services.json`, `AndroidManifest.xml`,
    `lib/global/global_var.dart`). Plus aucune clé dans les fichiers actuels.
  - `android/app/google-services.json` n'est plus suivi par Git (ignoré) ; modèle à valeurs factices `google-services.example.json`.
  - Clé Maps : `MAPS_API_KEY` dans `android/local.properties` (ignoré) → `manifestPlaceholders` → `${MAPS_API_KEY}` dans le
    manifeste ; côté Dart `String.fromEnvironment('MAPS_API_KEY')` avec `--dart-define`. README à jour.
  - Historique réécrit avec git filter-repo dans une copie à part (`~/cleanup-repos/TaxiApp-Users`), sauvegarde miroir
    `~/backup-repos/TaxiApp-Users-2026-12-01.git` : toute chaîne `AIza…` remplacée par `REMOVED_GOOGLE_KEY`,
    `google-services.json` retiré de tous les commits. **Rien n'est poussé avant l'accord du propriétaire** (push --force).
  - **Au propriétaire** : supprimer ou restreindre les 3 clés dans Google Cloud Console (elles restent valides tant qu'elles
    ne sont pas révoquées, même après la purge : clones, forks et caches existants).
- Corriger ce que le rapport signale.
