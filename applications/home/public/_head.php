<?php
//SEO code and Meta tags

//Website's name, default description, twitter handle and default cover image link
$site_name = "";
$site_description = "";
$twitter_handle = "";
$default_image_url = "";

$crawl_search = false;
$crawl_search_cache = false;
$crawl_snippet = false;
$crawl_ai_cache = false;

$base_url = 'https://' . $url_parts['host'];
$uploads_url = rtrim((string) ($_ENV['TRIBE_API_URL'] ?? '') ?: $base_url, '/');

$clean = function ($value, int $length = 300): string {
    $text = html_entity_decode(strip_tags(str_replace(['<br>', '<br/>', '<br />', '</p>'], ' ', (string) $value)), ENT_QUOTES | ENT_HTML5, 'UTF-8');
    $text = trim(preg_replace('/[\s\x{00A0}]+/u', ' ', $text));

    return mb_strlen($text) > $length ? rtrim(mb_substr($text, 0, $length - 1)) . '…' : $text;
};

$absolute = function ($value) use ($uploads_url): string {
    $value = trim((string) $value);

    if ($value === '') {
        return '';
    }

    if (preg_match('~(?:youtu\.be/|youtube(?:-nocookie)?\.com/\S*?[^\w\-\s])([\w\-]{11})~i', $value, $match)) {
        return 'https://img.youtube.com/vi/' . $match[1] . '/hqdefault.jpg';
    }

    return preg_match('~^https?://~i', $value) ? $value : $uploads_url . '/' . ltrim($value, '/');
};

$with_site_name = fn(string $title): string => $site_name !== '' && $title !== '' ? $title . ' — ' . $site_name : ($title ?: $site_name);

$meta_title = $site_name;
$meta_description = $site_description;
$meta_image_url = $absolute($default_image_url);
$meta_type = 'website';
$canonical_url = $base_url . ($url_parts['path'] ?? '/');

if ($postdata) {
    $meta_title = $with_site_name($clean($postdata['title'] ?? '', 120));

    foreach (['strap', 'summary', 'excerpt', 'short_description', 'description', 'body'] as $field) {
        if (($description = $clean($postdata[$field] ?? '')) !== '') {
            $meta_description = $description;
            break;
        }
    }

    $meta_image_url = $absolute($postdata['cover_url'] ?? ($postdata['cover_media'] ?? '')) ?: $meta_image_url;
    $meta_type = $type === 'post' ? 'article' : 'website';
    $canonical_url = $base_url . '/' . $type . '/' . rawurlencode($postdata['slug'] ?? $slug);
} else if (http_response_code() === 404) {
    $meta_title = $with_site_name('Not found');
}

$robots = array_filter([
    $crawl_search ? '' : 'noindex',
    $crawl_search_cache ? '' : 'noarchive',
    $crawl_snippet ? 'max-snippet:-1, max-image-preview:large' : 'nosnippet',
]);

$ai_agents = $crawl_ai_cache ? [] : ['OAI-SearchBot', 'ChatGPT-User', 'Claude-SearchBot', 'Claude-User', 'PerplexityBot', 'Perplexity-User'];

$e = fn($value) => htmlspecialchars((string) $value, ENT_QUOTES | ENT_HTML5, 'UTF-8');
?>
<title><?= $e($meta_title) ?></title>
<meta name="description" content="<?= $e($meta_description) ?>">
<link rel="canonical" href="<?= $e($canonical_url) ?>">
<meta name="robots" content="<?= $e(implode(', ', $robots)) ?>">
<?php foreach ($ai_agents as $agent): ?>
<meta name="<?= $e($agent) ?>" content="noarchive">
<?php endforeach; ?>

<meta name="twitter:card" content="summary_large_image" />
<meta name="twitter:site" content="@<?= $e($twitter_handle) ?>" />
<meta name="twitter:creator" content="@<?= $e($twitter_handle) ?>" />

<meta property="og:site_name" content="<?= $e($site_name) ?>">
<meta property="og:type" content="<?= $e($meta_type) ?>">
<meta property="og:url" content="<?= $e($canonical_url) ?>">
<meta property="og:title" content="<?= $e($meta_title) ?>">
<meta property="og:description" content="<?= $e($meta_description) ?>">
<meta property="og:image" content="<?= $e($meta_image_url) ?>">