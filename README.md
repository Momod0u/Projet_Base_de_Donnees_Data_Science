# Projet Base de Données : analyse de données avec SQL

Projet réalisé pendant le cours de Base de Données (Licence Data Science & Big Data, Institut Supérieur d'Informatique, année 2024-2025). Il rassemble 6 petites analyses faites en SQL avec MySQL Workbench, sur des jeux de données différents.

## Les 6 projets

1. **Émissions de CO2 par pays** : pays les plus polluants et évolution des émissions dans le temps
2. **Santé mentale des étudiants** : analyse d'une enquête auprès d'étudiants internationaux
3. **Pièces détachées de motos** : revenus par catégorie de produit, par mois et par entrepôt
4. **Jeux vidéo** : quel a été l'âge d'or des jeux vidéo ?
5. **Prénoms américains** : prénoms intemporels et prénoms à la mode
6. **Entreprises licornes** : secteurs les plus performants, évolution par année et valorisation moyenne

## Ce qui est utilisé en SQL

Agrégations (`GROUP BY`, `SUM`, `AVG`, `COUNT`), filtres avec `HAVING`, conditions avec `CASE WHEN`, jointures et sous-requêtes.

## Contenu du dépôt

- `Projet_analyst_Data.sql` : toutes les requêtes, regroupées par projet
- `Rapport_Projets_Base_de_Donnees.pdf` : le rapport avec la description des tables, les requêtes et leurs résultats

## Utilisation

Les jeux de données ne sont pas dans ce dépôt. Pour rejouer les requêtes :

1. Ouvrir MySQL Workbench
2. Importer les tables des 6 projets dans une base `Projet_analyst_Data` (le script la crée au début)
3. Exécuter le fichier `Projet_analyst_Data.sql`, projet par projet
