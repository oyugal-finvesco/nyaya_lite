-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 20, 2025 at 08:42 AM
-- Server version: 8.0.44-0ubuntu0.22.04.1
-- PHP Version: 8.1.2-1ubuntu2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: nyaya_lite
--

-- --------------------------------------------------------

--
-- Table structure for table audit_logs
--

CREATE TABLE audit_logs (
  log_id bigint NOT NULL,
  case_id int DEFAULT NULL,
  actor_id int NOT NULL,
  action_type varchar(100) NOT NULL,
  details json DEFAULT NULL,
  timestamp timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table audit_logs
--

INSERT INTO audit_logs (log_id, case_id, actor_id, action_type, details, timestamp) VALUES
(1, 101, 1, 'DOCUMENT_UPLOAD_LOCAL', '{\"size\": 2044651, \"filename\": \"1766124998806-147433184.jpg\"}', '2025-12-19 06:16:39');

-- --------------------------------------------------------

--
-- Table structure for table cases
--

CREATE TABLE cases (
  case_id int NOT NULL,
  firm_id int NOT NULL,
  case_title varchar(255) NOT NULL,
  status varchar(50) DEFAULT 'OPEN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table cases
--

INSERT INTO cases (case_id, firm_id, case_title, status) VALUES
(101, 1, 'Land Dispute: Survey 45/A', 'OPEN'),
(102, 1, 'Corporate Merger: TechCorp', 'IN_PROGRESS');

-- --------------------------------------------------------

--
-- Table structure for table documents
--

CREATE TABLE documents (
  doc_id int NOT NULL,
  case_id int NOT NULL,
  uploaded_by int NOT NULL,
  s3_key varchar(255) NOT NULL,
  location text,
  is_verified tinyint(1) DEFAULT '0',
  upload_date timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table documents
--

INSERT INTO documents (doc_id, case_id, uploaded_by, s3_key, location, is_verified, upload_date) VALUES
(1, 101, 1, '1766124998806-147433184.jpg', '/uploads/1766124998806-147433184.jpg', 0, '2025-12-19 06:16:39');

-- --------------------------------------------------------

--
-- Table structure for table firms
--

CREATE TABLE firms (
  firm_id int NOT NULL,
  firm_name varchar(255) NOT NULL,
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table firms
--

INSERT INTO firms (firm_id, firm_name, created_at) VALUES
(1, 'Nyayasiddhi Legal Partners', '2025-12-18 14:09:16');

-- --------------------------------------------------------

--
-- Table structure for table tasks
--

CREATE TABLE tasks (
  task_id int NOT NULL,
  case_id int NOT NULL,
  assigned_to int NOT NULL,
  description text NOT NULL,
  status enum('OPEN','IN_PROGRESS','CLOSED') DEFAULT 'OPEN',
  priority enum('HIGH','MEDIUM','LOW') DEFAULT 'MEDIUM'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table tasks
--

INSERT INTO tasks (task_id, case_id, assigned_to, description, status, priority) VALUES
(1, 101, 1, 'Collect survey maps from revenue office', 'OPEN', 'HIGH'),
(2, 101, 1, 'Verify encumbrance certificate dates', 'IN_PROGRESS', 'MEDIUM'),
(3, 101, 1, 'Scan and upload initial affidavits', 'OPEN', 'LOW'),
(4, 101, 1, 'Visit site for physical verification', 'OPEN', 'HIGH'),
(5, 101, 1, 'Draft response to notice', 'CLOSED', 'MEDIUM'),
(6, 101, 2, 'Review final settlement offer', 'OPEN', 'HIGH'),
(7, 101, 2, 'Approve billing invoice for Q1', 'CLOSED', 'LOW'),
(8, 102, 1, 'Background check on TechCorp directors', 'OPEN', 'MEDIUM');

-- --------------------------------------------------------

--
-- Table structure for table users
--

CREATE TABLE users (
  user_id int NOT NULL,
  firm_id int NOT NULL,
  email varchar(255) NOT NULL,
  password_hash varchar(255) NOT NULL,
  role enum('PARTNER','ASSOCIATE','JUNIOR') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table users
--

INSERT INTO users (user_id, firm_id, email, password_hash, role) VALUES
(1, 1, 'junior@lawfirm.com', '$2b$10$Ur0uYsxpEDGa3vwmi3NqCuAGJYulI7lC1xTDsakbgFL2ZsDTqxZde', 'JUNIOR'),
(2, 1, 'partner@lawfirm.com', '$2b$10$Ur0uYsxpEDGa3vwmi3NqCuAGJYulI7lC1xTDsakbgFL2ZsDTqxZde', 'PARTNER');

--
-- Indexes for dumped tables
--

--
-- Indexes for table audit_logs
--
ALTER TABLE audit_logs
  ADD PRIMARY KEY (log_id),
  ADD KEY actor_id (actor_id);

--
-- Indexes for table cases
--
ALTER TABLE cases
  ADD PRIMARY KEY (case_id),
  ADD KEY firm_id (firm_id);

--
-- Indexes for table documents
--
ALTER TABLE documents
  ADD PRIMARY KEY (doc_id),
  ADD KEY case_id (case_id);

--
-- Indexes for table firms
--
ALTER TABLE firms
  ADD PRIMARY KEY (firm_id);

--
-- Indexes for table tasks
--
ALTER TABLE tasks
  ADD PRIMARY KEY (task_id),
  ADD KEY case_id (case_id),
  ADD KEY assigned_to (assigned_to);

--
-- Indexes for table users
--
ALTER TABLE users
  ADD PRIMARY KEY (user_id),
  ADD UNIQUE KEY email (email),
  ADD KEY firm_id (firm_id);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table audit_logs
--
ALTER TABLE audit_logs
  MODIFY log_id bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table cases
--
ALTER TABLE cases
  MODIFY case_id int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table documents
--
ALTER TABLE documents
  MODIFY doc_id int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table firms
--
ALTER TABLE firms
  MODIFY firm_id int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table tasks
--
ALTER TABLE tasks
  MODIFY task_id int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table users
--
ALTER TABLE users
  MODIFY user_id int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table audit_logs
--
ALTER TABLE audit_logs
  ADD CONSTRAINT audit_logs_ibfk_1 FOREIGN KEY (actor_id) REFERENCES users (user_id);

--
-- Constraints for table cases
--
ALTER TABLE cases
  ADD CONSTRAINT cases_ibfk_1 FOREIGN KEY (firm_id) REFERENCES firms (firm_id);

--
-- Constraints for table documents
--
ALTER TABLE documents
  ADD CONSTRAINT documents_ibfk_1 FOREIGN KEY (case_id) REFERENCES cases (case_id);

--
-- Constraints for table tasks
--
ALTER TABLE tasks
  ADD CONSTRAINT tasks_ibfk_1 FOREIGN KEY (case_id) REFERENCES cases (case_id),
  ADD CONSTRAINT tasks_ibfk_2 FOREIGN KEY (assigned_to) REFERENCES users (user_id);

--
-- Constraints for table users
--
ALTER TABLE users
  ADD CONSTRAINT users_ibfk_1 FOREIGN KEY (firm_id) REFERENCES firms (firm_id);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
