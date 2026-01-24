<?php
header('Content-Type: text/plain');

echo "=== PHP Info ===\n";
echo "PHP Version: " . phpversion() . "\n\n";

echo "=== Extensions ===\n";
echo "curl: " . (extension_loaded('curl') ? 'YES' : 'NO') . "\n";
echo "imagick: " . (extension_loaded('imagick') ? 'YES' : 'NO') . "\n\n";

echo "=== allow_url_fopen ===\n";
echo ini_get('allow_url_fopen') ? 'YES' : 'NO';
echo "\n\n";

echo "=== Directory Permissions ===\n";
$cacheDir = __DIR__ . '/../cache';
$logDir = __DIR__ . '/../log';

echo "Cache dir exists: " . (is_dir($cacheDir) ? 'YES' : 'NO') . "\n";
echo "Cache dir writable: " . (is_writable($cacheDir) ? 'YES' : 'NO') . "\n";
echo "Log dir exists: " . (is_dir($logDir) ? 'YES' : 'NO') . "\n";
echo "Log dir writable: " . (is_writable($logDir) ? 'YES' : 'NO') . "\n\n";

echo "=== Request Info ===\n";
echo "REQUEST_URI: " . $_SERVER['REQUEST_URI'] . "\n";
$path_only = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
echo "Path only: " . $path_only . "\n";
$parts = explode("/", $path_only);
array_shift($parts);
echo "Parts: " . print_r($parts, true) . "\n";

echo "=== Test URL fetch ===\n";
$testUrl = "http://a.tile.openstreetmap.org/0/0/0.png";
$ch = curl_init($testUrl);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_FOLLOWLOCATION, true);
curl_setopt($ch, CURLOPT_USERAGENT, 'Mozilla/5.0 TileProxy');
$result = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
$error = curl_error($ch);
curl_close($ch);

echo "HTTP Code: $httpCode\n";
echo "Error: " . ($error ?: 'none') . "\n";
echo "Response size: " . strlen($result) . " bytes\n";
