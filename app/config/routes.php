<?php

use app\Controllers\TourneeController;

Flight::group('', function() {
    Flight::route('GET /', [TourneeController::class, 'form']);
    Flight::route('GET /save-tournee', [TourneeController::class, 'save']);
});
