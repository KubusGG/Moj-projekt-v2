<?php
// Ustawiamy nagłówki, żeby przeglądarka wiedziała, że wysyłamy dane JSON
header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');

// Dane do logowania do bazy (domyślne dla XAMPP)
$host = 'localhost';
$user = 'root';
$pass = '';
$db   = 'aplikacja_egzaminacyjna';

// Połączenie z bazą
$conn = new mysqli($host, $user, $pass, $db);

// Sprawdzamy, czy połączenie się udało
if ($conn->connect_error) {
    die(json_encode(["error" => "Błąd połączenia z bazą: " . $conn->connect_error]));
}

// Ustawiamy polskie znaki
$conn->set_charset("utf8mb4");

// Zapytanie SQL - pobieramy wszystkie pytania dla egzaminu o ID = 1
$sql = "SELECT id, question_type, content FROM questions WHERE exam_id = 1";
$result = $conn->query($sql);

$examData = [];

if ($result->num_rows > 0) {
    // Przechodzimy przez każde pytanie
    while($row = $result->fetch_assoc()) {
        $questionId = $row['id'];
        
        // Dla każdego pytania pobieramy jego opcje odpowiedzi z drugiej tabeli
        $sql_options = "SELECT id, option_text, match_text, is_correct FROM options WHERE question_id = $questionId";
        $optionsResult = $conn->query($sql_options);
        
        $options = [];
        while($opt = $optionsResult->fetch_assoc()) {
            // Zamieniamy 0/1 z bazy na true/false dla JavaScriptu
            $opt['is_correct'] = (bool)$opt['is_correct']; 
            $options[] = $opt;
        }
        
        // Doklejamy opcje do pytania
        $row['options'] = $options;
        $examData[] = $row;
    }
}

// Zwracamy wszystko jako ładny pakiet JSON
echo json_encode($examData, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);

$conn->close();
?>