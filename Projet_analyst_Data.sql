create database Projet_analyst_Data;
use Projet_analyst_Data;



-- ============================================================
--   PROJET 1 : ANALYSE DES ÉMISSIONS DE CARBONE PAR PAYS
--   Base de données : co2_emissions_kt_by_country
--   Objectif : Identifier les pays et industries les plus
--              polluants et analyser les tendances temporelles
-- ============================================================


-- --------------------------------------------------------
-- 1. Vue générale : Nombre de pays et période couverte
-- --------------------------------------------------------
SELECT 
    COUNT(DISTINCT country_name) AS Nb_Pays,
    MIN(year) AS Annee_Debut,
    MAX(year) AS Annee_Fin
FROM co2_emissions_kt_by_country;

-- --------------------------------------------------------
-- 2. Top 10 des pays les plus polluants (toutes années)
-- --------------------------------------------------------
SELECT 
    country_name AS Pays,
    ROUND(SUM(value), 2) AS Total_Emissions_kt
FROM co2_emissions_kt_by_country
GROUP BY country_name
ORDER BY Total_Emissions_kt DESC
LIMIT 10;

-- --------------------------------------------------------
-- 3. Top 10 des pays les plus polluants sur l'année la plus récente
-- --------------------------------------------------------
SELECT 
    country_name AS Pays,
    year AS Annee,
    ROUND(value, 2) AS Emissions_kt
FROM co2_emissions_kt_by_country
WHERE year = (SELECT MAX(year) FROM co2_emissions_kt_by_country)
ORDER BY Emissions_kt DESC
LIMIT 10;

-- --------------------------------------------------------
-- 4. Évolution mondiale des émissions par année
-- --------------------------------------------------------
SELECT 
    year AS Annee,
    ROUND(SUM(value), 2) AS Total_Mondial_kt,
    ROUND(AVG(value), 2) AS Moyenne_Par_Pays_kt
FROM co2_emissions_kt_by_country
GROUP BY year
ORDER BY year ASC;

-- --------------------------------------------------------
-- 5. Pays ayant le plus réduit leurs émissions
--    (comparaison première et dernière année disponible)
-- --------------------------------------------------------
SELECT 
    a.country_name AS Pays,
    ROUND(a.value, 2) AS Emissions_Debut,
    ROUND(b.value, 2) AS Emissions_Fin,
    ROUND(b.value - a.value, 2) AS Evolution_kt,
    ROUND((b.value - a.value) / a.value * 100, 2) AS Evolution_Pourcentage
FROM co2_emissions_kt_by_country a
JOIN co2_emissions_kt_by_country b 
    ON a.country_name = b.country_name
WHERE 
    a.year = (SELECT MIN(year) FROM co2_emissions_kt_by_country)
    AND b.year = (SELECT MAX(year) FROM co2_emissions_kt_by_country)
ORDER BY Evolution_Pourcentage ASC
LIMIT 10;

-- --------------------------------------------------------
-- 6. Pays ayant le plus augmenté leurs émissions
-- --------------------------------------------------------
SELECT 
    a.country_name AS Pays,
    ROUND(a.value, 2) AS Emissions_Debut,
    ROUND(b.value, 2) AS Emissions_Fin,
    ROUND(b.value - a.value, 2) AS Evolution_kt,
    ROUND((b.value - a.value) / a.value * 100, 2) AS Evolution_Pourcentage
FROM co2_emissions_kt_by_country a
JOIN co2_emissions_kt_by_country b 
    ON a.country_name = b.country_name
WHERE 
    a.year = (SELECT MIN(year) FROM co2_emissions_kt_by_country)
    AND b.year = (SELECT MAX(year) FROM co2_emissions_kt_by_country)
ORDER BY Evolution_Pourcentage DESC
LIMIT 10;

-- --------------------------------------------------------
-- 7. Moyenne des émissions par décennie
-- --------------------------------------------------------
SELECT 
    CONCAT(FLOOR(year / 10) * 10, 's') AS Decennie,
    ROUND(AVG(value), 2) AS Moyenne_Emissions_kt,
    ROUND(SUM(value), 2) AS Total_Emissions_kt
FROM co2_emissions_kt_by_country
GROUP BY FLOOR(year / 10)
ORDER BY Decennie ASC;






-- ============================================================
--   PROJET 2 : ANALYSE DE LA SANTÉ MENTALE DES ÉTUDIANTS
--   Base de données : student_mental_health
--   Objectif : Étudier l'impact de la durée du séjour sur la santé mentale des étudiants internationaux

--  1 — Vue générale des données
-- Nombre total d'étudiants
SELECT COUNT(*) AS Total_Etudiants


-- Répartition par genre
SELECT 
    `Choose your gender` AS Genre,
    COUNT(*) AS Nombre,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM student_mental_health), 2) AS Pourcentage
FROM student_mental_health
GROUP BY `Choose your gender`; 

--  2 — Impact de la durée du séjour (année d'étude) sur la santé mentale
-- Taux de dépression, anxiété et attaque de panique par année d'étude
SELECT 
    `Your current year of Study` AS Annee_Etude,
    COUNT(*) AS Total_Etudiants,
    SUM(CASE WHEN `Do you have Depression?` = 'Yes' THEN 1 ELSE 0 END) AS Nb_Depression,
    ROUND(SUM(CASE WHEN `Do you have Depression?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Depression,
    SUM(CASE WHEN `Do you have Anxiety?` = 'Yes' THEN 1 ELSE 0 END) AS Nb_Anxiete,
    ROUND(SUM(CASE WHEN `Do you have Anxiety?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Anxiete,
    SUM(CASE WHEN `Do you have Panic attack?` = 'Yes' THEN 1 ELSE 0 END) AS Nb_Panique,
    ROUND(SUM(CASE WHEN `Do you have Panic attack?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Panique
FROM student_mental_health
GROUP BY `Your current year of Study`
ORDER BY `Your current year of Study`; 

-- 3 — Analyse par genre 
SELECT 
    `Choose your gender` AS Genre,
    COUNT(*) AS Total,
    ROUND(SUM(CASE WHEN `Do you have Depression?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Depression,
    ROUND(SUM(CASE WHEN `Do you have Anxiety?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Anxiete,
    ROUND(SUM(CASE WHEN `Do you have Panic attack?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Panique
FROM student_mental_health
GROUP BY `Choose your gender`;

-- 4 — Étudiants qui ont consulté un spécialiste
SELECT 
    `Your current year of Study` AS Annee_Etude,
    COUNT(*) AS Total,
    SUM(CASE WHEN `Did you seek any specialist for a treatment?` = 'Yes' THEN 1 ELSE 0 END) AS Ont_Consulte,
    ROUND(SUM(CASE WHEN `Did you seek any specialist for a treatment?` = 'Yes' THEN 1 ELSE 0 END) 
          * 100.0 / COUNT(*), 2) AS Taux_Consultation
FROM student_mental_health
GROUP BY `Your current year of Study`
ORDER BY `Your current year of Study`; 

-- 5 — Profil des étudiants les plus à risque
-- Etudiants ayant les 3 troubles à la fois
SELECT 
    `Choose your gender` AS Genre,
    Age,
    `Your current year of Study` AS Annee,
    `What is your CGPA?` AS CGPA,
    `What is your course?` AS Filiere
FROM student_mental_health
WHERE 
    `Do you have Depression?` = 'Yes'
    AND `Do you have Anxiety?` = 'Yes'
    AND `Do you have Panic attack?` = 'Yes'
ORDER BY Age ASC; 



-- ============================================================
--   PROJET 3 : Analyse Commerciale et Logistique
--   Table : Piece detachees
--   Objectif : Analyser les flux de revenus en calculant les recettes nettes par ligne de produit, par mois et par entrepôt (sur trois sites différents)

--  1 : Revenus par catégorie et par mois 
SELECT 
    `Product Category`,
    `Sub Category`,
    MONTHNAME(STR_TO_DATE(Date, '%m-%d-%y')) AS Mois,
    SUM(Revenue) AS Recettes_Totales
FROM fezzari_sales
GROUP BY `Product Category`, `Sub Category`, Mois
ORDER BY Mois DESC;

-- 2 : Calcul de la rentabilité par catégorie et sous-catégorie
SELECT 
    `Product Category`,
    `Sub Category`,
    SUM(Revenue) AS Revenue_Total,
    SUM(`Unit Cost` * Quantity) AS Cout_Total,
    SUM(Revenue - (`Unit Cost` * Quantity)) AS Profit_Net,
    ROUND((SUM(Revenue - (`Unit Cost` * Quantity)) / SUM(Revenue)) * 100, 2) AS Marge_Pourcentage
FROM fezzari_sales
GROUP BY `Product Category`, `Sub Category`
ORDER BY Profit_Net DESC;

-- 3 : Performance par État (Entrepôt)
SELECT 
    State AS Entrepot,
    COUNT(*) AS Nombre_Ventes, -- Nombre de transactions
    SUM(Quantity) AS Total_Pieces_Vendues,
    SUM(Revenue) AS Revenue_Total,
    SUM(Revenue - (`Unit Cost` * Quantity)) AS Profit_Total
FROM fezzari_sales
GROUP BY State
ORDER BY Revenue_Total DESC;

-- 4 : Performance par État (Entrepôt) et par Mois

SELECT 
    `State` AS Entrepot,
    MONTH(STR_TO_DATE(`Date`, '%m-%d-%y')) AS Numero_Mois,
    MONTHNAME(STR_TO_DATE(`Date`, '%m-%d-%y')) AS Mois,
    SUM(Quantity) AS Quantite_Totale,
    SUM(Revenue) AS Revenue_Total,
    SUM(Revenue - (`Unit Cost` * Quantity)) AS Profit_Net
FROM fezzari_sales
GROUP BY 
    `State`, 
    MONTH(STR_TO_DATE(`Date`, '%m-%d-%y')),
    MONTHNAME(STR_TO_DATE(`Date`, '%m-%d-%y'))
ORDER BY 
    `State` ASC,
    Numero_Mois ASC;

-- 5 : Identification des 5 produits les plus rentables (Top 5)

SELECT 
    `Product Category`, 
    `Sub Category`,
    SUM(Quantity) AS Volume_Ventes,
    SUM(Revenue) AS Revenue_Total,
    SUM(Revenue - (`Unit Cost` * Quantity)) AS Profit_Total,
    ROUND((SUM(Revenue - (`Unit Cost` * Quantity)) / SUM(Revenue)) * 100, 2) AS Marge_Percent
FROM fezzari_sales
GROUP BY 
    `Product Category`, 
    `Sub Category`
ORDER BY Profit_Total DESC
LIMIT 5;



-- ============================================================
--   PROJET 4 : QUEL A ÉTÉ L'ÂGE D'OR DES JEUX VIDÉO ?
--   Base de données : video_games
--   Objectif : Analyser les 400 jeux les plus vendus depuis
--              1977 et identifier la période la plus florissante
-- ============================================================


-- --------------------------------------------------------
-- 1. Vue générale de la table
-- --------------------------------------------------------
SELECT 
    COUNT(*) AS Nb_Jeux,
    MIN(Year_of_Release) AS Premiere_Annee,
    MAX(Year_of_Release) AS Derniere_Annee,
    COUNT(DISTINCT Genre) AS Nb_Genres,
    COUNT(DISTINCT Publisher) AS Nb_Editeurs
FROM video_games;

-- --------------------------------------------------------
-- 2. Top 10 jeux les plus vendus de tous les temps
-- --------------------------------------------------------
SELECT 
    Name AS Jeu,
    Platform AS Plateforme,
    Year_of_Release AS Annee,
    Genre,
    Publisher AS Editeur,
    ROUND(Global_Sales, 2) AS Ventes_Mondiales_M
FROM video_games
ORDER BY Global_Sales DESC
LIMIT 10;

-- --------------------------------------------------------
-- 3. Top 10 meilleures années selon les critiques
--    (score moyen des critiques + nombre de jeux)
-- --------------------------------------------------------
SELECT 
    Year_of_Release AS Annee,
    COUNT(*) AS Nb_Jeux,
    ROUND(AVG(Critic_Score), 2) AS Score_Moyen_Critiques,
    ROUND(SUM(Global_Sales), 2) AS Ventes_Totales_M
FROM video_games
WHERE Critic_Score IS NOT NULL
    AND Year_of_Release IS NOT NULL
GROUP BY Year_of_Release
HAVING COUNT(*) >= 4          -- au moins 4 jeux notés par année
ORDER BY Score_Moyen_Critiques DESC
LIMIT 10;

-- --------------------------------------------------------
-- 4. Top 10 meilleures années selon les utilisateurs
--    (score moyen des utilisateurs + nombre de jeux)
-- --------------------------------------------------------
SELECT 
    Year_of_Release AS Annee,
    COUNT(*) AS Nb_Jeux,
    ROUND(AVG(User_Score), 2) AS Score_Moyen_Utilisateurs,
    ROUND(SUM(Global_Sales), 2) AS Ventes_Totales_M
FROM video_games
WHERE User_Score IS NOT NULL
    AND Year_of_Release IS NOT NULL
GROUP BY Year_of_Release
HAVING COUNT(*) >= 4
ORDER BY Score_Moyen_Utilisateurs DESC
LIMIT 10;

-- --------------------------------------------------------
-- 5. Années où CRITIQUES ET JOUEURS sont d'accord
--    (intersection des deux tops) avec INTERSECT simulé
-- --------------------------------------------------------
SELECT Annee, Score_Critiques, Score_Utilisateurs, Nb_Jeux
FROM (
    SELECT 
        Year_of_Release AS Annee,
        ROUND(AVG(Critic_Score), 2) AS Score_Critiques,
        ROUND(AVG(User_Score), 2) AS Score_Utilisateurs,
        COUNT(*) AS Nb_Jeux,
        ROUND(SUM(Global_Sales), 2) AS Ventes_Totales_M
    FROM video_games
    WHERE Critic_Score IS NOT NULL
        AND User_Score IS NOT NULL
        AND Year_of_Release IS NOT NULL
    GROUP BY Year_of_Release
    HAVING COUNT(*) >= 4
) AS annees_communes
WHERE Score_Critiques >= 80     -- bonne note critiques
    AND Score_Utilisateurs >= 8  -- bonne note utilisateurs
ORDER BY Score_Critiques DESC;

-- --------------------------------------------------------
-- 6. Nombre de jeux vendus sur les meilleures années
-- --------------------------------------------------------
SELECT 
    Year_of_Release AS Annee,
    COUNT(*) AS Nb_Jeux_Produits,
    ROUND(SUM(Global_Sales), 2) AS Ventes_Totales_M,
    ROUND(AVG(Global_Sales), 2) AS Ventes_Moyennes_M,
    ROUND(AVG(Critic_Score), 2) AS Score_Critiques,
    ROUND(AVG(User_Score), 2) AS Score_Utilisateurs
FROM video_games
WHERE Year_of_Release IS NOT NULL
GROUP BY Year_of_Release
ORDER BY Ventes_Totales_M DESC
LIMIT 10;

-- --------------------------------------------------------
-- 7. Meilleur genre par ventes mondiales
-- --------------------------------------------------------
SELECT 
    Genre,
    COUNT(*) AS Nb_Jeux,
    ROUND(SUM(Global_Sales), 2) AS Ventes_Totales_M,
    ROUND(AVG(Critic_Score), 2) AS Score_Critiques_Moyen,
    ROUND(AVG(User_Score), 2) AS Score_Utilisateurs_Moyen
FROM video_games
WHERE Genre IS NOT NULL
GROUP BY Genre
ORDER BY Ventes_Totales_M DESC;

-- --------------------------------------------------------
-- 8. Meilleur éditeur (Publisher) de tous les temps
-- --------------------------------------------------------
SELECT 
    Publisher AS Editeur,
    COUNT(*) AS Nb_Jeux,
    ROUND(SUM(Global_Sales), 2) AS Ventes_Totales_M,
    ROUND(AVG(Critic_Score), 2) AS Score_Moyen_Critiques
FROM video_games
WHERE Publisher IS NOT NULL
GROUP BY Publisher
ORDER BY Ventes_Totales_M DESC
LIMIT 10;

-- --------------------------------------------------------
-- 9. Comparaison des ventes par région
-- --------------------------------------------------------
SELECT 
    Year_of_Release AS Annee,
    ROUND(SUM(NA_Sales), 2) AS Ventes_Amerique_Nord_M,
    ROUND(SUM(EU_Sales), 2) AS Ventes_Europe_M,
    ROUND(SUM(JP_Sales), 2) AS Ventes_Japon_M,
    ROUND(SUM(Other_Sales), 2) AS Autres_Regions_M,
    ROUND(SUM(Global_Sales), 2) AS Ventes_Mondiales_M
FROM video_games
WHERE Year_of_Release IS NOT NULL
GROUP BY Year_of_Release
ORDER BY Year_of_Release ASC;


-- ============================================================
--   PROJET 5 : ANALYSE DES TENDANCES DES PRÉNOMS AMÉRICAINS
--   Table : nationalnames
--   Objectif : Distinguer prénoms intemporels vs branchés
--              et analyser les tendances de popularité
-- ============================================================


-- --------------------------------------------------------
-- 1. Vue générale de la table
-- --------------------------------------------------------
SELECT 
    COUNT(DISTINCT Name) AS Nb_Prenoms_Uniques,
    COUNT(DISTINCT Year) AS Nb_Annees,
    MIN(Year) AS Annee_Debut,
    MAX(Year) AS Annee_Fin
FROM nationalnames;

-- --------------------------------------------------------
-- 2. Prénoms CLASSIQUES américains (présents depuis +100 ans)
--    = apparaissent dans TOUTES les décennies
-- --------------------------------------------------------
SELECT 
    Name AS Prenom,
    Gender AS Genre,
    COUNT(DISTINCT Year) AS Nb_Annees_Presents,
    SUM(Count) AS Total_Bebes,
    MIN(Year) AS Premiere_Apparition,
    MAX(Year) AS Derniere_Apparition
FROM nationalnames
GROUP BY Name, Gender
HAVING 
    COUNT(DISTINCT Year) >= 100   -- présent depuis au moins 100 ans
    AND MIN(Year) <= 1920         -- existait déjà avant 1920
ORDER BY Total_Bebes DESC
LIMIT 20;

-- --------------------------------------------------------
-- 3. Classifier chaque prénom : INTEMPOREL ou BRANCHÉ
--    Intemporel = présent dans plus de 50 années différentes
--    Branché    = présent dans moins de 20 années différentes
-- --------------------------------------------------------
SELECT 
    Name AS Prenom,
    Gender AS Genre,
    COUNT(DISTINCT Year) AS Nb_Annees,
    SUM(Count) AS Total_Bebes,
    CASE 
        WHEN COUNT(DISTINCT Year) >= 50 THEN 'Intemporel'
        WHEN COUNT(DISTINCT Year) BETWEEN 20 AND 49 THEN 'Moderement populaire'
        ELSE 'Branché'
    END AS Type_Popularite
FROM nationalnames
GROUP BY Name, Gender
ORDER BY Total_Bebes DESC
LIMIT 30;

-- --------------------------------------------------------
-- 4. Top 10 prénoms FÉMININS de tous les temps
-- --------------------------------------------------------
SELECT 
    Name AS Prenom,
    SUM(Count) AS Total_Bebes,
    COUNT(DISTINCT Year) AS Nb_Annees_Presents
FROM nationalnames
WHERE Gender = 'F'
GROUP BY Name
ORDER BY Total_Bebes DESC
LIMIT 10;

-- --------------------------------------------------------
-- 5. Prénoms féminins se terminant par "a" les plus 
--    populaires depuis 2015
-- --------------------------------------------------------
SELECT 
    Name AS Prenom,
    SUM(Count) AS Total_Bebes,
    COUNT(DISTINCT Year) AS Nb_Annees
FROM nationalnames
WHERE 
    Gender = 'F'
    AND Year >= 2015
    AND Name LIKE '%a'         -- se termine par "a"
GROUP BY Name
ORDER BY Total_Bebes DESC
LIMIT 15;

-- --------------------------------------------------------
-- 6. Prénom masculin le plus populaire PAR ANNÉE
-- --------------------------------------------------------
SELECT 
    n.Year AS Annee,
    n.Name AS Prenom_Masculin_N1,
    n.Count AS Nb_Bebes
FROM nationalnames n
INNER JOIN (
    SELECT Year, MAX(Count) AS Max_Count
    FROM nationalnames
    WHERE Gender = 'M'
    GROUP BY Year
) AS max_par_annee
    ON n.Year = max_par_annee.Year 
    AND n.Count = max_par_annee.Max_Count
WHERE n.Gender = 'M'
ORDER BY n.Year ASC;

-- --------------------------------------------------------
-- 7. Prénom masculin le plus populaire pour le plus grand
--    nombre d'années (le champion absolu !)
-- --------------------------------------------------------
SELECT 
    Name AS Prenom,
    COUNT(DISTINCT Year) AS Nb_Annees_N1,
    SUM(Count) AS Total_Bebes
FROM nationalnames n
WHERE 
    Gender = 'M'
    AND Count = (
        SELECT MAX(Count) 
        FROM nationalnames n2 
        WHERE n2.Year = n.Year AND n2.Gender = 'M'
    )
GROUP BY Name
ORDER BY Nb_Annees_N1 DESC
LIMIT 5;

-- --------------------------------------------------------
-- 8. Évolution d'un prénom spécifique dans le temps
--    (remplace 'Mary' par le prénom qui t'intéresse)
-- --------------------------------------------------------
SELECT 
    Year AS Annee,
    Name AS Prenom,
    Count AS Nb_Bebes
FROM nationalnames
WHERE Name = 'Mary' AND Gender = 'F'
ORDER BY Year ASC;



-- ============================================================
--   PROJET 6 : ANALYSE DES ENTREPRISES LICORNES
--   Table : unicorn_companies
--   Objectif : Identifier les 3 secteurs les plus performants,
--              l'évolution des licornes par année et leur
--              évaluation moyenne en milliards de dollars
-- ============================================================

-- --------------------------------------------------------
-- 1. Vue générale de la table
-- --------------------------------------------------------
SELECT 
    COUNT(*) AS Nb_Licornes,
    COUNT(DISTINCT Industry) AS Nb_Secteurs,
    COUNT(DISTINCT Country) AS Nb_Pays,
    MIN(YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d'))) AS Premiere_Annee,
    MAX(YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d'))) AS Derniere_Annee
FROM unicorn_companies;

-- --------------------------------------------------------
-- 2. Top 3 secteurs les plus performants
--    (basé sur le nombre de licornes créées)
-- --------------------------------------------------------
SELECT 
    Industry AS Secteur,
    COUNT(*) AS Nb_Licornes,
    ROUND(AVG(CAST(REPLACE(REPLACE(Valuation, '$', ''), 'B', '') AS DECIMAL(10,2))), 2) 
        AS Evaluation_Moyenne_B,
    ROUND(SUM(CAST(REPLACE(REPLACE(Valuation, '$', ''), 'B', '') AS DECIMAL(10,2))), 2) 
        AS Evaluation_Totale_B
FROM unicorn_companies
GROUP BY Industry
ORDER BY Nb_Licornes DESC
LIMIT 3;

-- --------------------------------------------------------
-- 3. Nombre de licornes par année dans les 3 top secteurs
--    + année où chaque entreprise est devenue licorne
--    + évaluation moyenne — EN UNE SEULE REQUÊTE !
-- --------------------------------------------------------
SELECT 
    Industry AS Secteur,
    YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d')) AS Annee_Licorne,
    COUNT(*) AS Nb_Nouvelles_Licornes,
    ROUND(AVG(CAST(REPLACE(REPLACE(Valuation, '$', ''), 'B', '') AS DECIMAL(10,2))), 2) 
        AS Evaluation_Moyenne_B
FROM unicorn_companies
WHERE Industry IN (
    -- Sous-requête pour récupérer les 3 meilleurs secteurs
    SELECT Industry
    FROM unicorn_companies
    GROUP BY Industry
    ORDER BY COUNT(*) DESC
    LIMIT 3
)
GROUP BY Industry, YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d'))
ORDER BY Industry, Annee_Licorne ASC;

-- --------------------------------------------------------
-- 4. Évolution globale du nombre de licornes par année
-- --------------------------------------------------------
SELECT 
    YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d')) AS Annee,
    COUNT(*) AS Nb_Nouvelles_Licornes,
    SUM(COUNT(*)) OVER (ORDER BY YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d'))) 
        AS Total_Cumulatif
FROM unicorn_companies
GROUP BY Annee
ORDER BY Annee ASC;

-- --------------------------------------------------------
-- 5. Top 10 licornes les mieux valorisées
-- --------------------------------------------------------
SELECT 
    Company AS Entreprise,
    Industry AS Secteur,
    Country AS Pays,
    Valuation AS Valorisation,
    Year_Founded AS Annee_Creation,
    YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d')) AS Annee_Licorne,
    YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d')) - Year_Founded AS Annees_Pour_Devenir_Licorne
FROM unicorn_companies
ORDER BY CAST(REPLACE(REPLACE(Valuation, '$', ''), 'B', '') AS DECIMAL(10,2)) DESC
LIMIT 10;

-- --------------------------------------------------------
-- 6. Pays avec le plus de licornes
-- --------------------------------------------------------
SELECT 
    Country AS Pays,
    Continent,
    COUNT(*) AS Nb_Licornes,
    ROUND(AVG(CAST(REPLACE(REPLACE(Valuation, '$', ''), 'B', '') AS DECIMAL(10,2))), 2) 
        AS Evaluation_Moyenne_B
FROM unicorn_companies
GROUP BY Country, Continent
ORDER BY Nb_Licornes DESC
LIMIT 10;

-- --------------------------------------------------------
-- 7. Temps moyen pour devenir licorne par secteur
-- --------------------------------------------------------
SELECT 
    Industry AS Secteur,
    COUNT(*) AS Nb_Licornes,
    ROUND(AVG(
        YEAR(STR_TO_DATE(Date_Joined, '%Y-%m-%d')) - Year_Founded
    ), 1) AS Annees_Moyennes_Pour_Licorne,
    ROUND(AVG(CAST(REPLACE(REPLACE(Valuation, '$', ''), 'B', '') AS DECIMAL(10,2))), 2) 
        AS Evaluation_Moyenne_B
FROM unicorn_companies
WHERE Year_Founded IS NOT NULL
GROUP BY Industry
ORDER BY Nb_Licornes DESC;


