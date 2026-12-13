-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 13, 2026 at 07:06 AM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cs4a250111`
--

-- --------------------------------------------------------

--
-- Table structure for table `Announcement`
--

CREATE TABLE `Announcement` (
  `AnnouncementID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Message` varchar(255) NOT NULL,
  `PostedDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Announcement`
--

INSERT INTO `Announcement` (`AnnouncementID`, `Title`, `Message`, `PostedDate`) VALUES
(1, 'Database Lab 04 deadline', 'Submit your lab on the student portal by 11:59 PM on 18 March.', '2026-03-10'),
(2, 'Library opening hours', 'The library is now open until 9 PM on weekdays during exam season.', '2026-03-08'),
(3, 'New video lesson added', 'A new introduction to HTML and CSS video is now available in the media section.', '2026-03-05');

-- --------------------------------------------------------

--
-- Table structure for table `Course`
--

CREATE TABLE `Course` (
  `CourseID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Image` varchar(100) NOT NULL,
  `ImageAlt` varchar(150) NOT NULL,
  `LengthWeeks` int(11) NOT NULL,
  `LevelID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Course`
--

INSERT INTO `Course` (`CourseID`, `Title`, `Description`, `Image`, `ImageAlt`, `LengthWeeks`, `LevelID`) VALUES
(1, 'Web Development', 'Learn how to build web pages using HTML and CSS.', 'gall.jpg', 'Course picture for the Web Development module', 6, 1),
(2, 'Databases', 'Understand how data is stored and searched.', 'gall.jpg', 'Course picture for the Databases module', 5, 2),
(3, 'Networking', 'See how computers talk to each other.', 'gall.jpg', 'Course picture for the Networking module', 4, 1);

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_resources`
-- (See below for the actual view)
--
CREATE TABLE `course_resources` (
`CourseID` int(11)
,`CourseTitle` varchar(100)
,`Level` varchar(30)
,`ResourceTitle` varchar(150)
,`ResourceType` varchar(30)
,`FilePath` varchar(150)
);

-- --------------------------------------------------------

--
-- Table structure for table `Deadline`
--

CREATE TABLE `Deadline` (
  `DeadlineID` int(11) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `DueDate` date NOT NULL,
  `CourseID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Deadline`
--

INSERT INTO `Deadline` (`DeadlineID`, `Title`, `DueDate`, `CourseID`) VALUES
(1, 'Database Lab 04', '2026-03-18', 2),
(2, 'Web Project', '2026-03-25', 1),
(3, 'Networking Quiz', '2026-04-02', 3);

-- --------------------------------------------------------

--
-- Table structure for table `Level`
--

CREATE TABLE `Level` (
  `LevelID` int(11) NOT NULL,
  `LevelName` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Level`
--

INSERT INTO `Level` (`LevelID`, `LevelName`) VALUES
(3, 'Advanced'),
(1, 'Beginner'),
(2, 'Intermediate');

-- --------------------------------------------------------

--
-- Table structure for table `Resource`
--

CREATE TABLE `Resource` (
  `ResourceID` int(11) NOT NULL,
  `Title` varchar(150) NOT NULL,
  `FilePath` varchar(150) NOT NULL,
  `Caption` varchar(255) DEFAULT NULL,
  `CourseID` int(11) NOT NULL,
  `TypeID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Resource`
--

INSERT INTO `Resource` (`ResourceID`, `Title`, `FilePath`, `Caption`, `CourseID`, `TypeID`) VALUES
(1, 'Introduction to HTML and CSS', 'lesson.mp4', 'Video: Introduction to HTML and CSS, with background music.', 1, 1),
(2, 'Calm Study Music', 'study-music.mp3', 'Audio: Calm background music for studying.', 1, 2),
(3, 'HTML and CSS Handbook', 'html-css-handbook.pdf', 'Reference e-book for HTML and CSS.', 1, 3),
(4, 'SQL Basics Walkthrough', 'sql-basics.mp4', 'Video: Writing your first SQL queries.', 2, 1),
(5, 'Database Design Guide', 'db-design-guide.pdf', 'E-book covering keys and normalization.', 2, 3);

-- --------------------------------------------------------

--
-- Table structure for table `ResourceType`
--

CREATE TABLE `ResourceType` (
  `TypeID` int(11) NOT NULL,
  `TypeName` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `ResourceType`
--

INSERT INTO `ResourceType` (`TypeID`, `TypeName`) VALUES
(2, 'Audio'),
(3, 'E-book'),
(4, 'Past Paper'),
(1, 'Video');

-- --------------------------------------------------------

--
-- Table structure for table `Topic`
--

CREATE TABLE `Topic` (
  `TopicID` int(11) NOT NULL,
  `TopicName` varchar(100) NOT NULL,
  `CourseID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `Topic`
--

INSERT INTO `Topic` (`TopicID`, `TopicName`, `CourseID`) VALUES
(1, 'HTML basics', 1),
(2, 'CSS layouts', 1),
(3, 'Responsive design', 1),
(4, 'Tables and keys', 2),
(5, 'SQL queries', 2),
(6, 'Normalization', 2),
(7, 'IP addresses', 3),
(8, 'Protocols', 3),
(9, 'Network devices', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Announcement`
--
ALTER TABLE `Announcement`
  ADD PRIMARY KEY (`AnnouncementID`);

--
-- Indexes for table `Course`
--
ALTER TABLE `Course`
  ADD PRIMARY KEY (`CourseID`),
  ADD KEY `fk_course_level` (`LevelID`);

--
-- Indexes for table `Deadline`
--
ALTER TABLE `Deadline`
  ADD PRIMARY KEY (`DeadlineID`),
  ADD KEY `fk_deadline_course` (`CourseID`);

--
-- Indexes for table `Level`
--
ALTER TABLE `Level`
  ADD PRIMARY KEY (`LevelID`),
  ADD UNIQUE KEY `LevelName` (`LevelName`);

--
-- Indexes for table `Resource`
--
ALTER TABLE `Resource`
  ADD PRIMARY KEY (`ResourceID`),
  ADD KEY `fk_resource_course` (`CourseID`),
  ADD KEY `fk_resource_type` (`TypeID`);

--
-- Indexes for table `ResourceType`
--
ALTER TABLE `ResourceType`
  ADD PRIMARY KEY (`TypeID`),
  ADD UNIQUE KEY `TypeName` (`TypeName`);

--
-- Indexes for table `Topic`
--
ALTER TABLE `Topic`
  ADD PRIMARY KEY (`TopicID`),
  ADD KEY `fk_topic_course` (`CourseID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Announcement`
--
ALTER TABLE `Announcement`
  MODIFY `AnnouncementID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Course`
--
ALTER TABLE `Course`
  MODIFY `CourseID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Deadline`
--
ALTER TABLE `Deadline`
  MODIFY `DeadlineID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Level`
--
ALTER TABLE `Level`
  MODIFY `LevelID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Resource`
--
ALTER TABLE `Resource`
  MODIFY `ResourceID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ResourceType`
--
ALTER TABLE `ResourceType`
  MODIFY `TypeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Topic`
--
ALTER TABLE `Topic`
  MODIFY `TopicID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

-- --------------------------------------------------------

--
-- Structure for view `course_resources`
--
DROP TABLE IF EXISTS `course_resources`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cs4a250111`@`localhost` SQL SECURITY DEFINER VIEW `course_resources`  AS SELECT `c`.`CourseID` AS `CourseID`, `c`.`Title` AS `CourseTitle`, `l`.`LevelName` AS `Level`, `r`.`Title` AS `ResourceTitle`, `rt`.`TypeName` AS `ResourceType`, `r`.`FilePath` AS `FilePath` FROM (((`Course` `c` join `Level` `l` on(`c`.`LevelID` = `l`.`LevelID`)) join `Resource` `r` on(`c`.`CourseID` = `r`.`CourseID`)) join `ResourceType` `rt` on(`r`.`TypeID` = `rt`.`TypeID`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Course`
--
ALTER TABLE `Course`
  ADD CONSTRAINT `fk_course_level` FOREIGN KEY (`LevelID`) REFERENCES `Level` (`LevelID`);

--
-- Constraints for table `Deadline`
--
ALTER TABLE `Deadline`
  ADD CONSTRAINT `fk_deadline_course` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);

--
-- Constraints for table `Resource`
--
ALTER TABLE `Resource`
  ADD CONSTRAINT `fk_resource_course` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`),
  ADD CONSTRAINT `fk_resource_type` FOREIGN KEY (`TypeID`) REFERENCES `ResourceType` (`TypeID`);

--
-- Constraints for table `Topic`
--
ALTER TABLE `Topic`
  ADD CONSTRAINT `fk_topic_course` FOREIGN KEY (`CourseID`) REFERENCES `Course` (`CourseID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
