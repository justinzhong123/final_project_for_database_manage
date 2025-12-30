-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- 主機： localhost
-- 產生時間： 2025 年 12 月 30 日 03:13
-- 伺服器版本： 10.4.28-MariaDB
-- PHP 版本： 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 資料庫： `CinemaDB`
--

-- --------------------------------------------------------

--
-- 資料表結構 `CinemaHall`
--

CREATE TABLE `CinemaHall` (
  `hall_id` int(11) NOT NULL,
  `hall_type` varchar(50) NOT NULL,
  `location` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `CinemaHall`
--

INSERT INTO `CinemaHall` (`hall_id`, `hall_type`, `location`) VALUES
(1, '標準廳', '1號廳'),
(2, 'IMAX廳', '2號廳'),
(3, '3D廳', '3號廳');

-- --------------------------------------------------------

--
-- 資料表結構 `Member`
--

CREATE TABLE `Member` (
  `member_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `birthday` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `Member`
--

INSERT INTO `Member` (`member_id`, `name`, `phone`, `birthday`) VALUES
(1, '王小明', '0912345678', '1995-03-15'),
(2, '陳美麗', '0987654321', '2001-11-20'),
(3, '鐘士鈞', '0907629650', '2006-06-19'),
(4, '柯文哲', '0988666444', '2050-03-02'),
(5, '李建華', '0900123456', '1990-01-15'),
(6, '張藥律', '0900111222', '1985-03-20');

-- --------------------------------------------------------

--
-- 資料表結構 `Movie`
--

CREATE TABLE `Movie` (
  `movie_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `duration` int(11) NOT NULL,
  `rating` varchar(10) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `Movie`
--

INSERT INTO `Movie` (`movie_id`, `title`, `duration`, `rating`, `description`) VALUES
(1, '沙丘：第二部', 167, '保護級', '保羅亞崔迪的故事來到下一個篇章，他將與瑟曦和弗瑞曼人聯手，對毀滅他家族的陰謀者展開報復。'),
(2, '哥吉拉與金剛：新帝國', 115, '保護級', '傳奇的怪獸哥吉拉與金剛再度聯手，對抗來自地心深處的巨大威脅。'),
(3, '功夫熊貓4', 94, '普遍級', '阿波將成為和平谷的精神領袖，他必須尋找並訓練下一位神龍大俠。'),
(4, '王Aden大跳一波', 110, '保護級', '我原本想在最後要大跳一波'),
(5, '星際大戰首部曲', 150, '普遍級', '宇宙版刀劍神域'),
(6, '大喜臨門3', 120, '保護級', '豬大哥還活著\n');

-- --------------------------------------------------------

--
-- 資料表結構 `Seat`
--

CREATE TABLE `Seat` (
  `seat_id` int(11) NOT NULL,
  `row_num` int(11) NOT NULL,
  `col_num` int(11) NOT NULL,
  `hall_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `Seat`
--

INSERT INTO `Seat` (`seat_id`, `row_num`, `col_num`, `hall_id`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 1),
(3, 1, 3, 1),
(4, 1, 4, 1),
(5, 1, 5, 1),
(6, 2, 1, 1),
(7, 2, 2, 1),
(8, 2, 3, 1),
(9, 2, 4, 1),
(10, 2, 5, 1),
(11, 3, 1, 1),
(12, 3, 2, 1),
(13, 3, 3, 1),
(14, 3, 4, 1),
(15, 3, 5, 1),
(16, 4, 1, 1),
(17, 4, 2, 1),
(18, 4, 3, 1),
(19, 4, 4, 1),
(20, 4, 5, 1),
(21, 5, 1, 1),
(22, 5, 2, 1),
(23, 5, 3, 1),
(24, 5, 4, 1),
(25, 5, 5, 1),
(26, 1, 1, 2),
(27, 1, 2, 2),
(28, 1, 3, 2),
(29, 1, 4, 2),
(30, 1, 5, 2),
(31, 1, 6, 2),
(32, 2, 1, 2),
(33, 2, 2, 2),
(34, 2, 3, 2),
(35, 2, 4, 2),
(36, 2, 5, 2),
(37, 2, 6, 2),
(38, 3, 1, 2),
(39, 3, 2, 2),
(40, 3, 3, 2),
(41, 3, 4, 2),
(42, 3, 5, 2),
(43, 3, 6, 2),
(44, 4, 1, 2),
(45, 4, 2, 2),
(46, 4, 3, 2),
(47, 4, 4, 2),
(48, 4, 5, 2),
(49, 4, 6, 2),
(50, 5, 1, 2),
(51, 5, 2, 2),
(52, 5, 3, 2),
(53, 5, 4, 2),
(54, 5, 5, 2),
(55, 5, 6, 2),
(56, 6, 1, 2),
(57, 6, 2, 2),
(58, 6, 3, 2),
(59, 6, 4, 2),
(60, 6, 5, 2),
(61, 6, 6, 2);

-- --------------------------------------------------------

--
-- 資料表結構 `Showtime`
--

CREATE TABLE `Showtime` (
  `show_id` int(11) NOT NULL,
  `show_date` date NOT NULL,
  `show_time` time NOT NULL,
  `price` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `hall_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `Showtime`
--

INSERT INTO `Showtime` (`show_id`, `show_date`, `show_time`, `price`, `movie_id`, `hall_id`) VALUES
(1, '2025-12-28', '14:00:00', 250, 1, 2),
(2, '2025-12-28', '17:00:00', 250, 1, 2),
(3, '2025-12-28', '19:00:00', 220, 2, 1),
(4, '2025-12-28', '21:00:00', 220, 2, 1),
(6, '2025-12-31', '23:50:00', 600, 4, 2),
(7, '2025-12-31', '22:30:00', 800, 5, 2),
(8, '2025-01-15', '11:00:00', 500, 6, 1);

-- --------------------------------------------------------

--
-- 資料表結構 `Ticket`
--

CREATE TABLE `Ticket` (
  `ticket_id` int(11) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'booked',
  `purchase_time` datetime NOT NULL,
  `member_id` int(11) DEFAULT NULL,
  `show_id` int(11) NOT NULL,
  `seat_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 傾印資料表的資料 `Ticket`
--

INSERT INTO `Ticket` (`ticket_id`, `status`, `purchase_time`, `member_id`, `show_id`, `seat_id`) VALUES
(1, 'booked', '2025-12-27 10:30:00', 1, 1, 28),
(2, 'booked', '2025-12-27 10:32:00', 1, 1, 29),
(3, 'booked', '2025-12-28 19:09:47', NULL, 2, 58),
(4, 'canceled', '2025-12-28 23:50:25', 3, 3, 14),
(5, 'canceled', '2025-12-28 23:53:07', 3, 6, 34),
(6, 'canceled', '2025-12-28 23:53:07', 3, 6, 35),
(7, 'canceled', '2025-12-28 23:53:07', 3, 6, 37),
(8, 'booked', '2025-12-29 11:11:48', 3, 6, 36),
(9, 'canceled', '2025-12-28 23:53:07', 3, 6, 33),
(10, 'canceled', '2025-12-28 23:53:07', 3, 6, 32),
(11, 'canceled', '2025-12-29 10:01:03', 3, 6, 44),
(12, 'canceled', '2025-12-29 10:10:09', 3, 3, 15),
(13, 'canceled', '2025-12-29 10:15:02', 3, 3, 24),
(14, 'booked', '2025-12-29 10:15:02', 3, 3, 23),
(15, 'booked', '2025-12-29 10:27:19', 1, 6, 26),
(16, 'canceled', '2025-12-29 10:53:46', 3, 6, 45),
(17, 'booked', '2025-12-29 11:11:48', 3, 6, 46),
(18, 'canceled', '2025-12-29 10:53:46', 3, 6, 47),
(19, 'booked', '2025-12-29 11:04:39', 6, 7, 60),
(20, 'booked', '2025-12-29 11:04:39', 6, 7, 61),
(27, 'booked', '2025-12-29 11:11:48', 3, 6, 50),
(28, 'booked', '2025-12-29 11:11:48', 3, 6, 42),
(29, 'booked', '2025-12-29 11:11:48', 3, 6, 39),
(30, 'booked', '2025-12-29 11:12:17', 6, 6, 60),
(31, 'booked', '2025-12-29 11:12:17', 6, 6, 61),
(32, 'canceled', '2025-12-29 16:54:16', 3, 6, 59),
(33, 'booked', '2025-12-29 16:54:16', 3, 6, 53),
(34, 'booked', '2025-12-29 16:54:16', 3, 6, 54),
(35, 'booked', '2025-12-29 16:54:16', 3, 6, 55),
(36, 'booked', '2025-12-29 16:56:02', 3, 8, 3);

--
-- 已傾印資料表的索引
--

--
-- 資料表索引 `CinemaHall`
--
ALTER TABLE `CinemaHall`
  ADD PRIMARY KEY (`hall_id`);

--
-- 資料表索引 `Member`
--
ALTER TABLE `Member`
  ADD PRIMARY KEY (`member_id`);

--
-- 資料表索引 `Movie`
--
ALTER TABLE `Movie`
  ADD PRIMARY KEY (`movie_id`);

--
-- 資料表索引 `Seat`
--
ALTER TABLE `Seat`
  ADD PRIMARY KEY (`seat_id`),
  ADD KEY `hall_id` (`hall_id`);

--
-- 資料表索引 `Showtime`
--
ALTER TABLE `Showtime`
  ADD PRIMARY KEY (`show_id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `hall_id` (`hall_id`);

--
-- 資料表索引 `Ticket`
--
ALTER TABLE `Ticket`
  ADD PRIMARY KEY (`ticket_id`),
  ADD UNIQUE KEY `unique_show_seat` (`show_id`,`seat_id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `seat_id` (`seat_id`);

--
-- 在傾印的資料表使用自動遞增(AUTO_INCREMENT)
--

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `CinemaHall`
--
ALTER TABLE `CinemaHall`
  MODIFY `hall_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `Member`
--
ALTER TABLE `Member`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `Movie`
--
ALTER TABLE `Movie`
  MODIFY `movie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `Seat`
--
ALTER TABLE `Seat`
  MODIFY `seat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `Showtime`
--
ALTER TABLE `Showtime`
  MODIFY `show_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- 使用資料表自動遞增(AUTO_INCREMENT) `Ticket`
--
ALTER TABLE `Ticket`
  MODIFY `ticket_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- 已傾印資料表的限制式
--

--
-- 資料表的限制式 `Seat`
--
ALTER TABLE `Seat`
  ADD CONSTRAINT `seat_ibfk_1` FOREIGN KEY (`hall_id`) REFERENCES `CinemaHall` (`hall_id`);

--
-- 資料表的限制式 `Showtime`
--
ALTER TABLE `Showtime`
  ADD CONSTRAINT `showtime_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `Movie` (`movie_id`),
  ADD CONSTRAINT `showtime_ibfk_2` FOREIGN KEY (`hall_id`) REFERENCES `CinemaHall` (`hall_id`);

--
-- 資料表的限制式 `Ticket`
--
ALTER TABLE `Ticket`
  ADD CONSTRAINT `ticket_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `Member` (`member_id`),
  ADD CONSTRAINT `ticket_ibfk_2` FOREIGN KEY (`show_id`) REFERENCES `Showtime` (`show_id`),
  ADD CONSTRAINT `ticket_ibfk_3` FOREIGN KEY (`seat_id`) REFERENCES `Seat` (`seat_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
