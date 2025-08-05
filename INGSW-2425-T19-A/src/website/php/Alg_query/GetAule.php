<?php

function getAule($corso, $anno, $sessione) {
    require_once __DIR__ . '/../Classi/Aula.php';

    if (!isValidId($corso)) {
        ErrorHandler::badRequest("Corso non corretto");
        return;
    }

    if (!isValidId($sessione)) {
        ErrorHandler::badRequest("Sessione non corretta");
        return;
    }

    if (!isValidId($anno)) {
        ErrorHandler::badRequest("Anno non corretto");
        return;
    }


    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $sql = "SELECT Id, Plesso, Lettera, Stato
         FROM Aule
         JOIN
         Aula_Corso_Anno_Sessione ON Aule.Id = Aula_Corso_Anno_Sessione.Aula
         WHERE 
         Aule.Stato = 'Libera'
         AND Aula_Corso_Anno_Sessione.Corso = :corso
         AND Aula_Corso_Anno_Sessione.Anno = :anno
         AND Aula_Corso_Anno_Sessione.Sessione = :sessione ;"; 
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':corso', $corso);
        $stmt->bindParam(':anno', $anno);
        $stmt->bindParam(':sessione', $sessione);


        $stmt->execute();

        $aule = [];

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $aule[] = new Aula($row['Id'], $row['Plesso'], $row['Lettera'], $row['Stato']);
        }

        if (count($aule) > 0) {
        http_response_code(200); 
        return $aule;
        } else 
        {
            ErrorHandler::badRequest("Aula richiesta non presenta o non soddisfa i requisiti necessari ");
            return;
        }



    } catch (Exception $e) {
        http_response_code(500);
        return ['error' => 'Errore durante il recupero degli appelli', 'details' => $e->getMessage()];
    }
}


function setToOccupata($aulaDEL) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $setSql = 
    " UPDATE Aule
      SET Aule.Stato = 'Occupata'
      WHERE Aule.Id = :id
    ";
    $id = $aulaDEL->getId();
    $setStmt = $connection->prepare($setSql);
    $setStmt->bindParam("id", $id, PDO::PARAM_INT);
    $setStmt->execute();

    $row = $setStmt->rowCount();
    if ($row <= 0){
        ErrorHandler::internalServerError();
        return;
    }
    
    

}
?>
