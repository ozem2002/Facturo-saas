# FACTURO V3

Starter SaaS de facturation avec Express, Supabase Auth et Supabase Postgres.

## 1. Créer la table et activer sa sécurité
Dans Supabase, ouvrez **SQL Editor**, créez une requête, collez le contenu de `supabase/schema.sql`, puis exécutez-la. Les règles RLS limitent chaque utilisateur à ses propres documents.

## 2. Configurer l'authentification
Dans Supabase > Authentication > URL Configuration, définissez Site URL avec l'adresse Render de Facturo. Configurez les URL de redirection autorisées. Dans Authentication > Providers > Email, choisissez si la confirmation par e-mail est obligatoire.

## 3. Configurer Render
Dans le service Render > Environment, ajoutez :
- `SUPABASE_URL` : Project URL de Supabase
- `SUPABASE_ANON_KEY` : Publishable key (`sb_publishable_...`)

La clé publishable peut être utilisée dans le navigateur avec RLS activé. Ne placez jamais une secret key, service_role ou le mot de passe de base de données dans le navigateur, GitHub ou ces variables publiques.

Enregistrez et redéployez.

## 4. Tester
Créez un compte de test, connectez-vous, créez une facture de test, déconnectez-vous puis reconnectez-vous. Testez ensuite avec un deuxième compte pour vérifier qu'il ne voit pas les documents du premier.

## Limites actuelles
Cette première V3 fournit l'inscription/connexion e-mail, les documents stockés dans Supabase et une interface responsive. L'export PDF, la traduction complète, la modification des documents, le répertoire clients, les règles fiscales, les paiements et les abonnements ne sont pas encore inclus. Ce prototype ne doit pas encore servir à la facturation légale ou à des données commerciales sensibles sans vérifications complémentaires.
