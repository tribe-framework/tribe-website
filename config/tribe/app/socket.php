<?php
require __DIR__ . '/_init.php';

$api = new \Tribe\API;

header('Cache-Control: no-store');

if (strtoupper($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'POST') {
    $api->json(['error' => 'Unsupported method.'])->send(405);
}

if (! $api->hasFullAccess()) {
    $api->json(['error' => 'Full access required.'])->send(401);
}

$secret = \Tribe\Auth::env('CENTRIFUGO_CLIENT_TOKEN_HMAC_SECRET_KEY');
if ($secret === '' || str_starts_with($secret, 'changeme')) {
    $api->json(['error' => 'CENTRIFUGO_CLIENT_TOKEN_HMAC_SECRET_KEY is not configured.'])->send(500);
}

$user = $api->body()['user'] ?? 'tribe';
$user = is_int($user) ? (string) $user : $user;
if (! is_string($user) || ! preg_match('/^[A-Za-z0-9_.@-]{1,128}$/', $user)) {
    $api->json(['error' => 'Invalid user.'])->send(400);
}

$b64     = fn(string $data): string => rtrim(strtr(base64_encode($data), '+/', '-_'), '=');
$now     = time();
$expires = $now + 900;
$header  = $b64(json_encode(['alg' => 'HS256', 'typ' => 'JWT']));
$payload = $b64(json_encode(['sub' => $user, 'iat' => $now, 'exp' => $expires]));
$sign    = $b64(hash_hmac('sha256', "$header.$payload", $secret, true));

$api->json(['token' => "$header.$payload.$sign", 'expires_at' => $expires])->send(200);
