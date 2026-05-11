-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Maj 12, 2026 at 12:20 AM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `aplikacja_egzaminacyjna`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `exams`
--

CREATE TABLE `exams` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`id`, `title`, `created_at`) VALUES
(1, 'Egzamin Zawodowy: INF.02 & INF.03', '2026-04-30 06:23:09');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `options`
--

CREATE TABLE `options` (
  `id` int(11) NOT NULL,
  `question_id` int(11) DEFAULT NULL,
  `option_text` text NOT NULL,
  `match_text` text DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `question_id`, `option_text`, `match_text`, `is_correct`) VALUES
(1, 1, 'tracert', NULL, 1),
(2, 1, 'ipconfig', NULL, 0),
(3, 1, 'nslookup', NULL, 0),
(4, 1, 'netstat', NULL, 0),
(5, 2, 'zmiany uprawnień do pliku', NULL, 0),
(6, 2, 'zmiany właściciela pliku', NULL, 1),
(7, 2, 'skopiowania pliku', NULL, 0),
(8, 2, 'przeniesienia pliku', NULL, 0),
(9, 3, '16 bitów', NULL, 0),
(10, 3, '32 bitów', NULL, 1),
(11, 3, '64 bitów', NULL, 0),
(12, 3, '128 bitów', NULL, 0),
(13, 4, 'karta sieciowa', NULL, 0),
(14, 4, 'przełącznik', NULL, 0),
(15, 4, 'router', NULL, 1),
(16, 4, 'koncentrator', NULL, 0),
(17, 5, '255.0.0.0', NULL, 0),
(18, 5, '255.255.0.0', NULL, 0),
(19, 5, '255.255.255.0', NULL, 1),
(20, 5, '255.255.255.255', NULL, 0),
(21, 6, 'SATA', NULL, 0),
(22, 6, 'PCIe (lub dedykowane gniazdo M.2)', NULL, 1),
(23, 6, 'AGP', NULL, 0),
(24, 6, 'IDE', NULL, 0),
(25, 7, 'ulotna, tracąca dane po zaniku napięcia', NULL, 0),
(26, 7, 'nieulotna, przechowująca dane po zaniku napięcia', NULL, 1),
(27, 7, 'wirtualna, tworzona na dysku twardym', NULL, 0),
(28, 7, 'podręczna procesora (Cache)', NULL, 0),
(29, 8, '&lt;link&gt;', NULL, 0),
(30, 8, '&lt;a&gt;', NULL, 1),
(31, 8, '&lt;href&gt;', NULL, 0),
(32, 8, '&lt;nav&gt;', NULL, 0),
(33, 9, 'kropki (.)', NULL, 0),
(34, 9, 'gwiazdki (*)', NULL, 0),
(35, 9, 'hasha (#)', NULL, 1),
(36, 9, 'dolara ($)', NULL, 0),
(37, 10, 'INSERT INTO', NULL, 1),
(38, 10, 'UPDATE', NULL, 0),
(39, 10, 'ALTER TABLE', NULL, 0),
(40, 10, 'SELECT', NULL, 0),
(41, 11, 'nawiązania połączenia z bazą danych MySQL', NULL, 1),
(42, 11, 'zamknięcia połączenia z bazą danych', NULL, 0),
(43, 11, 'wykonania zapytania do bazy danych', NULL, 0),
(44, 11, 'obsługi błędów połączenia', NULL, 0),
(45, 12, 'document.write()', NULL, 0),
(46, 12, 'console.log()', NULL, 1),
(47, 12, 'window.alert()', NULL, 0),
(48, 12, 'System.out.println()', NULL, 0),
(49, 13, 'klucz główny i klucz obcy', NULL, 1),
(50, 13, 'tylko klucze główne', NULL, 0),
(51, 13, 'tylko indeksy', NULL, 0),
(52, 13, 'perspektywy (widoki)', NULL, 0),
(53, 14, 'POST', NULL, 0),
(54, 14, 'GET', NULL, 1),
(55, 14, 'ACTION', NULL, 0),
(56, 14, 'SUBMIT', NULL, 0),
(57, 15, 'for', NULL, 0),
(58, 15, 'while', NULL, 0),
(59, 15, 'do...while', NULL, 1),
(60, 15, 'foreach', NULL, 0),
(61, 16, 'DNS', NULL, 0),
(62, 16, 'DHCP', NULL, 1),
(63, 16, 'FTP', NULL, 0),
(64, 16, 'HTTP', NULL, 0),
(65, 17, 'skanowania dysku w poszukiwaniu wirusów', NULL, 0),
(66, 17, 'sprawdzania integralności chronionych plików systemowych', NULL, 1),
(67, 17, 'defragmentacji dysku twardego', NULL, 0),
(68, 17, 'formatowania partycji systemowej', NULL, 0),
(69, 18, 'sortowania wyników', NULL, 0),
(70, 18, 'grupowania wierszy mających te same wartości', NULL, 1),
(71, 18, 'filtrowania wierszy przed grupowaniem', NULL, 0),
(72, 18, 'filtrowania grup po użyciu funkcji agregującej', NULL, 0),
(73, 19, 'listy nieuporządkowanej (punktowanej)', NULL, 0),
(74, 19, 'listy uporządkowanej (numerowanej)', NULL, 1),
(75, 19, 'tabeli', NULL, 0),
(76, 19, 'odnośnika', NULL, 0),
(77, 20, 'urządzenie jest wyłączone przez użytkownika', NULL, 0),
(78, 20, 'brakuje sterowników lub urządzenie działa niepoprawnie', NULL, 1),
(79, 20, 'urządzenie działa prawidłowo, ale jest stare', NULL, 0),
(80, 20, 'system pobiera aktualizacje', NULL, 0),
(81, 21, 'DROP', NULL, 1),
(82, 21, 'DELETE', NULL, 0),
(83, 21, 'REMOVE', NULL, 0),
(84, 21, 'TRUNCATE', NULL, 0),
(85, 22, 'all', NULL, 1),
(86, 22, 'release', NULL, 0),
(87, 22, 'renew', NULL, 0),
(88, 22, 'flushdns', NULL, 0),
(89, 23, 'radius', NULL, 1),
(90, 23, 'style', NULL, 0),
(91, 23, 'color', NULL, 0),
(92, 23, 'width', NULL, 0),
(93, 24, 'SESSION', NULL, 1),
(94, 24, 'POST', NULL, 0),
(95, 24, 'GET', NULL, 0),
(96, 24, 'COOKIE', NULL, 0),
(97, 25, 'RJ-45', NULL, 1),
(98, 25, 'RJ-11', NULL, 0),
(99, 25, 'BNC', NULL, 0),
(100, 25, 'HDMI', NULL, 0),
(101, 26, 'FTP (File Transfer Protocol)', 'Port 21', 0),
(102, 26, 'SSH (Secure Shell)', 'Port 22', 0),
(103, 26, 'HTTP (Hypertext Transfer Protocol)', 'Port 80', 0),
(104, 26, 'HTTPS (HTTP Secure)', 'Port 443', 0),
(105, 27, 'SELECT', 'DML (Data Manipulation Language)', 0),
(106, 27, 'CREATE TABLE', 'DDL (Data Definition Language)', 0),
(107, 27, 'GRANT', 'DCL (Data Control Language)', 0),
(108, 27, 'START TRANSACTION', 'TCL (Transaction Control Language)', 0),
(109, 28, 'chmod', 'Zmiana praw dostępu do pliku', 0),
(110, 28, 'mkdir', 'Tworzenie nowego katalogu', 0),
(111, 28, 'rm', 'Usuwanie plików i katalogów', 0),
(112, 28, 'pwd', 'Wyświetlenie ścieżki bieżącego katalogu', 0),
(113, 29, 'HTML', 'Opis struktury i semantyki strony WWW', 0),
(114, 29, 'CSS', 'Formatowanie wyglądu i układu strony WWW', 0),
(115, 29, 'JavaScript', 'Skrypty wykonywane po stronie klienta (przeglądarki)', 0),
(116, 29, 'PHP', 'Skrypty wykonywane po stronie serwera WWW', 0),
(117, 30, 'Błąd 404', 'Nie znaleziono żądanego zasobu (Not Found)', 0),
(118, 30, 'Błąd 403', 'Odmowa dostępu do zasobu (Forbidden)', 0),
(119, 30, 'Błąd 500', 'Wewnętrzny błąd serwera (Internal Server Error)', 0),
(120, 30, 'Błąd 200', 'Żądanie zakończone sukcesem (OK)', 0),
(121, 31, 'Warstwa fizyczna', '1', 0),
(122, 31, 'Warstwa łącza danych', '2', 0),
(123, 31, 'Warstwa sieciowa', '3', 0),
(124, 31, 'Warstwa transportowa', '4', 0),
(125, 32, '&lt;!DOCTYPE html&gt;', '1', 0),
(126, 32, '&lt;html&gt;', '2', 0),
(127, 32, '&lt;head&gt;', '3', 0),
(128, 32, '&lt;body&gt;', '4', 0),
(129, 33, 'mysqli_connect(...)', '1', 0),
(130, 33, 'mysqli_query(...)', '2', 0),
(131, 33, 'mysqli_fetch_array(...)', '3', 0),
(132, 33, 'mysqli_close(...)', '4', 0),
(133, 34, 'Biało-pomarańczowy', '1', 0),
(134, 34, 'Pomarańczowy', '2', 0),
(135, 34, 'Biało-zielony', '3', 0),
(136, 34, 'Niebieski', '4', 0),
(137, 35, 'Zewnętrzny arkusz stylów', '1', 0),
(138, 35, 'Wewnętrzny arkusz stylów (w sekcji head)', '2', 0),
(139, 35, 'Styl wpisany bezpośrednio w linii (inline)', '3', 0),
(140, 35, 'Deklaracja !important', '4', 0);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `exam_id` int(11) DEFAULT NULL,
  `question_type` varchar(50) NOT NULL,
  `content` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `exam_id`, `question_type`, `content`) VALUES
(1, 1, 'quiz', 'Aby w systemie operacyjnym Windows sprawdzić trasę pakietów do określonego hosta docelowego, należy użyć polecenia:'),
(2, 1, 'quiz', 'Polecenie chown w systemie Linux służy do:'),
(3, 1, 'quiz', 'Adres IPv4 składa się z:'),
(4, 1, 'quiz', 'Urządzenie pracujące w trzeciej warstwie modelu OSI, służące do łączenia różnych sieci komputerowych, to:'),
(5, 1, 'quiz', 'Jaka jest domyślna maska podsieci dla adresu IP klasy C?'),
(6, 1, 'quiz', 'Aby na płycie głównej zamontować dysk twardy ze złączem M.2, płyta ta musi być wyposażona w interfejs:'),
(7, 1, 'quiz', 'Pamięć ROM (Read-Only Memory) to pamięć:'),
(8, 1, 'quiz', 'W języku HTML do utworzenia odnośnika hipertekstowego służy znacznik:'),
(9, 1, 'quiz', 'W kaskadowych arkuszach stylów (CSS), selektor identyfikatora poprzedza się znakiem:'),
(10, 1, 'quiz', 'Instrukcja języka SQL służąca do wprowadzania nowych danych do tabeli to:'),
(11, 1, 'quiz', 'Funkcja mysqli_connect() w języku PHP służy do:'),
(12, 1, 'quiz', 'Aby w języku JavaScript wypisać tekst w konsoli przeglądarki, używa się metody:'),
(13, 1, 'quiz', 'W relacyjnej bazie danych, do połączenia tabel wykorzystuje się:'),
(14, 1, 'quiz', 'Metoda przesyłania danych z formularza HTML, w której dane są doklejane do adresu URL i widoczne dla użytkownika, to:'),
(15, 1, 'quiz', 'Pętlą w języku PHP, która zawsze wykona się co najmniej jeden raz, niezależnie od spełnienia warunku, jest:'),
(16, 1, 'quiz', 'Wskaż skrót oznaczający protokół dynamicznego konfigurowania hostów w sieci IP:'),
(17, 1, 'quiz', 'Polecenie sfc /scannow w systemie Windows służy do:'),
(18, 1, 'quiz', 'Klauzula GROUP BY w języku SQL jest używana w celu:'),
(19, 1, 'quiz', 'Znacznik &lt;ol&gt; w języku HTML służy do utworzenia:'),
(20, 1, 'quiz', 'Jeżeli w menedżerze urządzeń przy ikonie urządzenia widnieje żółty wykrzyknik, oznacza to że:'),
(21, 1, 'select', 'W języku SQL do usunięcia struktury tabeli używa się polecenia: ___ TABLE nazwa_tabeli;'),
(22, 1, 'select', 'Polecenie systemu Windows wyświetlające pełną konfigurację interfejsów sieciowych to ipconfig z przełącznikiem /___ .'),
(23, 1, 'select', 'Właściwość CSS służąca do ustawienia zaokrąglenia rogów elementu to border-___ .'),
(24, 1, 'select', 'W języku PHP superglobalna tablica używana do przechowywania zmiennych sesyjnych to $____ .'),
(25, 1, 'select', 'Złącze wykorzystywane do podłączenia skrętki komputerowej w sieciach Ethernet to ___ .'),
(26, 1, 'connect_matcher', 'CKE: Dopasuj protokół sieciowy do jego domyślnego portu TCP:'),
(27, 1, 'connect_matcher', 'CKE: Dopasuj polecenie języka SQL do jego odpowiedniej kategorii:'),
(28, 1, 'connect_matcher', 'CKE: Dopasuj polecenie systemu Linux do jego działania:'),
(29, 1, 'connect_matcher', 'CKE: Dopasuj technologię internetową do jej głównego zastosowania:'),
(30, 1, 'connect_matcher', 'CKE: Dopasuj typ błędu do komunikatu protokołu HTTP:'),
(31, 1, 'drag_and_drop', 'CKE: Ułóż warstwy modelu odniesienia OSI w kolejności od najniższej (warstwa 1) do najwyższej (warstwa 4):'),
(32, 1, 'drag_and_drop', 'CKE: Ułóż w prawidłowej kolejności znaczniki struktury dokumentu HTML5:'),
(33, 1, 'drag_and_drop', 'CKE: Ułóż polecenia w kolejności wykonywania typowego zapytania w języku PHP i MySQLi:'),
(34, 1, 'drag_and_drop', 'CKE: Ułóż kolory przewodów w standardzie T568B dla złącza RJ-45 (piny od 1 do 4):'),
(35, 1, 'drag_and_drop', 'CKE: Ułóż kolejność elementów kaskadowości w CSS od tego o najniższym do tego o NAJWYŻSZYM priorytecie:');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`);

--
-- Indeksy dla tabeli `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `exam_id` (`exam_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `exams`
--
ALTER TABLE `exams`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `options`
--
ALTER TABLE `options`
  ADD CONSTRAINT `options_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
