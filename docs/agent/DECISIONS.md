# DECISIONS — TaxiApp-Users

### D-001 — 2026-12-01 — Purger les clés Google de l'historique public
- Conseil : complet, experts Sécurité Red Team, Sécurité Blue Team, Juridique / conformité ; audit À RENFORCER puis corrigé (confiance recalculée).
- Décision : remplacer toute chaîne `AIza…` par `REMOVED_GOOGLE_KEY` et retirer `android/app/google-services.json` de tous les commits (git filter-repo 2.47.0 `--sensitive-data-removal`), push --force avec bail ; `main` reçoit `security-cleanup` (clé Maps par `local.properties` et `--dart-define`). Accord du propriétaire : « Yes, with main fixed ».
- Raisons : sauvegarde miroir complète, dépôt inchangé depuis la sauvegarde, aucun fork, rien ne se déploie ; historique réécrit sans clé (gitleaks 0) ; `flutter analyze` identique.
- Options rejetées : révoquer seulement, sans purge (le scan resterait rouge et les clés visibles par les visiteurs du dépôt).
- Confiance : 90 % (Haute) = 9 faits vérifiés / 10, aucun plafond.
- Désaccord restant (Contradicteur) : GitHub dit que la révocation peut suffire et doit venir d'abord ; la purge ne protège rien tant que les 3 clés ne sont pas révoquées.
- À revoir le : 2026-12-08 (révocation des 3 clés par le propriétaire).   Résultat constaté : push accepté, clone neuf sans clé.
