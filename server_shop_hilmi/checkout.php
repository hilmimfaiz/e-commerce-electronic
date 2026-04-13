<?php
error_reporting(0);
ini_set('display_errors', 0);

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

include 'dbconnect.php';
include 'doku_config.php';

$response = array();

function generateSignature($clientId, $requestId, $requestTimestamp, $requestTarget, $digest, $secretKey)
{
    $componentSignature = "Client-Id:" . $clientId . "\n" .
        "Request-Id:" . $requestId . "\n" .
        "Request-Timestamp:" . $requestTimestamp . "\n" .
        "Request-Target:" . $requestTarget . "\n" .
        "Digest:" . $digest;

    $signature = base64_encode(hash_hmac('sha256', $componentSignature, $secretKey, true));
    return "HMACSHA256=" . $signature;
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $json = file_get_contents('php://input');
    $data = json_decode($json, true);

    if (isset($data['user_id']) && isset($data['cart'])) {
        $user_id = $data['user_id'];
        $cart_items = $data['cart'];

        if (empty($cart_items)) {
            echo json_encode(['value' => 0, 'message' => 'Cart is empty']);
            exit();
        }

        $line_items = array();
        $calculated_total = 0;
        $total_qty = 0;

        foreach ($cart_items as $item) {
            $price = (int) $item['price'];
            $quantity = (int) $item['quantity'];

            if ($quantity <= 0)
                continue;
            if ($price < 0)
                $price = 0;

            $calculated_total += ($price * $quantity);
            $total_qty += $quantity;

            $itemName = substr($item['name'], 0, 49);

            $line_items[] = array(
                'name' => $itemName,
                'price' => $price,
                'quantity' => $quantity
            );
        }

        if ($calculated_total <= 0) {
            echo json_encode(['value' => 0, 'message' => 'Invalid total amount']);
            exit();
        }

        if (count($line_items) > 15) {
            $line_items = array(
                array(
                    'name' => "Order Bundle ($total_qty Items)",
                    'price' => $calculated_total,
                    'quantity' => 1
                )
            );
        }

        $order_id = time() . rand(100, 999);
        $invoiceNumber = "INV-" . $order_id;

        $requestId = ramsey_uuid_v4_simulation();
        $requestTimestamp = gmdate("Y-m-d\TH:i:s\Z");
        $requestTarget = "/checkout/v1/payment";

        $requestBody = array(
            'order' => array(
                'amount' => $calculated_total,
                'invoice_number' => $invoiceNumber,
                'currency' => 'IDR',
                'callback_url' => 'https://google.com',
                'line_items' => $line_items
            ),
            'payment' => array(
                'payment_due_date' => 60
            ),
            'customer' => array(
                'id' => (string) $user_id,
                'email' => 'user' . $user_id . '@example.com',
                'name' => 'User ' . $user_id
            )
        );

        $jsonBody = json_encode($requestBody);
        $digest = base64_encode(hash('sha256', $jsonBody, true));
        $signature = generateSignature(DOKU_CLIENT_ID, $requestId, $requestTimestamp, $requestTarget, $digest, DOKU_SECRET_KEY);

        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, DOKU_BASE_URL . $requestTarget);
        curl_setopt($ch, CURLOPT_HTTPHEADER, array(
            'Client-Id: ' . DOKU_CLIENT_ID,
            'Request-Id: ' . $requestId,
            'Request-Timestamp: ' . $requestTimestamp,
            'Signature: ' . $signature,
            'Content-Type: application/json'
        ));
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, $jsonBody);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);

        $response_json = curl_exec($ch);

        if ($response_json === false) {
            $curlError = curl_error($ch);
            curl_close($ch);
            @file_put_contents(__DIR__ . '/doku_error.log', date('Y-m-d H:i:s') . " - Curl Error: $curlError\n", FILE_APPEND);
            echo json_encode(['value' => 0, 'message' => 'Payment Connection Error']);
            exit();
        }

        $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);

        $response_doku = json_decode($response_json, true);

        if ($httpCode == 200 && isset($response_doku['response']['payment']['url'])) {
            $conn->query("DELETE FROM cart WHERE user_id = $user_id");

            echo json_encode([
                'value' => 1,
                'message' => 'Checkout successful',
                'order_id' => $order_id,
                'total_price' => $calculated_total,
                'payment_url' => $response_doku['response']['payment']['url']
            ]);
        } else {
            $errorMsg = "Payment Gateway Failed";
            if (isset($response_doku['error']['message'])) {
                $errorMsg .= ": " . $response_doku['error']['message'];
            }
            @file_put_contents(__DIR__ . '/doku_error.log', date('Y-m-d H:i:s') . " - HTTP $httpCode - Resp: $response_json\n", FILE_APPEND);
            echo json_encode(['value' => 0, 'message' => $errorMsg]);
        }
    } else {
        echo json_encode(['value' => 0, 'message' => 'Incomplete Cart Data']);
    }
} else {
    echo json_encode(['value' => 0, 'message' => 'Invalid Request Method']);
}

function ramsey_uuid_v4_simulation()
{
    return sprintf(
        '%04x%04x-%04x-%04x-%04x-%04x%04x%04x',
        mt_rand(0, 0xffff),
        mt_rand(0, 0xffff),
        mt_rand(0, 0xffff),
        mt_rand(0, 0x0fff) | 0x4000,
        mt_rand(0, 0x3fff) | 0x8000,
        mt_rand(0, 0xffff),
        mt_rand(0, 0xffff),
        mt_rand(0, 0xffff)
    );
}
?>