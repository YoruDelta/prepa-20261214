<?php


Flight::group('', function() {
    Flight::route('GET /', function() {
        Flight::render('home');
    });
});
