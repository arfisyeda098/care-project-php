-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 08, 2026 at 09:36 AM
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
-- Database: `care`
--

-- --------------------------------------------------------

--
-- Table structure for table `add_news`
--

CREATE TABLE `add_news` (
  `news_id` int(11) NOT NULL,
  `news_title` varchar(255) NOT NULL,
  `news_description` text NOT NULL,
  `news_link` varchar(255) DEFAULT NULL,
  `news_image` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `add_news`
--

INSERT INTO `add_news` (`news_id`, `news_title`, `news_description`, `news_link`, `news_image`, `created_at`) VALUES
(2, 'Flu Vaccine May Not Fully Meet the Moment This Year, but Healthcare Providers Must!', 'Despite a mismatch in the dominant strain and the flu vaccine this year, HCPs are still central in advising patients to receive shot, likely reducing severity of disease.', 'https://www.medscape.com/viewarticle/flu-vaccine-may-not-fully-meet-moment-this-year-healthcare-2025a10010qc', '1767345298_news.jpg', '2026-01-02 14:14:58'),
(3, 'Is Finnish Diabetes Care Meeting Patient Needs?', 'Real-world clinical data from Finland revealed that although diabetes and diabetic kidney disease were common, many patients missed recommended kidney screening and discontinued indicated treatments, resulting in underdiagnosis, inadequate monitoring, and a substantial healthcare burden.', 'https://www.medscape.com/viewarticle/finnish-diabetes-care-meeting-patient-needs-2025a10010k8', '1767345540_news.jpg', '2026-01-02 14:19:00'),
(4, 'Weight-Loss Interventions Linked to Decreased Psoriasis Severity and Improved Quality of Life', 'In a systematic review and meta-analysis, weight-loss interventions demonstrated clinically meaningful improvements in psoriasis severity and quality of life of patients.', 'https://www.medscape.com/viewarticle/weight-loss-interventions-linked-decreased-psoriasis-2025a10010n8?form=fpf', '1767345971_news.jfif', '2026-01-02 14:26:11');

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `appointment_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `availability_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`appointment_id`, `doctor_id`, `availability_id`, `patient_id`, `appointment_date`, `appointment_time`, `status`, `created_at`) VALUES
(1, 16, 4, 1, '2026-01-07', '17:00:00', 'Completed', '2026-01-05 09:12:48'),
(2, 22, 23, 2, '2026-01-11', '19:00:00', 'Pending', '2026-01-06 09:16:29'),
(3, 18, 18, 3, '2026-01-14', '18:00:00', 'Completed', '2026-01-07 10:04:13'),
(4, 18, 16, 3, '2026-01-12', '18:00:00', 'Cancelled', '2026-01-07 10:04:25'),
(5, 18, 18, 3, '2026-01-14', '18:30:00', 'Pending', '2026-01-07 10:04:33'),
(6, 18, 16, 3, '2026-01-12', '18:30:00', 'Pending', '2026-01-07 10:04:40'),
(7, 18, 20, 3, '2026-01-09', '17:00:00', 'Pending', '2026-01-07 10:05:07'),
(8, 18, 20, 3, '2026-01-09', '17:30:00', 'Cancelled', '2026-01-07 10:05:17'),
(9, 18, 20, 3, '2026-01-09', '18:30:00', 'Pending', '2026-01-07 10:05:22'),
(10, 18, 20, 3, '2026-01-09', '18:00:00', 'Completed', '2026-01-07 10:05:27'),
(11, 24, 28, 3, '2026-01-14', '16:00:00', 'Completed', '2026-01-07 10:28:02');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `city_Id` int(11) NOT NULL,
  `cityname` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`city_Id`, `cityname`) VALUES
(2, 'Lahore'),
(4, 'Peshawar'),
(5, 'KPK'),
(6, 'Karachi'),
(9, 'Faislabad ');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `contact_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `phone` varchar(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`contact_id`, `name`, `phone`, `email`, `message`, `created_at`) VALUES
(2, 'Ali Rizwaan', '03728343973', 'alirizwaan@gmail.com', 'Hi there! I wanted to ask about your services and availability for the upcoming project. Please let me know. Thanks!', '2025-12-31 20:07:10'),
(7, 'Javeria Noman', '03192783562', 'javerianoman@gmail.com', 'Hello, I would like to get more information about your medical services and appointment process. Please let me know the available timings. Thank you.', '2026-01-08 07:51:51'),
(8, 'Safdar Rehmaan', '03192783562', 'safdarrehmaan@gmail.com', 'Hi, I want to book an appointment with a specialist. Kindly guide me about the procedure and required details.', '2026-01-08 07:53:42'),
(9, 'Syed Rumaisha Adeel', '03236479786', 'Srumaisa@gmail.com', 'Hello CARE team, I am facing an issue while accessing my account. Please assist me at your earliest convenience.', '2026-01-08 07:54:28'),
(10, 'Muhammad Kamran', '03387529342', 'uhammadkamran@gmail.com', 'I recently visited your clinic and had a good experience. Just wanted to appreciate the professional staff and services.', '2026-01-08 07:55:52');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doctor_id` int(11) NOT NULL,
  `doctor_name` varchar(150) NOT NULL,
  `address` text NOT NULL,
  `phone` varchar(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `city_Id` int(11) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `biography` text DEFAULT NULL,
  `specialization` varchar(150) DEFAULT NULL,
  `qualification` varchar(200) DEFAULT NULL,
  `treatment` varchar(200) DEFAULT NULL,
  `experience` varchar(50) DEFAULT NULL,
  `consultation_address` varchar(255) DEFAULT NULL,
  `languages` varchar(150) DEFAULT NULL,
  `consultation_fee` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doctor_id`, `doctor_name`, `address`, `phone`, `email`, `city_Id`, `profile_image`, `created_at`, `biography`, `specialization`, `qualification`, `treatment`, `experience`, `consultation_address`, `languages`, `consultation_fee`) VALUES
(14, 'Areeba Zaman', 'Urdu bazaar', '03192783562', 'areebazaman@gmail.com', 2, 'doc_695024634512d.jpg', '2025-12-24 14:59:43', 'Dr. Areeba Zaman is a compassionate and highly attentive general physician with a strong focus on preventive healthcare and early diagnosis. She believes in educating patients about healthy lifestyles and managing chronic illnesses effectively. Her calm approach and clear communication help patients feel comfortable and confident in their treatment plans.', 'General Medicine', 'MBBS', 'Fever & Infections | Diabetes Management | Blood Pressure Control | Gastrointestinal Issues | General Health Checkups', '5 Years of Clinical Experience', 'Masood Hospital, Garden Town', 'Urdu, English', 1800),
(16, 'Zafar shaikh', 'Model colony', '03236479786', 'zafarshaikh1@gmail.com', 6, '1767463151_zafar_shaikh.jpg', '2025-12-24 15:16:27', 'Dr. Zafar Shaikh is a board-certified dermatologist with over a decade of experience in diagnosing and treating a wide range of skin conditions. She specializes in acne management, skin cancer prevention, and advanced cosmetic procedures. Dr. Rothman is known for her patient-centered approach, combining evidence-based medicine with the latest dermatological technologies to deliver personalized care. She regularly participates in clinical research and has published articles in peer-reviewed dermatology journals.', ' Medical, Cosmetic & Surgical Dermatology', 'medical degree (MBBS/MD/DO)', 'Dermatology', '14 Years', 'DHA Phase 2 City Hospital ', 'English, Spanish', 2500),
(17, 'Syed Maroof', 'Shahre faisal', '03801939280', 'syedmaroof@gmail.com', 9, 'doc_6950226792180.jpg', '2025-12-25 10:21:49', 'Dr. Syed Maroof is an experienced orthopedic specialist dealing with bone, joint, and muscle disorders. He has extensive experience in treating fractures, arthritis, and sports injuries. His goal is to restore mobility and improve quality of life using both surgical and non-surgical treatment approaches.', 'Orthopedics', 'MBBS | MS (Orthopedics)', 'Joint Pain Treatment | Fracture Management | Arthritis Care | Back Pain Treatment | Sports Injuries', '9 Years of Clinical Experience', 'Faisal Orthopedic & Trauma Center, D-Ground, Faisalabad', 'Urdu, English', 2800),
(18, 'Umar Ali', 'Shahre faisal', '03801939280', 'umarali@gmail.com', 4, 'doc_695023c1b393e.jpg', '2025-12-25 10:32:01', 'Dr. Umar Ali is a qualified ENT specialist providing comprehensive care for ear, nose, and throat conditions. He is known for accurate diagnosis and patient-friendly treatment plans. His expertise includes managing infections, hearing issues, and sinus-related problems using modern medical techniques.', 'ENT (Ear, Nose & Throat)', 'MBBS | FCPS (ENT)', 'Ear Infections | Sinusitis | Tonsillitis | Hearing Disorders | Nasal Blockage', '8 Years of Clinical Experience', 'ENT & Hearing Care Clinic, Murree Road, Rawalpindi', 'Urdu, English', 2300),
(19, 'Shairel Isaac', 'Dha phase ii', '03877897049', 'shairelisaac@gmail.com', 6, '1767605295_shairel_isaac.jpg', '2025-12-27 18:41:11', 'Dr. Shairel Isaac is a dedicated and experienced cardiologist with a strong focus on patient-centered care. She specializes in diagnosing and treating complex heart conditions using modern, evidence-based medical practices. Her approach emphasizes prevention, accurate diagnosis, and long-term heart health management.', 'Cardiology (Heart Specialist)', 'MBBS | FCPS (Cardiology) | Fellowship in Interventional Cardiology', 'Heart Disease Management | Hypertension (High Blood Pressure) | Angiography & Angioplasty | Heart Failure Treatment | ECG, Echocardiography | Cholesterol & Cardiac Risk Assessment', '12+ Years of Clinical Experience', 'National Heart Center, Block 7, PECHS, Karachi', 'English | Urdu | French', 5000),
(20, 'Muhammad Adnaan khan', 'Dera Ismail Khan', '03675376238', 'adnaankhan@gmail.com', 5, '1767197382_Asadullah_khan.jpg', '2025-12-31 11:05:09', 'Dr. Muhammad Adnaan Khan is a dedicated and patient-focused medical practitioner with a growing interest in cardiology and general medical care. He is known for his careful diagnostic approach and commitment to providing affordable healthcare services, especially in semi-urban and rural areas. Dr. Adnaan emphasizes early detection of heart-related conditions and promotes lifestyle modifications alongside medical treatment to improve long-term patient outcomes.', 'Cardiology (General & Preventive Cardiac Care)', 'MBBS', 'Hypertension Management | Basic Cardiac Care | Chest Pain Evaluation | ECG Monitoring | Minor Surgical Procedures', '16 years clinical Experience', 'District Health & Cardiac Care Clinic, Main GT Road, Khyber Pakhtunkhwa (KPK)', 'Urdu, English, German, Pashto', 2000),
(22, 'Areesha anwar', 'Model town, karachi', '03746583453', 'areeshaanwar@gmail.com', 6, 'doc_695b8c6e8acc4.jpg', '2026-01-05 10:03:26', 'Dr. Aresha Anwar is an experienced neurologist specializing in the diagnosis and treatment of nervous system disorders. She provides compassionate care for patients with headaches, epilepsy, stroke, and neurodegenerative conditions, focusing on personalized treatment and rehabilitation.\r\n\r\n', 'Neurology / Brain & Nerve Specialist', 'MBBS  FCPS (Neurology) | Certification in Neurophysiology', 'Migraine & Headache Management  Epilepsy & Seizure Disorders  Stroke & Post-Stroke Rehabilitation  Multiple Sclerosis  Parkinson’s & Neurodegenerative Disorders | Neurodiagnostic Tests (EEG, EMG)', '7+ Years of Clinical Experience', 'NeuroCare Clinic, Block 5, Clifton, Karachi', 'English, Urdu', 3500);

-- --------------------------------------------------------

--
-- Table structure for table `doctor_availability`
--

CREATE TABLE `doctor_availability` (
  `availability_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `service_type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_availability`
--

INSERT INTO `doctor_availability` (`availability_id`, `doctor_id`, `day_of_week`, `start_time`, `end_time`, `service_type`, `created_at`) VALUES
(1, 16, 'Friday', '14:00:00', '18:00:00', 'OPD', '2025-12-31 19:41:52'),
(2, 16, 'Saturday', '19:00:00', '21:00:00', 'OPD', '2025-12-31 19:45:14'),
(4, 16, 'Wednesday', '15:00:00', '19:00:00', 'OPD', '2026-01-03 18:01:06'),
(5, 19, 'Tuesday', '16:00:00', '21:00:00', 'OPD', '2026-01-05 09:28:54'),
(6, 19, 'Sunday', '17:00:00', '19:00:00', 'Online', '2026-01-05 09:29:21'),
(7, 22, 'Friday', '15:00:00', '18:00:00', 'OPD', '2026-01-05 10:12:37'),
(8, 22, 'Wednesday', '15:00:00', '18:00:00', 'OPD', '2026-01-05 10:13:13'),
(9, 14, 'Monday', '14:00:00', '17:00:00', 'OPD', '2026-01-06 08:07:16'),
(10, 14, 'Tuesday', '14:00:00', '17:00:00', 'OPD', '2026-01-06 08:07:46'),
(11, 14, 'Saturday', '15:00:00', '17:00:00', 'Online', '2026-01-06 08:08:08'),
(12, 14, 'Sunday', '15:00:00', '17:00:00', 'Online', '2026-01-06 08:08:32'),
(13, 17, 'Wednesday', '16:00:00', '19:00:00', 'OPD', '2026-01-06 08:20:31'),
(14, 17, 'Thursday', '16:00:00', '19:00:00', 'OPD', '2026-01-06 08:21:16'),
(15, 17, 'Friday', '18:00:00', '20:00:00', 'Online', '2026-01-06 08:21:51'),
(16, 18, 'Monday', '18:00:00', '20:00:00', 'Online', '2026-01-06 08:27:29'),
(17, 18, 'Tuesday', '18:00:00', '20:00:00', 'Online', '2026-01-06 08:28:04'),
(18, 18, 'Wednesday', '18:00:00', '20:00:00', 'Online', '2026-01-06 08:28:37'),
(19, 18, 'Thursday', '14:00:00', '17:00:00', 'OPD', '2026-01-06 08:29:05'),
(20, 18, 'Friday', '17:00:00', '19:00:00', 'OPD', '2026-01-06 08:29:32'),
(21, 19, 'Monday', '16:00:00', '21:00:00', 'OPD', '2026-01-06 08:30:52'),
(22, 22, 'Thursday', '15:00:00', '18:00:00', 'OPD', '2026-01-06 08:34:39'),
(23, 22, 'Sunday', '17:00:00', '20:00:00', 'Online', '2026-01-06 08:35:16'),
(24, 20, 'Wednesday', '14:00:00', '19:00:00', 'OPD', '2026-01-06 08:41:37'),
(25, 20, 'Thursday', '14:00:00', '19:00:00', 'OPD', '2026-01-06 08:41:56'),
(26, 20, 'Saturday', '14:00:00', '19:00:00', 'OPD', '2026-01-06 08:42:24'),
(27, 20, 'Sunday', '14:00:00', '17:00:00', 'Online', '2026-01-06 08:42:59');

-- --------------------------------------------------------

--
-- Table structure for table `management`
--

CREATE TABLE `management` (
  `manage_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','doctor') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `management`
--

INSERT INTO `management` (`manage_id`, `doctor_id`, `email`, `password`, `role`, `created_at`) VALUES
(6, NULL, 'admincare@gmail.com', '$2y$10$bzvFXo9GhN2FKjZ9q9194OH3QPHPMhv0ZoqvUMa5NpfdpDs6reLae', 'admin', '2025-12-22 07:45:48'),
(15, 14, 'areebazaman@gmail.com', '$2y$10$s9.AORfwwx16atkw3nsbj.N3yT6f4IRLvVEqLCzNYH143tfgJ0rTm', 'doctor', '2025-12-24 14:46:36'),
(18, 16, 'zafarshaikh@gmail.com', '$2y$10$P.5fOo1Ms567ScgmE1vY1u1bIkMl8rFWycAFJV7.ZSPM/6IgVOSTi', 'doctor', '2025-12-24 15:16:27'),
(19, 17, 'syedmaroof@gmail.com', '$2y$10$nYPd1K3IeT8oAO6KE4MwieY1O.qbhi0dmIVIlBLLHVltnsLqkDe/6', 'doctor', '2025-12-25 10:21:49'),
(20, 18, 'umarali@gmail.com', '$2y$10$EMMFt1BXv0/u8W5KTf67CefiHVFH/Ei55zYTY9ojtANSux6A9eUoC', 'doctor', '2025-12-25 10:32:01'),
(21, 19, 'shairelisaac@gmail.com', '$2y$10$ubx5fPHsuh58nRZIyu34.uSXibnvL6khOftVRk9TZtAZ1YRHv9SyW', 'doctor', '2025-12-27 18:41:11'),
(22, 20, 'adnaankhan@gmail.com', '$2y$10$D6IgikJwl3bQXATOZWWfq.iwYzbIODPTDkXdAeoDeGvRLBKDg181K', 'doctor', '2025-12-31 11:05:09'),
(24, 22, 'areeshaanwar@gmail.com', '$2y$10$vMliX0tB8qIuAVOmHwDx2ejogXMuIaMnmMCf.L/4/ipS6d33DKgMO', 'doctor', '2026-01-05 10:03:26');

-- --------------------------------------------------------

--
-- Table structure for table `medical_information`
--

CREATE TABLE `medical_information` (
  `medical_id` int(11) NOT NULL,
  `disease` varchar(255) NOT NULL,
  `prevention` text DEFAULT NULL,
  `cure` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_information`
--

INSERT INTO `medical_information` (`medical_id`, `disease`, `prevention`, `cure`, `created_at`) VALUES
(5, 'Skin Rash', 'Maintain proper skin hygiene and keep the skin clean and dry and also avoid known allergens, harsh chemicals, and excessive heat or moisture.', 'Use prescribed topical creams such as antifungal, antibacterial, or steroid ointments and shuld consult a doctor if the rash persists, spreads, or becomes painful.', '2026-01-05 07:51:56'),
(6, 'Common Cold', 'Wash hands frequently and avoid close contact with infected people.\r\nMaintain strong immunity by eating healthy food and staying hydrated.', 'Take proper rest and drink warm fluids to relieve symptoms.\r\nUse prescribed medicines if symptoms worsen or last longer.', '2026-01-05 07:55:28'),
(7, 'Food Poisoning', 'Eat freshly cooked food and avoid unhygienic street food and Drink clean, filtered water and wash hands before meals.', 'Stay hydrated by drinking oral rehydration solutions and fluids and Consult a doctor if symptoms are severe or continue for more than two days.', '2026-01-05 07:58:10');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `contact` varchar(15) NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `full_name`, `email`, `password`, `city`, `contact`, `gender`, `created_at`) VALUES
(1, 'Syeda ifra Anwar', 'arfisyeda@gmail.com', '$2y$10$17JJP2nKN23PCozupN1XZuzEkQfZg/i1K6DqFJEIZ2eqTxLo0Mwqy', 'karachi', '03873492389', 'Female', '2026-01-05 09:11:25'),
(2, 'Manal Zehra', 'manalzehra@gmail.com', '$2y$10$aUYFDqfTEmXigkQMrCaksOZ8QgCU1K3hh02unYfFzexmIGNW.deFa', 'KPK', '03121384293', 'Female', '2026-01-06 08:59:54'),
(3, 'Muhammad Ali', 'ali@gmail.com', '$2y$10$KWtdGjmUl1GRBOKHimH6vu/DqMUICFnAuxooQteADLY0zbgut0foW', 'Faislabad', '03192783562', 'Female', '2026-01-07 10:00:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `add_news`
--
ALTER TABLE `add_news`
  ADD PRIMARY KEY (`news_id`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`appointment_id`),
  ADD UNIQUE KEY `unique_slot` (`doctor_id`,`availability_id`,`appointment_date`,`appointment_time`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`city_Id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`contact_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doctor_id`),
  ADD KEY `city_Id` (`city_Id`);

--
-- Indexes for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD PRIMARY KEY (`availability_id`),
  ADD KEY `fk_doctor_availability` (`doctor_id`);

--
-- Indexes for table `management`
--
ALTER TABLE `management`
  ADD PRIMARY KEY (`manage_id`),
  ADD KEY `fk_doctor` (`doctor_id`);

--
-- Indexes for table `medical_information`
--
ALTER TABLE `medical_information`
  ADD PRIMARY KEY (`medical_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `add_news`
--
ALTER TABLE `add_news`
  MODIFY `news_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `city_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doctor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  MODIFY `availability_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `management`
--
ALTER TABLE `management`
  MODIFY `manage_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `medical_information`
--
ALTER TABLE `medical_information`
  MODIFY `medical_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_ibfk_2` FOREIGN KEY (`city_Id`) REFERENCES `cities` (`city_Id`);

--
-- Constraints for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD CONSTRAINT `fk_doctor_availability` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_Id`) ON DELETE CASCADE;

--
-- Constraints for table `management`
--
ALTER TABLE `management`
  ADD CONSTRAINT `fk_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`doctor_Id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
