SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM `comprend`;
DELETE FROM `contient`;
DELETE FROM `achete`;

DELETE FROM `menu`;
DELETE FROM `boisson`;
DELETE FROM `focaccia`;
DELETE FROM `ingredient`;
DELETE FROM `marque`;
DELETE FROM `client`;

ALTER TABLE `focaccia` AUTO_INCREMENT = 1;
ALTER TABLE `ingredient` AUTO_INCREMENT = 1;
ALTER TABLE `boisson` AUTO_INCREMENT = 1;
ALTER TABLE `marque` AUTO_INCREMENT = 1;
ALTER TABLE `menu` AUTO_INCREMENT = 1;

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO `focaccia` (`nom`, `prix`) VALUES
('Mozaccia', 9.80),('Gorgonzollaccia', 10.80),('Raclaccia', 8.90),('Emmentalaccia', 9.80),
('Tradizione', 8.90),('Hawaienne', 11.20),('Américaine', 10.80),('Paysanne', 12.80);

INSERT INTO `ingredient` (`nom`) VALUES
('Ail'),('Ananas'),('Artichaut'),('Bacon'),('Base Tomate'),('Base Crème'),('Champignon'),
('Chèvre'),('Cresson'),('Emmental'),('Gorgonzola'),('Jambon Cuit'),('Jambon Fumé'),('Oeuf'),('Oignon'),('Olive Noire'),
('Olive Verte'),('Parmesan'),('Piment'),('Poivre'),('Pomme de Terre'),('Raclette'),('Salami'),('Tomate Cerise'),('Mozarella');

INSERT INTO `marque` (`nom`) VALUES
('Coca-cola'),('Cristalline'),('Monster'),('Pepsico');

INSERT INTO `boisson` (`nom`, `id_marque`) VALUES
('Coca-cola zéro', 1),('Coca-cola original', 1),('Fanta citron', 1),('Fanta orange', 1),('Capri-sun', 1),('Pepsi', 4),('Pepsi Max Zéro', 4),('Lipton zéro citron', 4),
('Lipton Peach', 4),('Monster energy ultra gold', 3),('Monster energy ultra blue', 3),('Eau de source', 2);

INSERT INTO `comprend` (`id_ingredient`, `id_focaccia`, `quantite`) VALUES
(5, 1, 200),(25, 1, 50),(9, 1, 20),(13, 1, 80),(1, 1, 2),(3, 1, 20),(7, 1, 40),(18, 1, 50),(20, 1, 1),(16, 1, 20),
(5, 2, 200),(11, 2, 50),(9, 2, 20),(1, 2, 2),(7, 2, 40),(18, 2, 50),(20, 2, 1),(16, 2, 20),
(5, 3, 200),(22, 3, 50),(9, 3, 20),(1, 3, 2),(7, 3, 40),(18, 3, 50),(20, 3, 1),
(6, 4, 200),(10, 4, 50),(9, 4, 20),(7, 4, 40),(18, 4, 50),(20, 4, 1),(15, 4, 20),
(5, 5, 200),(25, 5, 50),(9, 5, 20),(12, 5, 80),(7, 5, 80),(18, 5, 50),(20, 5, 1),(16, 5, 10),(17, 5, 10),
(5, 6, 200),(25, 6, 50),(9, 6, 20),(4, 6, 80),(2, 6, 40),(19, 6, 2),(18, 6, 50),(20, 6, 1),(16, 6, 20),
(5, 7, 200),(25, 7, 50),(9, 7, 20),(4, 7, 80),(21, 7, 40),(18, 7, 50),(20, 7, 1),(16, 7, 20),
(6, 8, 200),(8, 8, 50),(9, 8, 20),(21, 8, 80),(13, 8, 80),(1, 8, 2),(3, 8, 20),(7, 8, 40),(18, 8, 50),(20, 8, 1),(16, 8, 20),(14, 8, 50);