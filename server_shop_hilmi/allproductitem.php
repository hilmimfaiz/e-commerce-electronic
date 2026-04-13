<?php
header("Content-Type: application/json");
include_once 'dbconnect.php';

$sql = "SELECT id, name, price, promo, description, images, stock, vendors, category FROM product_items";
$stmt = $conn->prepare($sql);
$stmt->execute();
$stmt->bind_result(
    $id,
    $name,
    $price,
    $promo,
    $description,
    $images,
    $stock,
    $vendors,
    $category
);

$result = [];

while ($stmt->fetch()) {
    $result[] = [
        "id" => $id,
        "name" => $name,
        "price" => $price,
        "promo" => $promo,
        "description" => $description,
        "images" => $images,
        "stock" => $stock,
        "vendors" => $vendors,
        "category" => $category
    ];
}

echo json_encode($result);
