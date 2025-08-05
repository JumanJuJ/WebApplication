<?php

function getInsegnamentiAnno($anno, $corso, $annoAcc) {
    require_once __DIR__ . '/../Classi/Insegnamenti.php';

    if (!isValidId($corso)) {
        ErrorHandler::badRequest("Corso non corretto");
        return;
    }

    if (!isCurrentYear($annoAcc)) {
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

        $sql = "SELECT Id, Nome, Anno
         FROM Insegnamenti
         JOIN Corsi_Insegnamenti
         ON Insegnamenti.Id = Corsi_Insegnamenti.Insegnamento
         WHERE 
         Corsi_Insegnamenti.Corso = :corso
         AND Insegnamenti.Anno = :anno 
         AND Insegnamenti.AnnoAcc = :annoAcc;"; 
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':corso', $corso);
        $stmt->bindParam(':anno', $anno);
        $stmt->bindParam(':annoAcc', $annoAcc);


        $stmt->execute();

        $insegnamenti = [];   // inizializziamo un array vuoto insegnamenti

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) { // per ogni riga del risultato della fetch creo un nuovo oggetto e lo inserisco nell'array 
            $insegnamenti[] = new Insegnamenti($row['Id'], $row['Nome'], $row['Anno']);
        }
        
        if (count($insegnamenti) > 0) {
            http_response_code(200); 
            return $insegnamenti;
            } else 
            {
                ErrorHandler::badRequest("Insegnamenti richiesta non presenta o non soddisfano i requisiti necessari ");
                return;
            }



    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);

    }
}
?>
