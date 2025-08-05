<?php
    require_once __DIR__ . '/Database/DbConnection.php';
    require_once __DIR__ .'/Classi/ErrorHandler.php';

    header('Content-Type: application/json');

    function login($username, $password) {


        if ($username === null || $password === null) {
            ErrorHandler::unauthorizedAccess();
            return;
        }

        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $sql = "SELECT Id, Username, Password FROM Utenti WHERE Username = :username LIMIT 1";
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':username', $username, PDO::PARAM_STR);
        $stmt->execute();
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($user === null) {
            ErrorHandler::unauthorizedAccess();
            return;
        }
        

        if ($password == $user['Password']) {
            $_SESSION['user_id'] = $user['Id']; 
            $_SESSION['username'] = $user['Username'];
            //header('Location: /pages/SchermataInsegnamenti.php');
            http_response_code(200);
            return json_encode(["success" => true, "message" => "Successo"]);
        } else {
            ErrorHandler::unauthorizedAccess("Credenziali non valide");
            return;
            
        }
    }
?>