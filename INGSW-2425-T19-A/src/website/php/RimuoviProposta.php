<?php

function rimuoviProposta($userToken, $id, $test = null) {
    require_once __DIR__ . '/Database/DbConnection.php';
    require_once __DIR__ . '/../configs/Year_Config.php';
    require_once __DIR__ .'/Classi/ErrorHandler.php';
    require_once __DIR__ . '/InputValidation.php';


    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();
        if ($test) {
            $connection->beginTransaction();
        }

        if (!isValidId($id)) {
            ErrorHandler::badRequest("L'Id specificato non è nel formato corretto");
            return;
        }

        if (!checkStateProposta()) {
        ErrorHandler::badRequest ("Non e' più possibili modificare le proposte");
        return;

    }

        
        // Verifichiamo prima se la proposta esiste per il professore e l'id 
        $checkQuery = "SELECT 1
        FROM Proposte
        JOIN Appelli
        ON Proposte.Appello = Appelli.Id
        WHERE Proposte.Id = :id
        AND Proposte.Professore = :userToken
        AND Appelli.Stato = 'Temporaneo'
        AND Appelli.AnnoAcc = :annoAcc
           ";
        $stmt = $connection->prepare($checkQuery);
        $stmt->bindParam(':id', $id);
        $stmt->bindParam(':userToken', $userToken);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

        $stmt->execute();



        
        // Se la proposta esiste,cancello
        if ($stmt->rowCount() > 0) {
            $deleteQuery = "DELETE FROM Proposte WHERE Id = :id AND Professore = :userToken";
            $deleteStmt = $connection->prepare($deleteQuery);
            $deleteStmt->bindParam(':id', $id);
            $deleteStmt->bindParam(':userToken', $userToken);
            $deleteStmt->execute();
            if ($test) {
                $connection->rollback();
                echo("Eliminazione effettuata su proposta $id \n");
                echo("Eseguito il rollback sull' eliminazione della proposta $id ");
                return ["success" =>true];
            }

            http_response_code(200);
            return json_encode(["success" => true, "message" => "Proposta rimossa con successo."]);
       } else {
        ErrorHandler::badRequest("La Proposta specificata non soddisfa i requisiti o non è presente ");
        return;
       }


    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}

?>
