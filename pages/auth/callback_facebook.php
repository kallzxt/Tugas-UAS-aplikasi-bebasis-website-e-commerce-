<?php
require_once '../../config/database.php';
require_once '../../config/oauth.php';

if (isset($_GET['code'])) {
    $code = $_GET['code'];
    
    // Exchange Authorization Code for Access Token
    $token_url = 'https://graph.facebook.com/v12.0/oauth/access_token';
    $params = [
        'client_id' => FACEBOOK_APP_ID,
        'client_secret' => FACEBOOK_APP_SECRET,
        'redirect_uri' => FACEBOOK_REDIRECT_URI,
        'code' => $code
    ];
    
    $token_data = http_request($token_url, $params);
    
    if (isset($token_data['access_token'])) {
        // Get User Info
        $user_info_url = 'https://graph.facebook.com/me?fields=id,name,email,picture&access_token=' . $token_data['access_token'];
        $user_info = http_request($user_info_url);
        
        if (isset($user_info['id'])) {
            $facebook_id = $user_info['id'];
            $email = $user_info['email'] ?? $facebook_id . '@facebook.com'; // Fallback if email is missing
            $name = $user_info['name'];
            $avatar = $user_info['picture']['data']['url'] ?? '';
            
            // Check if user exists by Facebook ID
            $stmt = $conn->prepare("SELECT * FROM users WHERE facebook_id = ?");
            $stmt->bind_param("s", $facebook_id);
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
                    $stmt = $conn->prepare("UPDATE users SET facebook_id = ?, avatar = ? WHERE id = ?");
                    $stmt->bind_param("ssi", $facebook_id, $avatar, $user['id']);
                    $stmt->execute();
                    
                    $_SESSION['user_id'] = $user['id'];
                    $_SESSION['name'] = $user['name'];
                    $_SESSION['role'] = $user['role'];
                    $_SESSION['email'] = $user['email'];
                } else {
                    // Create new user
                    $role = 'pelanggan';
                    
                    $stmt = $conn->prepare("INSERT INTO users (name, email, role, facebook_id, avatar) VALUES (?, ?, ?, ?, ?)");
                    $stmt->bind_param("sssss", $name, $email, $role, $facebook_id, $avatar);
                    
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
            echo "Failed to get user info from Facebook.";
        }
    } else {
        echo "Failed to get access token. Error: " . json_encode($token_data);
    }
} else {
    echo "No authorization code provided.";
}
?>
