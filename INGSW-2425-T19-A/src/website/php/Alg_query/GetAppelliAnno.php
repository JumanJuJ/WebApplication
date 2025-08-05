<?php
function getAppelliAnno($insegnamento, $annoAcc){
    
    require_once __DIR__ . '/../Classi/Appelli.php';
    require_once __DIR__ . '/../Classi/ErrorHandler.php';

    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        if (!isCurrentYear($annoAcc)) {
            ErrorHandler::badRequest("Anno non corretto");
            return;
        }

        if (!isValidId($insegnamento)) {
            ErrorHandler::badRequest("Insegnamento non corretto");
            return;
        }

        $sql = "SELECT Appelli.Id, Appelli.Insegnamento, Appelli.InsegnamentoNome,
                       Appelli.Tipo, Appelli.Sessione, Appelli.Stato, Appelli.DataEsame, Appelli.DataOrale, Appelli.Aula
                FROM Appelli 
                JOIN Insegnamenti ON Appelli.Insegnamento = Insegnamenti.Id
                WHERE Appelli.Insegnamento = :insegnamento
                AND Appelli.AnnoAcc = :annoAcc";
        
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':insegnamento', $insegnamento, PDO::PARAM_INT);
        $stmt->bindParam(':annoAcc', $annoAcc, PDO::PARAM_INT);

        $stmt->execute();

        $appelli = [];
        
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $appelli[] = new Appelli(
                $row['Id'],
                $row['Insegnamento'], 
                $row['InsegnamentoNome'], 
                $row['Tipo'], 
                $row["Sessione"],
                $row["Stato"],
                $row['DataEsame'], 
                $row['DataOrale'],
                $row['Aula']
            );
        }

        if (count($appelli) > 0) {
        http_response_code(200);
        return $appelli;
        } else {
            ErrorHandler::badRequest("Insegnamenti richiesti non presenti o non soddifano i requisiti necessari");
            return;
        }

    } catch (Exception $e) {
        http_response_code(500);
        return ['error' => 'Errore durante il recupero degli appelli', 'details' => $e->getMessage()];
    }
}
?>
