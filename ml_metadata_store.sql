CREATE DATABASE  IF NOT EXISTS `ml_metadata_store_082226` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ml_metadata_store_082226`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ml_metadata_store_082226
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `datasets`
--

DROP TABLE IF EXISTS `datasets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `datasets` (
  `dataset_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `source` varchar(150) DEFAULT NULL,
  `row_count` int DEFAULT NULL,
  `version` varchar(20) NOT NULL,
  PRIMARY KEY (`dataset_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `datasets`
--

LOCK TABLES `datasets` WRITE;
/*!40000 ALTER TABLE `datasets` DISABLE KEYS */;
INSERT INTO `datasets` VALUES (1,'churn_training_set','internal_crm_export',50000,'v1'),(2,'churn_training_set','internal_crm_export',62000,'v2'),(3,'fraud_transactions_set','payment_data_warehouse',120000,'v1');
/*!40000 ALTER TABLE `datasets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `embedding_jobs`
--

DROP TABLE IF EXISTS `embedding_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `embedding_jobs` (
  `job_id` int NOT NULL AUTO_INCREMENT,
  `model_id` int DEFAULT NULL,
  `source_dataset` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `pipeline_id` int DEFAULT NULL,
  PRIMARY KEY (`job_id`),
  KEY `model_id` (`model_id`),
  KEY `pipeline_id` (`pipeline_id`),
  CONSTRAINT `embedding_jobs_ibfk_1` FOREIGN KEY (`model_id`) REFERENCES `embedding_models` (`model_id`),
  CONSTRAINT `embedding_jobs_ibfk_2` FOREIGN KEY (`pipeline_id`) REFERENCES `pipelines` (`pipeline_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `embedding_jobs`
--

LOCK TABLES `embedding_jobs` WRITE;
/*!40000 ALTER TABLE `embedding_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `embedding_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `embedding_metadata`
--

DROP TABLE IF EXISTS `embedding_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `embedding_metadata` (
  `embedding_id` int NOT NULL AUTO_INCREMENT,
  `job_id` int DEFAULT NULL,
  `source_record_id` varchar(100) DEFAULT NULL,
  `vector_store_location` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`embedding_id`),
  KEY `job_id` (`job_id`),
  CONSTRAINT `embedding_metadata_ibfk_1` FOREIGN KEY (`job_id`) REFERENCES `embedding_jobs` (`job_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `embedding_metadata`
--

LOCK TABLES `embedding_metadata` WRITE;
/*!40000 ALTER TABLE `embedding_metadata` DISABLE KEYS */;
/*!40000 ALTER TABLE `embedding_metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `embedding_models`
--

DROP TABLE IF EXISTS `embedding_models`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `embedding_models` (
  `model_id` int NOT NULL AUTO_INCREMENT,
  `model_nane` varchar(100) NOT NULL,
  `provider` varchar(50) DEFAULT NULL,
  `dimension` int DEFAULT NULL,
  `version` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`model_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `embedding_models`
--

LOCK TABLES `embedding_models` WRITE;
/*!40000 ALTER TABLE `embedding_models` DISABLE KEYS */;
/*!40000 ALTER TABLE `embedding_models` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `experiments`
--

DROP TABLE IF EXISTS `experiments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `experiments` (
  `experiment_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `created_by` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`experiment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `experiments`
--

LOCK TABLES `experiments` WRITE;
/*!40000 ALTER TABLE `experiments` DISABLE KEYS */;
INSERT INTO `experiments` VALUES (1,'Customer Churn Prediction','reubel','2026-06-01 09:00:00'),(2,'Fraud Detection Model','reubel','2026-06-15 10:30:00');
/*!40000 ALTER TABLE `experiments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hyperparameters`
--

DROP TABLE IF EXISTS `hyperparameters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hyperparameters` (
  `hyperparam_id` int NOT NULL AUTO_INCREMENT,
  `run_id` int NOT NULL,
  `param_name` varchar(50) NOT NULL,
  `param_value` varchar(50) NOT NULL,
  PRIMARY KEY (`hyperparam_id`),
  KEY `run_id` (`run_id`),
  CONSTRAINT `hyperparameters_ibfk_1` FOREIGN KEY (`run_id`) REFERENCES `training_runs` (`run_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hyperparameters`
--

LOCK TABLES `hyperparameters` WRITE;
/*!40000 ALTER TABLE `hyperparameters` DISABLE KEYS */;
INSERT INTO `hyperparameters` VALUES (1,1,'penalty','12'),(2,1,'C','1.0'),(3,1,'solver','lbfgs'),(4,2,'n_estimators','100'),(5,2,'max_depth','10'),(6,3,'n_estimators','200'),(7,3,'max_depth','15'),(8,3,'min_samples_split','4'),(9,4,'n_estimators','150'),(10,4,'learning_rate','0.1'),(11,4,'max_depth','6'),(12,5,'n_estimators','300'),(13,5,'max_depth','12'),(14,5,'min_samples_split','2'),(15,6,'learning_rate','0.001'),(16,6,'batch_size','64'),(17,6,'epochs','50');
/*!40000 ALTER TABLE `hyperparameters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metrics`
--

DROP TABLE IF EXISTS `metrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metrics` (
  `metric_id` int NOT NULL AUTO_INCREMENT,
  `run_id` int NOT NULL,
  `metric_name` varchar(50) NOT NULL,
  `metric_value` decimal(10,4) NOT NULL,
  `logged_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`metric_id`),
  KEY `run_id` (`run_id`),
  CONSTRAINT `metrics_ibfk_1` FOREIGN KEY (`run_id`) REFERENCES `training_runs` (`run_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metrics`
--

LOCK TABLES `metrics` WRITE;
/*!40000 ALTER TABLE `metrics` DISABLE KEYS */;
INSERT INTO `metrics` VALUES (1,1,'accuracy',0.8123,'2026-06-02 09:15:00'),(2,1,'precision',0.7890,'2026-06-02 09:15:00'),(3,1,'recall',0.7456,'2026-06-02 09:15:00'),(4,3,'accuracy',0.8734,'2026-06-03 09:40:00'),(5,3,'precision',0.8512,'2026-06-03 09:40:00'),(6,3,'recall',0.8299,'2026-06-03 09:40:00'),(7,4,'accuracy',0.8921,'2026-06-04 09:50:00'),(8,4,'precision',0.8804,'2026-06-04 09:50:00'),(9,4,'recall',0.8650,'2026-06-04 09:50:00'),(10,5,'accuracy',0.9432,'2026-06-16 09:30:00'),(11,5,'precision',0.9210,'2026-06-16 09:30:00'),(12,5,'recall',0.8890,'2026-06-16 09:30:00'),(13,6,'accuracy',0.9567,'2026-06-17 11:00:00'),(14,6,'precision',0.9345,'2026-06-17 11:00:00'),(15,6,'recall',0.9120,'2026-06-17 11:00:00');
/*!40000 ALTER TABLE `metrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `models`
--

DROP TABLE IF EXISTS `models`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `models` (
  `model_id` int NOT NULL AUTO_INCREMENT,
  `experiment_id` int NOT NULL,
  `model_name` varchar(100) NOT NULL,
  `algorithm_type` varchar(50) NOT NULL,
  PRIMARY KEY (`model_id`),
  KEY `experiment_id` (`experiment_id`),
  CONSTRAINT `models_ibfk_1` FOREIGN KEY (`experiment_id`) REFERENCES `experiments` (`experiment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `models`
--

LOCK TABLES `models` WRITE;
/*!40000 ALTER TABLE `models` DISABLE KEYS */;
INSERT INTO `models` VALUES (1,1,'churn_logreg_baseline','Logistic Regression'),(2,1,'churn_random_forest','Random Forest'),(3,1,'churn_xgboost','XGBoost'),(4,2,'fraud_random_forest','Random Forest'),(5,2,'fraud_neural_net','Neural Network');
/*!40000 ALTER TABLE `models` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pipeline_runs`
--

DROP TABLE IF EXISTS `pipeline_runs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pipeline_runs` (
  `run_id` int NOT NULL AUTO_INCREMENT,
  `pipeline_id` int DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `triggered_by` varchar(50) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  PRIMARY KEY (`run_id`),
  KEY `pipeline_id` (`pipeline_id`),
  CONSTRAINT `pipeline_runs_ibfk_1` FOREIGN KEY (`pipeline_id`) REFERENCES `pipelines` (`pipeline_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipeline_runs`
--

LOCK TABLES `pipeline_runs` WRITE;
/*!40000 ALTER TABLE `pipeline_runs` DISABLE KEYS */;
/*!40000 ALTER TABLE `pipeline_runs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pipeline_steps`
--

DROP TABLE IF EXISTS `pipeline_steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pipeline_steps` (
  `step_id` int NOT NULL AUTO_INCREMENT,
  `run_id` int DEFAULT NULL,
  `step_name` varchar(100) DEFAULT NULL,
  `step_order` int DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `duration_seconds` int DEFAULT NULL,
  `error_message` text,
  PRIMARY KEY (`step_id`),
  KEY `run_id` (`run_id`),
  CONSTRAINT `pipeline_steps_ibfk_1` FOREIGN KEY (`run_id`) REFERENCES `pipeline_runs` (`run_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipeline_steps`
--

LOCK TABLES `pipeline_steps` WRITE;
/*!40000 ALTER TABLE `pipeline_steps` DISABLE KEYS */;
/*!40000 ALTER TABLE `pipeline_steps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pipelines`
--

DROP TABLE IF EXISTS `pipelines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pipelines` (
  `pipeline_id` int NOT NULL AUTO_INCREMENT,
  `pipeline_name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`pipeline_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipelines`
--

LOCK TABLES `pipelines` WRITE;
/*!40000 ALTER TABLE `pipelines` DISABLE KEYS */;
/*!40000 ALTER TABLE `pipelines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `training_runs`
--

DROP TABLE IF EXISTS `training_runs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `training_runs` (
  `run_id` int NOT NULL AUTO_INCREMENT,
  `model_id` int NOT NULL,
  `dataset_id` int NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `error_message` text,
  PRIMARY KEY (`run_id`),
  KEY `model_id` (`model_id`),
  KEY `dataset_id` (`dataset_id`),
  CONSTRAINT `training_runs_ibfk_1` FOREIGN KEY (`model_id`) REFERENCES `models` (`model_id`),
  CONSTRAINT `training_runs_ibfk_2` FOREIGN KEY (`dataset_id`) REFERENCES `datasets` (`dataset_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `training_runs`
--

LOCK TABLES `training_runs` WRITE;
/*!40000 ALTER TABLE `training_runs` DISABLE KEYS */;
INSERT INTO `training_runs` VALUES (1,1,1,'2026-06-02 09:00:00','2026-06-02 09:15:00','completed',NULL),(2,2,1,'2026-06-02 10:00:00','2026-06-02 10:05:00','failed',NULL),(3,2,2,'2026-06-03 09:00:00','2026-06-03 09:40:00','completed',NULL),(4,3,2,'2026-06-04 09:00:00','2026-06-04 09:50:00','completed',NULL),(5,4,3,'2026-06-16 09:00:00','2026-06-16 09:30:00','completed',NULL),(6,5,3,'2026-06-17 09:00:00','2026-06-17 11:00:00','completed',NULL);
/*!40000 ALTER TABLE `training_runs` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10 17:59:02
