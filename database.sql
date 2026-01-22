
CREATE DATABASE IF NOT EXISTS dex;
USE dex;


CREATE TABLE dex_pkm (
    stt INT PRIMARY KEY AUTO_INCREMENT,
    id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    type VARCHAR(50) NOT NULL,
    total_stat INT NOT NULL,
    link VARCHAR(255) NOT NULL
);


INSERT INTO dex_pkm (id, name, type, total_stat, link) VALUES
(1, 'Bulbasaur', 'Grass Poison', 318, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png'),
(2, 'Ivysaur', 'Grass Poison', 405, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/2.png'),
(3, 'Venusaur', 'Grass Poison', 525, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/3.png'),
(4, 'Charmander', 'Fire', 309, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/4.png'),
(5, 'Charmeleon', 'Fire', 405, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/5.png'),
(6, 'Charizard', 'Fire Flying', 534, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/6.png'),
(7, 'Squirtle', 'Water', 314, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/7.png'),
(8, 'Wartortle', 'Water', 405, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/8.png'),
(9, 'Blastoise', 'Water', 530, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/9.png'),
(10, 'Caterpie', 'Bug', 195, 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/10.png');

CREATE TABLE IF NOT EXISTS `user` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(50) UNIQUE NOT NULL,
    `password` VARCHAR(255) NOT NULL,               
    `flag` VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
INSERT INTO `user` (username, password, flag) VALUES ('ash', 'rayquaza', 'KCSC{Rayquaza_is_the_best}');

DELIMITER //

CREATE PROCEDURE Get_pkm(IN p_id VARCHAR(255))
BEGIN
    DECLARE v_sql TEXT;
    
    SET v_sql = CONCAT(
        'SELECT name, type, total_stat ',
        'FROM dex_pkm ',
        'WHERE ID = ''', p_id, ''''
    );
    

    SET @sql_statement = v_sql;
    PREPARE stmt FROM @sql_statement;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END //

DELIMITER //

CREATE PROCEDURE login(
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(255)
)
BEGIN
    SELECT flag 
    FROM `user` 
    WHERE username = p_username 
    AND password = p_password;
END //


DELIMITER ;