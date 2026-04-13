<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: GET, POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

include 'dbconnect.php';

$method = $_SERVER['REQUEST_METHOD'];

if ($method == 'GET') {

    if (isset($_GET['user_id'])) {
        $user_id = $_GET['user_id'];
        $sql = "SELECT c.id, c.quantity, p.name, p.price, p.images, p.id as product_id 
                FROM cart c 
                JOIN product_items p ON c.product_id = p.id 
                WHERE c.user_id = $user_id";

        $result = $conn->query($sql);
        $cart = array();

        while ($row = $result->fetch_assoc()) {
            $cart[] = $row;
        }

        echo json_encode(['value' => 1, 'cart' => $cart]);
    } else {
        echo json_encode(['value' => 0, 'message' => 'User ID missing']);
    }

} elseif ($method == 'POST') {

    $json = file_get_contents('php://input');
    $data = json_decode($json, true);

    if (isset($data['action'])) {
        $action = $data['action'];
        $user_id = $data['user_id'];
        $product_id = $data['product_id'];

        if ($action == 'add') {
            $check = $conn->query("SELECT id, quantity FROM cart WHERE user_id=$user_id AND product_id=$product_id");
            if ($check->num_rows > 0) {
                $row = $check->fetch_assoc();
                $new_qty = $row['quantity'] + 1;
                $conn->query("UPDATE cart SET quantity=$new_qty WHERE id=" . $row['id']);
            } else {
                $conn->query("INSERT INTO cart (user_id, product_id, quantity) VALUES ($user_id, $product_id, 1)");
            }
            echo json_encode(['value' => 1, 'message' => 'Added to cart']);

        } elseif ($action == 'remove') {
            $conn->query("DELETE FROM cart WHERE user_id=$user_id AND product_id=$product_id");
            echo json_encode(['value' => 1, 'message' => 'Removed']);
        }
    } else {
        echo json_encode(['value' => 0, 'message' => 'Invalid action']);
    }
}
?>