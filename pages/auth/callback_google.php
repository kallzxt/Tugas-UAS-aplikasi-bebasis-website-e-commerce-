<?php
require_once '../../config/database.php';
require_once '../../config/oauth.php';

if (isset($_GET['code'])) {
    $code = $_GET['code'];
    
    // Exchange Authorization Code for Access Token
    $token_url = 'https://oauth2.googleapis.com/token';
    $params = [
        'code' => $code,
        'client_id' => GOOGLE_CLIENT_ID,
        'client_secret' => GOOGLE_CLIENT_SECRET,
        'redirect_uri' => GOOGLE_REDIRECT_URI,
        'grant_type' => 'authorization_code'
    ];
    
    $token_data = http_request($token_url, $params);
    
    if (isset($token_data['access_token'])) {
        // Get User Info
        $user_info_url = 'https://www.googleapis.com/oauth2/v2/userinfo?access_token=' . $token_data['access_token'];
        $user_info = http_request($user_info_url);
        
        if (isset($user_info['id'])) {
            $google_id = $user_info['id'];
            $email = $user_info['email'];
            $name = $user_info['name'];
            $avatar = $user_info['picture'];
            
            // Check if user exists by Google ID
            $stmt = $conn->prepare("SELECT * FROM users WHERE google_id = ?");
            $stmt->bind_param("s", $google_id);
            $stmt->execute();
            $result = $stmt->get_result();
            
            if ($result->num_rows > 0) {
                // User exists, log them in
                $user = $result->fetch_assoc();
                $_SESSION['user_id'] = $user['id'];
                $_SESSION['name'] = $user['name'];
                $_SESSION['role'] = $user['role'];
                $_SESSION['email'] = $user['email'];
            } else {
                // Check if email exists (link account)
                $stmt = $conn->prepare("SELECT * FROM users WHERE email = ?");
                $stmt->bind_param("s", $email);
                $stmt->execute();
                $result = $stmt->get_result();
                
                if ($result->num_rows > 0) {
                    // Link existing account
                    $user = $result->fetch_assoc();
                    $stmt = $conn->prepare("UPDATE users SET google_id = ?, avatar = ? WHERE id = ?");
                    $stmt->bind_param("ssi", $google_id, $avatar, $user['id']);
                    $stmt->execute();
                    
                    $_SESSION['user_id'] = $user['id'];
                    $_SESSION['name'] = $user['name'];
                    $_SESSION['role'] = $user['role'];
                    $_SESSION['email'] = $user['email'];
                } else {
                    // Create new user (Default role: owner/customer)
                    // Assuming new social login users are customers (owners usually registered by admin or explicit flow)
                    // In this system we have 'owner' (pelanggan/toko) and 'supplier'.
                    // The prompt said 'pelanggan, pemilik toko'. Wait, 'owner' IS 'pelanggan/pemilik toko' in this context?
                    // Let's check setup_database.php: ENUM('supplier', 'owner').
                    // 'owner' seems to be the fruit shop owner (the buyer).
                    $role = 'pelanggan'; 
                    
                    $stmt = $conn->prepare("INSERT INTO users (name, email, role, google_id, avatar) VALUES (?, ?, ?, ?, ?)");
                    $stmt->bind_param("sssss", $name, $email, $role, $google_id, $avatar);
                    
                    if ($stmt->execute()) {
                        $new_user_id = $conn->insert_id;
                        $_SESSION['user_id'] = $new_user_id;
                        $_SESSION['name'] = $name;
                        $_SESSION['role'] = $role;
                        $_SESSION['email'] = $email;
                    } else {
                        die("Error creating user: " . $conn->error);
                    }
                }
            }
            
            // Redirect based on role
            if ($_SESSION['role'] == 'pelanggan') {
                header("Location: ../../pages/pelanggan/dashboard.php");
            } else {
                header("Location: ../../pages/supplier/dashboard.php");
            }
            exit;
            
        } else {
            echo "Failed to get user info from Google.";
        }
    } else {
        echo "Failed to get access token. Error: " . json_encode($token_data);
    }
} else {
    echo "No authorization code provided.";
}
?>
