<?php
// config/jwt.php

require_once __DIR__ . '/../vendor/autoload.php';

use Firebase\JWT\JWT;
use Firebase\JWT\Key;

define('JWT_SECRET', 'your_super_secret_key_change_this');
define('JWT_EXPIRY', 3600);

function generateToken($userId, $email) {
    $payload = [
        'iss'  => 'localhost',
        'aud'  => 'localhost',
        'iat'  => time(),
        'exp'  => time() + JWT_EXPIRY,
        'data' => [
            'id'    => $userId,
            'email' => $email
        ]
    ];

    return JWT::encode($payload, JWT_SECRET, 'HS256');
}

function validateToken($token) {
    try {
        $decoded = JWT::decode($token, new Key(JWT_SECRET, 'HS256'));
        return (array) $decoded->data;
    } catch (Exception $e) {
        return null;
    }
}