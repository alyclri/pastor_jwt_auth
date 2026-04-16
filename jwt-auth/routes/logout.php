<?php
// routes/logout.php

// Get Authorization header (compatible with XAMPP/Apache)
$authHeader = '';
if (isset($_SERVER['HTTP_AUTHORIZATION'])) {
    $authHeader = $_SERVER['HTTP_AUTHORIZATION'];
} elseif (isset($_SERVER['REDIRECT_HTTP_AUTHORIZATION'])) {
    $authHeader = $_SERVER['REDIRECT_HTTP_AUTHORIZATION'];
} else {
    $headers = getallheaders();
    $authHeader = $headers['Authorization'] ?? $headers['authorization'] ?? '';
}

if (empty($authHeader) || !str_starts_with($authHeader, 'Bearer ')) {
    http_response_code(401);
    echo json_encode(['error' => 'No token provided']);
    exit();
}

$token = substr($authHeader, 7);

// Validate token first
$userData = validateToken($token);

if (!$userData) {
    http_response_code(401);
    echo json_encode(['error' => 'Invalid or expired token']);
    exit();
}

// Blacklist the token so it can't be reused
$conn = getConnection();
$stmt = $conn->prepare("INSERT IGNORE INTO token_blacklist (token) VALUES (?)");
$stmt->bind_param("s", $token);
$stmt->execute();
$stmt->close();
$conn->close();

http_response_code(200);
echo json_encode(['message' => 'Logged out successfully. Token has been invalidated.']);
