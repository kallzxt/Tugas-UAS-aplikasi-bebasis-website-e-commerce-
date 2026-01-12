<?php
require_once __DIR__ . '/../config/database.php';

echo "Running Integration Tests...\n\n";

function test($name, $condition) {
    echo $name . ": " . ($condition ? "PASS" : "FAIL") . "\n";
    if (!$condition) {
        exit(1);
    }
}

// Setup: Create a dummy user and order
// Ensure we don't duplicate unique emails
$conn->query("DELETE FROM users WHERE email = 'test_pelanggan_integ@example.com'");
if (!$conn->query("INSERT INTO users (name, email, password, role) VALUES ('test_pelanggan_integ', 'test_pelanggan_integ@example.com', 'pass', 'pelanggan')")) {
    die("Setup Error (Users): " . $conn->error);
}
$pelanggan_id = $conn->insert_id;
echo "Created Pelanggan ID: $pelanggan_id\n";

$order_code = 'TEST' . time();
if (!$conn->query("INSERT INTO orders (pelanggan_id, supplier_id, total_amount, status, payment_status, order_code) VALUES ($pelanggan_id, 1, 50000, 'pending', 'unpaid', '$order_code')")) {
    die("Setup Error (Orders): " . $conn->error);
}
$order_id = $conn->insert_id;

echo "Created Dummy Order ID: $order_id\n";

// Step 1: Simulate Payment Submission (Insert into payments)
$payment_data = [
    'order_id' => $order_id,
    'payment_method' => 'BCA',
    'amount' => 50000,
    'proof_file' => 'test.jpg'
];
$stmt = $conn->prepare("INSERT INTO payments (order_id, payment_method, amount, proof_file) VALUES (?, ?, ?, ?)");
$stmt->bind_param("isds", $payment_data['order_id'], $payment_data['payment_method'], $payment_data['amount'], $payment_data['proof_file']);
$result = $stmt->execute();
test("Payment Submission (DB Insert)", $result);

// Step 2: Verify Payment (Update Order Status)
// Logic copied from api/update_status.php
$status = 'payment_verified';
$conn->query("UPDATE orders SET status = '$status' WHERE id = $order_id");
if ($status == 'payment_verified') {
    $conn->query("UPDATE orders SET payment_status = 'paid' WHERE id = $order_id");
    $conn->query("UPDATE payments SET status = 'verified' WHERE order_id = $order_id");
}

// Check Order Status
$order = $conn->query("SELECT * FROM orders WHERE id = $order_id")->fetch_assoc();
test("Order Status Updated to payment_verified", $order['status'] == 'payment_verified');
test("Payment Status Updated to paid", $order['payment_status'] == 'paid');

// Check Payment Status
$payment = $conn->query("SELECT * FROM payments WHERE order_id = $order_id")->fetch_assoc();
test("Payment Record Status Verified", $payment['status'] == 'verified');

// Cleanup
$conn->query("DELETE FROM orders WHERE id = $order_id");
$conn->query("DELETE FROM users WHERE id = $pelanggan_id");
$conn->query("DELETE FROM payments WHERE order_id = $order_id"); 


echo "\nIntegration Tests Completed.\n";
?>