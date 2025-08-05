<?php
function getSessioniAnno($corso, $anno) {
    require_once __DIR__ . '/../Classi/Sessione.php';
    require_once __DIR__ . '/../Database/DbConnection.php';

    if (!isValidId($corso)) {
        ErrorHandler::badRequest("Corso non corretto");
        return;
    }

    if (!isValidId($anno)) {
        ErrorHandler::badRequest("Anno non corretto");
        return;
    }



try {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $sql = "SELECT DISTINCT Sessioni.Id, Sessioni.Inizio, Sessioni.Fine, Sessioni.Stato
            FROM Sessioni
            JOIN Professori_Sessioni
            ON Sessioni.Id = Professori_Sessioni.Sessione
            JOIN Professori_Insegnamenti
            ON Professori_Insegnamenti.Professore = Professori_Sessioni.Professore
            JOIN Insegnamenti
            ON Insegnamenti.Id = Professori_Insegnamenti.Insegnamento
            JOIN Corsi_Insegnamenti
            ON Corsi_Insegnamenti.Insegnamento = Insegnamenti.Id
            WHERE Insegnamenti.Anno = :anno
            AND Corsi_Insegnamenti.Corso = :corso
            AND Sessioni.Stato = 'Attiva'
            AND Sessioni.AnnoAcc = :annoAcc ";

    $stmt = $connection->prepare($sql);
    $stmt->bindParam(':anno', $anno, PDO::PARAM_INT);
    $stmt->bindParam(':corso', $corso, PDO::PARAM_INT);
    $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);
    $stmt->execute();

    $sessioni = [];

    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $sessioni[] = new Sessione($row['Id'], $row['Inizio'], $row['Fine'], $row['Stato']);
    }

    if (count($sessioni) > 0) {
        http_response_code(200); 
        return $sessioni;
        } else 
        {
            ErrorHandler::badRequest("Aula richiesta non presenta o non soddisfa i requisiti necessari ");
            return;
        }

} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
}
}



?>