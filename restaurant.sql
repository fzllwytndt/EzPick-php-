<?php

class Database {
    private $host = "localhost";
    private $db_name = "restaurant";
    private $username = "root";
    private $password = "";
    public $conn;

    public function getConnection() {
        $this->conn = null;
        try {
            $this->conn = new PDO("mysql:host=" . $this->host . ";dbname=" . $this->db_name, $this->username, $this->password);
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        } catch (PDOException $exception) {
            echo "Connection error: " . $exception->getMessage();
        }
        return $this->conn;
    }
}

class ORM {
    private $conn;

    public function __construct($db) {
        $this->conn = $db;
    }

    public function create($table, $data) {
        $columns = implode(", ", array_keys($data));
        $placeholders = ":" . implode(", :", array_keys($data));
        $sql = "INSERT INTO $table ($columns) VALUES ($placeholders)";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute($data);
    }

    public function read($table, $conditions = []) {
        $sql = "SELECT * FROM $table";
        if (!empty($conditions)) {
            $where = [];
            foreach ($conditions as $column => $value) {
                $where[] = "$column = :$column";
            }
            $sql .= " WHERE " . implode(" AND ", $where);
        }
        $stmt = $this->conn->prepare($sql);
        $stmt->execute($conditions);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function update($table, $data, $conditions) {
        $set = [];
        foreach ($data as $column => $value) {
            $set[] = "$column = :$column";
        }
        $where = [];
        foreach ($conditions as $column => $value) {
            $where[] = "$column = :$column";
        }
        $sql = "UPDATE $table SET " . implode(", ", $set) . " WHERE " . implode(" AND ", $where);
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute(array_merge($data, $conditions));
    }

    public function delete($table, $conditions) {
        $where = [];
        foreach ($conditions as $column => $value) {
            $where[] = "$column = :$column";
        }
        $sql = "DELETE FROM $table WHERE " . implode(" AND ", $where);
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute($conditions);
    }
}

// Contoh penggunaan
$db = (new Database())->getConnection();
$orm = new ORM($db);

// Contoh operasi CRUD
$orm->create("cart", [
    "itemName" => "Veggie Pizza",
    "price" => 800,
    "image" => "veggie-pizza.jpg",
    "quantity" => 2,
    "catName" => "Pizza",
    "email" => "test@example.com",
    "total_price" => 1600
]);

$records = $orm->read("cart", ["email" => "test@example.com"]);
print_r($records);

$orm->update("cart", ["quantity" => 3], ["email" => "test@example.com", "itemName" => "Veggie Pizza"]);

$orm->delete("cart", ["email" => "test@example.com"]);
