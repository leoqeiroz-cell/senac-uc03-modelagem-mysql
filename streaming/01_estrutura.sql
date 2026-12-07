-- Executar uma vez em base nova. Não remove bases existentes.
-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema 
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema 
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `uc03_streaming` DEFAULT CHARACTER SET utf8mb4 ;
USE `uc03_streaming` ;

-- -----------------------------------------------------
-- Table `uc03_streaming`.`Endereço`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `uc03_streaming`.`Endereço` (
  `id_Endereço` INT NOT NULL,
  `rua` VARCHAR(100) NULL,
  `número` VARCHAR(10) NULL,
  `cidade` VARCHAR(60) NULL,
  `estado` VARCHAR(30) NULL,
  `cep` VARCHAR(9) NULL,
  PRIMARY KEY (`id_Endereço`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `uc03_streaming`.`usuario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `uc03_streaming`.`usuario` (
  `id_usuario` INT NOT NULL,
  `nome` VARCHAR(100) NULL,
  `email` VARCHAR(100) NULL,
  `cpf` VARCHAR(14) NULL,
  `endereco_id` INT NOT NULL,
  PRIMARY KEY (`id_usuario`),
  INDEX `fk_usuario_Endereço1_idx` (`endereco_id` ASC) VISIBLE,
  CONSTRAINT `fk_usuario_Endereço1`
    FOREIGN KEY (`endereco_id`)
    REFERENCES `uc03_streaming`.`Endereço` (`id_Endereço`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `uc03_streaming`.`estudio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `uc03_streaming`.`estudio` (
  `id_studio` INT NOT NULL,
  `nome` VARCHAR(100) NULL,
  PRIMARY KEY (`id_studio`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `uc03_streaming`.`conteudo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `uc03_streaming`.`conteudo` (
  `id_conteudo` INT NOT NULL,
  `titulo` VARCHAR(150) NULL,
  `genero` VARCHAR(50) NULL,
  `ano` INT NULL,
  `estudio_id` INT NOT NULL,
  PRIMARY KEY (`id_conteudo`),
  INDEX `fk_conteudo_estudio1_idx` (`estudio_id` ASC) VISIBLE,
  CONSTRAINT `fk_conteudo_estudio1`
    FOREIGN KEY (`estudio_id`)
    REFERENCES `uc03_streaming`.`estudio` (`id_studio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `uc03_streaming`.`visualização`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `uc03_streaming`.`visualização` (
  `id_visualizacao` INT NOT NULL,
  `usuario_id` INT NOT NULL,
  `conteudo_id` INT NOT NULL,
  `tempo` INT NULL,
  PRIMARY KEY (`id_visualizacao`),
  INDEX `fk_visualização_usuario_idx` (`usuario_id` ASC) VISIBLE,
  INDEX `fk_visualização_conteudo1_idx` (`conteudo_id` ASC) VISIBLE,
  CONSTRAINT `fk_visualização_usuario`
    FOREIGN KEY (`usuario_id`)
    REFERENCES `uc03_streaming`.`usuario` (`id_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_visualização_conteudo1`
    FOREIGN KEY (`conteudo_id`)
    REFERENCES `uc03_streaming`.`conteudo` (`id_conteudo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
