<?php


Flight::group('', function() {
    Flight::get('GET /', function() {
        Flight::render('home');
    });
});