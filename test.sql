--> 1. Afficher la liste des noms des focaccias par ordre alphabétique croissant,
SELECT f.nom AS FocacciaName
FROM focaccia f
ORDER BY f.nom ASC;
-- Résultat Attendu : Sélectionne uniquement les noms et les met dans l'ordre alphabétique croissant.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 2. Afficher le nombre total d'ingrédients,
SELECT COUNT(i.id_ingredient) AS CountIngredient
FROM ingredient i;
-- Résultat Attendu : Compte le nombre total d'id, chacun étant lié à un ingrédient.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 3. Afficher le prix moyen des focaccias,
SELECT ROUND(AVG(f.prix), 2) AS FocacciaAveragePrice
FROM focaccia f;
-- Résultat Attendu : Calcule la moyenne des prix des focacce, en arrondissant à 2 décimales.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 4. Afficher la liste des boissons avec leur marque, triée par nom de boisson,
SELECT b.nom AS BoissonName, m.nom AS MarqueName
FROM boisson b
INNER JOIN marque m ON m.id_marque = b.id_marque
ORDER BY b.nom ASC;
-- Résultat Attendu : Liste les boissons, associées à leur marque, en triant les noms des boissons dans l'ordre alphabétique.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 5. Afficher la liste des ingrédients pour une Raclaccia,
SELECT i.nom AS IngredientName, f.nom AS FocacciaName
FROM ingredient i
INNER JOIN comprend c ON c.id_ingredient = i.id_ingredient
INNER JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia';
-- Résultat Attendu : Liste les ingrédients nécessaires (sans les quantités) pour faire une Raclaccia. Le nom de la Focaccia sera précisé avec la liste.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 6. Afficher le nom et le nombre d'ingrédients pour chaque foccacia,
SELECT f.nom AS FocacciaName, GROUP_CONCAT(CONCAT(i.nom, ' [', c.quantite, 'g]') SEPARATOR ', ') AS IngredientComposition
FROM ingredient i
INNER JOIN comprend c ON c.id_ingredient = i.id_ingredient
INNER JOIN focaccia f ON c.id_focaccia = f.id_focaccia
GROUP BY f.nom;
-- Résultat Attendu : Liste chaque focaccia une seule fois, avec la liste des ingrédients + la quantité (en grammes)
--                    (la liste des ingrédients est regroupée dans la même case pour chaque focaccia).
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 7. Afficher le nom de la focaccia qui a le plus d'ingrédients,
SELECT f.nom AS FocacciaName
FROM focaccia f
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.nom
ORDER BY COUNT(c.id_focaccia) DESC
LIMIT 1;
-- Résultat Attendu : Retourne le nom de la focaccia ayant le nombre d'id_focaccia le plus élevé de la table 'comprend' (le nombre d'ingrédients le plus élevé).
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 8. Afficher la liste des focaccia qui contiennent de l'ail,
SELECT f.nom AS FocacciaName
FROM focaccia f
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
WHERE c.id_ingredient = 1
GROUP BY f.nom;
-- Résultat Attendu : Liste chaque nom de focaccia pour lequel l'id_focaccia est sur la même ligne que l'id de l'ail (id_ingredient = 1) dans la table 'comprend'.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 9. Afficher la liste des ingrédients inutilisés,
SELECT i.nom AS IngredientName
FROM ingredient i
LEFT JOIN comprend c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL;
-- Résultat Attendu : Liste les noms d'ingrédients dont l'id n'est pas présent sur la table 'comprend'.
-- Résultat Obtenu :
--
-- Écart éventuel :
--

--> 10. Afficher la liste des focaccia qui n'ont pas de champignons.
SELECT f.nom AS FocacciaName
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT c.id_focaccia
    FROM comprend c
    WHERE c.id_ingredient = 7
);
-- Résultat Attendu : Liste les noms de focacce ne partageant jamais leur id sur une ligne avec l'id_ingredient 7 dans la table 'comprend' (7 = champignons).
-- Résultat Obtenu :
--
-- Écart éventuel :
--
