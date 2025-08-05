<?php
require_once __DIR__ . '/Database/DbConnection.php';
require_once __DIR__ .'/../configs/Year_Config.php';


    function getIdentità($id) {

        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $sql = "SELECT Nome, Cognome, Ruolo FROM Professori WHERE Id = :id LIMIT 1";
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':id', $id, PDO::PARAM_INT);
        $stmt->execute();
        $identity = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($identity == null) {
            ErrorHandler::notFound();
            return;

        }

        http_response_code(200);
        $dati = array('success' => true, 'nome' => $identity["Nome"], 'cognome' => $identity["Cognome"], 'ruolo' => $identity["Ruolo"]);

        return json_encode($dati);
    }

?>