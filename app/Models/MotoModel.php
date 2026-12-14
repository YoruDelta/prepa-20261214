<?php
namespace app\Models;

use PDO;
class MotoModel {

    private PDO $db;

    public function __construct(PDO $db) {
        $this->db = $db;
    }

    public function findAll(): array {
        $sql = "SELECT * FROM motos ORDER BY numero ASC";

        $stmt = $this->db->prepare($sql);
        $stmt->execute();

        return $stmt->fetchAll();
    }
}
