<?php
// DEBUG - remove later
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once(__DIR__ . '/../src/TileProxy.php');
require_once(__DIR__ . '/../src/MapStyle.php');

$style_osm = new \com\augmentedlogic\osmtileproxy\MapStyle("osm");
$style_osm->setMirrors(array("http://a.tile.openstreetmap.org", "http://b.tile.openstreetmap.org", "http://c.tile.openstreetmap.org"));

//$style_osm->setEffectModulate(100, 50, 100);
//$style_osm->setEffectSepia(90);
//$style_osm->setEffectNegate();

$tileproxy = new \com\augmentedlogic\osmtileproxy\TileProxy();
$tileproxy->addStyle($style_osm);
$tileproxy->setRefresh(5);
$tileproxy->setLogLevel(\com\augmentedlogic\osmtileproxy\TileProxy::LOGLEVEL_DEBUG);
$tileproxy->handle();
