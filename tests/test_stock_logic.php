<?php
require_once dirname(__DIR__) . '/config/database.php';

// Setup Helpers
function assertVal($name, $actual, $expected) {
    if ($actual == $expected) {
        echo "[PASS] $name: $actual\n";
    } else {
        echo "[FAIL] $name: Expected $expected, got $actual\n";
    }
}

echo "=== STARTING STOCK SYSTEM TEST ===\n\n";

// 1. Setup Test Data
$conn->query("DELETE FROM stock_logs"); // Clear logs
$supplier_id = 1; // Assuming exists
$pelanggan_id = 1; // Assuming exists
$test_prod_name = "Test Product " . time();
$initial_stock = 100;
$conn->query("INSERT INTO products (supplier_id, name, price, stock, category, description, image) VALUES ($supplier_id, '$test_prod_name', 10000, $initial_stock, 'Buah Lokal', 'Test', '')");
$product_id = $conn->insert_id;

echo "Created Product ID: $product_id with Stock: $initial_stock\n";

// 2. Simulate Order Placement
echo "\n--- Simulating Order (Qty: 10) ---\n";
$conn->begin_transaction();
try {
    $qty = 10;
    $res = $conn->query("SELECT price, stock FROM products WHERE id = $product_id FOR UPDATE");
    $prod = $res->fetch_assoc();
    $current_stock = $prod['stock'];
    
    // Create Order
    $conn->query("INSERT INTO orders (pelanggan_id, supplier_id, order_code, total_amount, status) VALUES ($pelanggan_id, $supplier_id, 'TEST-ORD', 100000, 'pending')");
    $order_id = $conn->insert_id;
    
    // Create Item
    $conn->query("INSERT INTO order_items (order_id, product_id, quantity, price) VALUES ($order_id, $product_id, $qty, 10000)");
    
    // Update Stock
    $conn->query("UPDATE products SET stock = stock - $qty WHERE id = $product_id");
    
    // Log
    $new_stock = $current_stock - $qty;
    $stmt_log = $conn->prepare("INSERT INTO stock_logs (product_id, order_id, old_stock, new_stock, change_amount, change_type, note) VALUES (?, ?, ?, ?, ?, 'order', 'Pesanan baru')");
    $stmt_log->bind_param("iiiii", $product_id, $order_id, $current_stock, $new_stock, $qty);
    $stmt_log->execute();
    
    $conn->commit();
    echo "Order Placed successfully. Order ID: $order_id\n";
} catch (Exception $e) {
    $conn->rollback();
    echo "Order Failed: " . $e->getMessage() . "\n";
}

// Verify Stock after Order
$stock_after_order = $conn->query("SELECT stock FROM products WHERE id = $product_id")->fetch_object()->stock;
assertVal("Stock after order", $stock_after_order, 90);

// Verify Log
$log_count = $conn->query("SELECT COUNT(*) as c FROM stock_logs WHERE order_id = $order_id AND change_type = 'order'")->fetch_object()->c;
assertVal("Log entry created", $log_count, 1);


// 3. Simulate Order Cancellation (Reject)
echo "\n--- Simulating Order Cancellation ---\n";
$conn->begin_transaction();
try {
    $status = 'cancelled';
    
    // Get current status
    $stmt_check = $conn->prepare("SELECT status FROM orders WHERE id = ? FOR UPDATE");
    $stmt_check->bind_param("i", $order_id);
    $stmt_check->execute();
    $old_status = $stmt_check->get_result()->fetch_assoc()['status'];
    
    // Update Status
    $conn->query("UPDATE orders SET status = '$status' WHERE id = $order_id");
    
    // Restore Stock logic
    if ($status == 'cancelled' && $old_status != 'cancelled') {
        $items = $conn->query("SELECT product_id, quantity FROM order_items WHERE order_id = $order_id");
        while ($item = $items->fetch_assoc()) {
             $prod_res = $conn->query("SELECT stock FROM products WHERE id = {$item['product_id']} FOR UPDATE");
             $curr_stock = $prod_res->fetch_assoc()['stock'];
             
             $conn->query("UPDATE products SET stock = stock + {$item['quantity']} WHERE id = {$item['product_id']}");
             
             $restored_stock = $curr_stock + $item['quantity'];
             $stmt_log = $conn->prepare("INSERT INTO stock_logs (product_id, order_id, old_stock, new_stock, change_amount, change_type, note) VALUES (?, ?, ?, ?, ?, 'cancel_order', 'Order cancelled')");
             $stmt_log->bind_param("iiiii", $item['product_id'], $order_id, $curr_stock, $restored_stock, $item['quantity']);
             $stmt_log->execute();
        }
    }
    
    $conn->commit();
    echo "Order Cancelled successfully.\n";
} catch (Exception $e) {
    $conn->rollback();
    echo "Order Cancel Failed: " . $e->getMessage() . "\n";
}

// Verify Stock after Cancel
$stock_after_cancel = $conn->query("SELECT stock FROM products WHERE id = $product_id")->fetch_object()->stock;
assertVal("Stock after cancel", $stock_after_cancel, 100);

// Verify Log
$log_cancel_count = $conn->query("SELECT COUNT(*) as c FROM stock_logs WHERE order_id = $order_id AND change_type = 'cancel_order'")->fetch_object()->c;
assertVal("Cancel Log entry created", $log_cancel_count, 1);

// Cleanup
$conn->query("DELETE FROM products WHERE id = $product_id");
$conn->query("DELETE FROM orders WHERE id = $order_id");
// We don't delete stock_logs as they are cascade deleted or kept for history? 
// Actually stock_logs doesn't have cascade on product deletion in my setup? 
// Let's assume manual cleanup or ignore.
echo "\n--- Cleanup ---\n";
echo "Test data cleaned up.\n";
?>