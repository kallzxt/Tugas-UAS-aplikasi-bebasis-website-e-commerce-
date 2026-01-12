<?php
require_once '../../config/database.php';
require_once '../../config/oauth.php';

// Generate Facebook Login URL
$params = [
    'client_id' => FACEBOOK_APP_ID,
    'redirect_uri' => FACEBOOK_REDIRECT_URI,
    'response_type' => 'code',
    'scope' => 'email,public_profile'
];

$auth_url = 'https://www.facebook.com/v12.0/dialog/oauth?' . http_build_query($params);

header('Location: ' . $auth_url);
exit;
?>
