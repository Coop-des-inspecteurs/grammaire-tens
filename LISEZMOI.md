# Grammaire TENS — déploiement

Fichiers à mettre à la racine du dépôt GitHub: index.html, config.js, manifest.webmanifest, icon.svg, icon-180.png, icon-192.png, icon-512.png, suivi.html.

1. GitHub Pages: Settings > Pages > Source: « Deploy from a branch », branche main, dossier /(root).
   L’appli sera à https://<compte>.github.io/<dépôt>/ (le suivi: .../suivi.html#TON-SECRET).
2. Supabase: créer un projet, coller supabase.sql dans SQL Editor (après avoir changé le secret), Run.
3. Dans config.js, mettre l’URL du projet (Project Settings > API) et la clé « anon public ». Jamais la clé service_role.
4. Téléphone: ouvrir l’adresse, puis « Ajouter à l’écran d’accueil ».
Confidentialité: aucune réponse n’est envoyée, seulement points, jours, thèmes maîtrisés et notes d’examen; l’appareil est identifié par un code aléatoire.
