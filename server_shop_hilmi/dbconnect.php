<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
// define('DB_NAME', 'db_ecommerce'); 

$db_candidates = ['db_ecommerce', 'shop_hilmi'];
$conn = null;
$last_error = "";

foreach ($db_candidates as $db_name) {
    try {
        $temp_conn = @new mysqli(DB_HOST, DB_USER, DB_PASS, $db_name);
        if (!$temp_conn->connect_error) {
            $conn = $temp_conn;
            break;
        } else {
            $last_error = $temp_conn->connect_error;
        }
    } catch (Exception $e) {
        $last_error = $e->getMessage();
    }
}

if (!$conn) {
    die(json_encode([
        'value' => 0,
        'message' => "Connection failed to both 'db_ecommerce' and 'shop_hilmi'. Check your database name. Last error: " . $last_error
    ]));
}