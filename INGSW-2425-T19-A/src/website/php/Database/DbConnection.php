<?php
    //Singleton
    class DbConnection {
        private static $instance = null;
        private $host;
        private $db;
        private $username;
        private $password;

        private function __construct() {
            require (__DIR__."/../../configs/Db_Config.php");

            $this->host = $configs["host"];
            $this->db = $configs["db"];
            $this->username = $configs["username"];
            $this->password = $configs["password"];
        }

        public static function getInstance() {
            if (self::$instance === null) {
                self::$instance = new self();
            }
            return self::$instance;
        }

        public function getNewConnection() {
            try {
                $connection = new PDO(
                    "mysql:host={$this->host};dbname={$this->db}",
                    $this->username,
                    $this->password
                );
                return $connection;
            } catch (Exception $e) {
                die("Connection error with the Database! \n $e");
            }
        }
    }
?>