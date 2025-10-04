create database dbBiblioteca;
use dbBiblioteca;

create table Usuarios(
id int primary key auto_increment,
nome varchar(100),
email varchar(100),
senha_hash varchar(255),
role enum ("Bibiotecario","Admin"),
ativo tinyint(1) Default 1,
criado_em datetime default current_timestamp
);


DELIMITER $$

DROP PROCEDURE IF EXISTS sp_usuario_criar $$
CREATE PROCEDURE sp_usuario_criar (
    IN p_nome VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_senha_hash VARCHAR(255),
    IN p_role VARCHAR(20)  -- precisa ser VARCHAR, não ENUM
)
BEGIN
    INSERT INTO Usuarios (nome, email, senha_Hash, role, ativo, criado_Em)
    VALUES (p_nome, p_email, p_senha_hash, p_role, 1, NOW());
END $$

DELIMITER ;

-- Exemplo de uso (ATENÇÃO: role deve ser 'Adm', não 'Admin')
CALL sp_usuario_criar(
    'Henrique Admin',
    'Henrique@biblioteca.com',
    '$1234',
    'Admin'
);

CREATE TABLE editora (
	id INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(150) NOT NULL,
	criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE genero (
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 nome VARCHAR(100) NOT NULL,
	 criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE autor (
	 id INT PRIMARY KEY AUTO_INCREMENT,
	 nome VARCHAR(150) NOT NULL,
	criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



delimiter $$
DROP PROCEDURE IF EXISTS sp_editora_criar $$
CREATE PROCEDURE sp_editora_criar (
	IN p_nome VARCHAR(150)
)
BEGIN 
	INSERT INTO editora (nome)
    VALUE (p_nome);
END;$$

delimiter ;


delimiter $$
DROP PROCEDURE IF EXISTS sp_genero_criar $$
CREATE PROCEDURE sp_genero_criar (
	IN p_nome VARCHAR(100)
)
BEGIN 
	INSERT INTO genero (nome)
    VALUE (p_nome);
END;$$
delimiter ;

delimiter $$
DROP PROCEDURE IF EXISTS sp_autor_criar $$
CREATE PROCEDURE sp_autor_criar (
	IN p_nome VARCHAR(150)
)
BEGIN 
	INSERT INTO autor (nome)
    VALUE (p_nome);
END;$$
delimiter ;


CREATE TABLE livros (
id INT PRIMARY KEY AUTO_INCREMENT,
titulo VARCHAR(200),
autor int,
editora int,
genero int,
ano int,
isbn VARCHAR(32),
quantidade_total INT,
quantidade_disponivel INT,
criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE livros
ADD CONSTRAINT fk_livros_autor
FOREIGN KEY (autor) REFERENCES autor(id),
ADD CONSTRAINT fk_livros_editora
FOREIGN KEY (editora) REFERENCES editora(id),
ADD CONSTRAINT fk_livros_genero
FOREIGN KEY (genero) REFERENCES genero(id);