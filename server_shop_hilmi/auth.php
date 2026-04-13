<?php
include 'dbconnect.php';
$response = array();

header('Content-Type: application/json');
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $action = isset($_POST['action']) ? $_POST['action'] : '';

    if ($action == 'login') {
        $email = isset($_POST['email']) ? $_POST['email'] : '';
        $password = isset($_POST['password']) ? $_POST['password'] : '';

        if (empty($email) || empty($password)) {
            $response['value'] = 0;
            $response['message'] = "Email and password required";
            echo json_encode($response);
            exit;
        }

        $password = md5($password);
        $stmt = $conn->prepare("SELECT id, name, email FROM users WHERE email = ? AND password = ?");
        $stmt->bind_param("ss", $email, $password);
        $stmt->execute();
        $result = $stmt->get_result();

        if ($result->num_rows > 0) {
            $row = $result->fetch_assoc();
            $response['value'] = 1;
            $response['message'] = "Login successful";
            $response['user_id'] = $row['id'];
            $response['name'] = $row['name'];
            $response['email'] = $row['email'];
        } else {
            $response['value'] = 0;
            $response['message'] = "Login failed: Incorrect email or password";
        }
        echo json_encode($response);

    } elseif ($action == 'register') {
        $name = isset($_POST['name']) ? $_POST['name'] : '';
        $email = isset($_POST['email']) ? $_POST['email'] : '';
        $password = isset($_POST['password']) ? $_POST['password'] : '';

        if (empty($name) || empty($email) || empty($password)) {
            $response['value'] = 0;
            $response['message'] = "All fields are required";
            echo json_encode($response);
            exit;
        }

        $checkStmt = $conn->prepare("SELECT email FROM users WHERE email = ?");
        $checkStmt->bind_param("s", $email);
        $checkStmt->execute();
        $checkResult = $checkStmt->get_result();

        if ($checkResult->num_rows > 0) {
            $response['value'] = 0;
            $response['message'] = "Email already registered";
        } else {
            $hashed_password = md5($password);
            $insertStmt = $conn->prepare("INSERT INTO users (name, email, password) VALUES (?, ?, ?)");
            $insertStmt->bind_param("sss", $name, $email, $hashed_password);

            if ($insertStmt->execute()) {
                $response['value'] = 1;
                $response['message'] = "Registration successful";
            } else {
                $response['value'] = 0;
                $response['message'] = "Registration failed";
            }
        }
        echo json_encode($response);

    } else {
        $response['value'] = 0;
        $response['message'] = "Invalid action parameters";
        echo json_encode($response);
    }

} else {
    $response['value'] = 0;
    $response['message'] = "Invalid Request Method";
    echo json_encode($response);
}
?>