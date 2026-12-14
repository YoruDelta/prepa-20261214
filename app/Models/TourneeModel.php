<?php

namespace app\Models;

use PDO;

class TourneeModel {
    private PDO $db;
    
    public function __construct(PDO $db)
    {
        $this->db = $db;
    }
}