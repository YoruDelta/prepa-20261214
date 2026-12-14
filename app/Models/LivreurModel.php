<?php

namespace app\Models;

use PDO;

class LivreurModel {

    private PDO $db;

    public function __construct(PDO $db) {
        $this->db = $db;
    }

    public function findAll(): array {
        $sql = "SELECT * FROM livreurs ORDER BY nom ASC";

        $stmt = $this->db->prepare($sql);
        $stmt->execute();

        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}
