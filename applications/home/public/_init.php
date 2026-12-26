<?php
//composer autoload
require __DIR__ . '/vendor/autoload.php';

//dotenv for loading variables in .env as $_ENV
Dotenv\Dotenv::createImmutable(__DIR__, '.env')->safeLoad();
$_ENV += getenv();

$url_parts = parse_url('https://' . $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI']);

$url_path_parts = explode('/', $url_parts['path'] ?? '/');

parse_str($url_parts['query'] ?? '', $params);

$url = 'https://'
    . $url_parts['host']
    . ($url_parts['path'] ?? '');

$type = $url_path_parts[1] ?? '';
$slug = $url_path_parts[2] ?? '';

$postdata = null;

if ($type !== '' && $slug !== '' && ! preg_match('/\.[a-z0-9]{2,5}$/i', $url_parts['path'] ?? '')) {
    try {
        $core = new \Tribe\Core;
        $object = $core->getObject(['type' => $type, 'slug' => $slug]);

        if ($object && ($object['type'] ?? '') === $type && ($object['content_privacy'] ?? 'public') === 'public') {
            $postdata = $object;
        } else {
            http_response_code(404);
        }
    } catch (\Throwable $e) {
        error_log('[middleware] ' . $e->getMessage());
    }
}