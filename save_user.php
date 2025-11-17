<?php
// save_user.php
// Endpoint simples para salvar usuário e senha (hash) no MySQL.
// CONFIGURE: altere as variáveis abaixo conforme seu ambiente (XAMPP, WAMP, LAMP, etc.)
$db_host = '127.0.0.1';
$db_user = 'root';
$db_pass = ''; // coloque a senha do seu MySQL aqui
$db_name = 'demo_app';

header('Content-Type: application/json; charset=utf-8');

// Permitir apenas POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['ok' => false, 'message' => 'Use POST']);
    exit;
}

$username = isset($_POST['username']) ? trim($_POST['username']) : '';
$password = isset($_POST['password']) ? $_POST['password'] : '';

if ($username === '' || $password === '') {
    http_response_code(400);
    echo json_encode(['ok' => false, 'message' => 'Parâmetros ausentes']);
    exit;
}

// Conectar ao MySQL
$mysqli = @new mysqli($db_host, $db_user, $db_pass);
if ($mysqli->connect_errno) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Erro ao conectar ao MySQL: ' . $mysqli->connect_error]);
    exit;
}

// Criar banco de dados se não existir
if (!$mysqli->select_db($db_name)) {
    $createDbSql = "CREATE DATABASE IF NOT EXISTS `" . $mysqli->real_escape_string($db_name) . "` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci";
    if (!$mysqli->query($createDbSql)) {
        http_response_code(500);
        //echo json_encode(['ok' => false, 'message' => 'Falha ao criar banco de dados: ' . $mysqli->error]);
        exit;
    }
    $mysqli->select_db($db_name);
}

// Criar tabela 'users' se não existir
$createTable = "CREATE TABLE IF NOT EXISTS `users` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(191) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `ip` VARCHAR(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci";

if (!$mysqli->query($createTable)) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Erro ao criar tabela: ' . $mysqli->error]);
    exit;
}

// Nota: solicitação do usuário para NÃO hashear a senha — armazenando em texto
// puro abaixo. ISSO É INSEGuro e deve ser usado apenas para fins de estudo.
// Se quiser voltar ao armazenamento seguro, substitua por:
// $passwordHash = password_hash($password, PASSWORD_DEFAULT);

$passwordHash = $password; // senha em texto puro (inseguro)

// Inserir usuário (prepared statement)
$stmt = $mysqli->prepare('INSERT INTO `users` (`username`, `password_hash`, `ip`) VALUES (?, ?, ?)');
if (!$stmt) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Erro ao preparar query: ' . $mysqli->error]);
    exit;
}

$ip = $_SERVER['REMOTE_ADDR'] ?? null;
$stmt->bind_param('sss', $username, $passwordHash, $ip);
if (!$stmt->execute()) {
    // Possível duplicata
    if ($mysqli->errno == 1062) {
        http_response_code(409);
        echo json_encode(['ok' => false, 'message' => 'Usuário já existe']);
    } else {
        http_response_code(500);
        echo json_encode(['ok' => false, 'message' => 'Falha ao inserir: ' . $stmt->error]);
    }
    $stmt->close();
    exit;
}

$stmt->close();
$mysqli->close();

//echo json_encode(['ok' => true, 'message' => 'Usuário salvo com sucesso']);

?>
