<?php
require __DIR__ . '/../vendor/autoload.php';

$config = require __DIR__ . '/../app/config/config.php';

session_start();

Flight::register('db', PDO::class, [$config['db_dsn'], $config['usr'], $config['pwd']], function (PDO $pdo) {
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
});

Flight::set('flight.views.path', $config['views_path']);
Flight::set('flight.debug', true);
Flight::set('flight.base_url', $config['base_url']);

require __DIR__ . '/../app/config/routes.php';

Flight::start();
