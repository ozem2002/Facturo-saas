# Facturo — MVP

Application de démonstration pour créer des devis et factures en FCFA.

## Lancer en local
1. Installer Node.js.
2. Dans ce dossier, exécuter `npm install`.
3. Exécuter `npm start`.
4. Ouvrir `http://localhost:3000`.

## Déploiement Render
- Créer un Web Service depuis le dépôt GitHub.
- Build Command : `npm install`
- Start Command : `npm start`

## Limites importantes
Cette première version conserve les documents dans le localStorage du navigateur : ils ne sont pas synchronisés entre appareils et peuvent être perdus si les données du navigateur sont effacées. Il n'y a ni compte utilisateur, ni base de données, ni sauvegarde cloud. Ne pas y stocker de données sensibles. Ce prototype ne garantit pas la conformité fiscale ou juridique.
