<?php
// routes/protected.php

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
    echo json_encode(['error' => 'No token provided. Please login first.']);
    exit();
}

// Extract token (remove "Bearer " prefix)
$token = substr($authHeader, 7);

// Check if token is blacklisted (logged out)
$conn = getConnection();
$stmt = $conn->prepare("SELECT id FROM token_blacklist WHERE token = ?");
$stmt->bind_param("s", $token);
$stmt->execute();
$stmt->store_result();

if ($stmt->num_rows > 0) {
    http_response_code(401);
    echo json_encode(['error' => 'Token has been invalidated. Please login again.']);
    $stmt->close();
    $conn->close();
    exit();
}
$stmt->close();

// Validate token
$userData = validateToken($token);

if (!$userData) {
    http_response_code(401);
    echo json_encode(['error' => 'Invalid or expired token']);
    $conn->close();
    exit();
}

// Fetch fresh user data from DB
$stmt = $conn->prepare("SELECT id, name, email, created_at FROM users WHERE id = ?");
$stmt->bind_param("i", $userData['id']);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();
$stmt->close();
$conn->close();

http_response_code(200);
echo json_encode([
    'message' => 'Access granted to protected route!',
    'user'    => $user
]);
