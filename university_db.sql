-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 12, 2026 at 03:46 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `university_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `evaluation`
--

CREATE TABLE `evaluation` (
  `id` bigint(20) NOT NULL,
  `noteds` double DEFAULT NULL,
  `note_finale` double DEFAULT NULL,
  `note_participation` double DEFAULT NULL,
  `note_projet` double DEFAULT NULL,
  `notetp` double DEFAULT NULL,
  `module_id` bigint(20) NOT NULL,
  `student_id` bigint(20) NOT NULL,
  `feedback` varchar(1000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `evaluation`
--

INSERT INTO `evaluation` (`id`, `noteds`, `note_finale`, `note_participation`, `note_projet`, `notetp`, `module_id`, `student_id`, `feedback`) VALUES
(4, 15, 14.75, 14, 15, 15, 1, 5, 'tres bien'),
(5, 14, 14, 14, 14, 14, 2, 6, 'bien');

-- --------------------------------------------------------

--
-- Table structure for table `module`
--

CREATE TABLE `module` (
  `id` bigint(20) NOT NULL,
  `hourly_volume` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `semester` varchar(255) DEFAULT NULL,
  `stream` varchar(255) DEFAULT NULL,
  `teacher_id` bigint(20) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `required_skills` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `module`
--

INSERT INTO `module` (`id`, `hourly_volume`, `name`, `semester`, `stream`, `teacher_id`, `description`, `required_skills`) VALUES
(1, 45, 'Architecture J2EE', 'S1', 'Génie Info', 1, NULL, ''),
(2, 0, 'Machine Learning', 'S2', 'Big Data', 2, NULL, '');

-- --------------------------------------------------------

--
-- Table structure for table `session`
--

CREATE TABLE `session` (
  `id` bigint(20) NOT NULL,
  `date` date DEFAULT NULL,
  `end_time` varchar(255) DEFAULT NULL,
  `room` varchar(255) DEFAULT NULL,
  `start_time` varchar(255) DEFAULT NULL,
  `target_group` varchar(255) DEFAULT NULL,
  `module_id` bigint(20) DEFAULT NULL,
  `teacher_id` bigint(20) DEFAULT NULL,
  `day_of_week` varchar(255) DEFAULT NULL,
  `group_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `session`
--

INSERT INTO `session` (`id`, `date`, `end_time`, `room`, `start_time`, `target_group`, `module_id`, `teacher_id`, `day_of_week`, `group_name`) VALUES
(1, NULL, '10:00', 'Salle 101', '08:00', NULL, 1, NULL, 'Lundi', 'G1'),
(3, NULL, '16:00', 'Salle 202', '14:00', NULL, 2, NULL, 'Mardi', 'G2');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` bigint(20) NOT NULL,
  `academic_level` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `group_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `stream` varchar(255) DEFAULT NULL,
  `skills` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `academic_level`, `email`, `first_name`, `group_name`, `last_name`, `stream`, `skills`) VALUES
(5, 'M1', 'mehdi.idrissi@student.ma', 'Mehdi', 'G1', 'Idrissi', '', ''),
(6, 'M1', 'sofia.mansouri@student.ma', 'Sofia', 'G2', 'Mansouri', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

CREATE TABLE `teacher` (
  `id` bigint(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `grade` varchar(255) DEFAULT NULL,
  `hourly_load` int(11) NOT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `specialty` varchar(255) DEFAULT NULL,
  `skills` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher`
--

INSERT INTO `teacher` (`id`, `email`, `first_name`, `grade`, `hourly_load`, `last_name`, `specialty`, `skills`) VALUES
(1, 'alice@univ.ma', 'Alice', 'Professeur', 20, 'Dupont', 'J2EE & Spring', 'Java, Spring Boot, SQL'),
(2, 'karim@univ.ma', 'Karim', 'Docteur', 15, 'Bennani', 'IA & Big Data', 'Python, TensorFlow');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` bigint(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) DEFAULT NULL,
  `username` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `password`, `role`, `username`) VALUES
(1, 'admin123', 'ADMIN', 'admin'),
(2, 'student123', 'STUDENT', 'student'),
(3, 'mehdi123', 'STUDENT', 'mehdi.idrissi@student.ma'),
(4, 'sofia123', 'STUDENT', 'sofia.mansouri@student.ma'),
(5, 'teacher123', 'TEACHER', 'alice@univ.ma'),
(7, 'teacher123', 'TEACHER', 'karim@univ.ma');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `evaluation`
--
ALTER TABLE `evaluation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK25y8ib97j47618xk7yl2od56s` (`module_id`),
  ADD KEY `FK7kip0jre1c2iw0xlown2ityx6` (`student_id`);

--
-- Indexes for table `module`
--
ALTER TABLE `module`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKjcywc2co0xhcq7tou943kmfoc` (`teacher_id`);

--
-- Indexes for table `session`
--
ALTER TABLE `session`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7vcm9xoec4eqifbkryow1dv1y` (`module_id`),
  ADD KEY `FKc58t0jaw2hy0utcp0ibau3xv4` (`teacher_id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_sb8bbouer5wak8vyiiy4pf2bx` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `evaluation`
--
ALTER TABLE `evaluation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `module`
--
ALTER TABLE `module`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `session`
--
ALTER TABLE `session`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `teacher`
--
ALTER TABLE `teacher`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `evaluation`
--
ALTER TABLE `evaluation`
  ADD CONSTRAINT `FK25y8ib97j47618xk7yl2od56s` FOREIGN KEY (`module_id`) REFERENCES `module` (`id`),
  ADD CONSTRAINT `FK7kip0jre1c2iw0xlown2ityx6` FOREIGN KEY (`student_id`) REFERENCES `student` (`id`);

--
-- Constraints for table `module`
--
ALTER TABLE `module`
  ADD CONSTRAINT `FKjcywc2co0xhcq7tou943kmfoc` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`id`);

--
-- Constraints for table `session`
--
ALTER TABLE `session`
  ADD CONSTRAINT `FK7vcm9xoec4eqifbkryow1dv1y` FOREIGN KEY (`module_id`) REFERENCES `module` (`id`),
  ADD CONSTRAINT `FKc58t0jaw2hy0utcp0ibau3xv4` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
