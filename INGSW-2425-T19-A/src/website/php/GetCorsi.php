<?php
function getCorsi($userToken) {
require_once __DIR__ . '/Database/DbConnection.php';
require_once __DIR__ . '/Classi/Corso.php'; 
require_once __DIR__ . "/Classi/ErrorHandler.php";
require_once __DIR__ .'/../configs/Year_Config.php';

try {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $sql = 
 
    "SELECT 
    Corsi.Id AS corso_Id,
    Corsi.Nome AS corso_Nome,
    Corsi.Durata AS corso_Durata,
    GROUP_CONCAT(Insegnamenti.Id) AS arr_Insegnamenti
    FROM 
    Corsi
    JOIN 
    Corsi_Insegnamenti ON Corsi.Id = Corsi_Insegnamenti.Corso
    JOIN 
    Insegnamenti ON Corsi_Insegnamenti.Insegnamento = Insegnamenti.Id
    JOIN 
    Professori ON Corsi.id = Professori.Corso
    WHERE 
    Professori.Id = :userToken
    AND Professori.Ruolo = 'Professore + Presidente'
    AND Corsi.AnnoAcc = :annoAcc
    GROUP BY 
    Corsi.Id;
";
    
    
    $stmt = $connection->prepare($sql);
    $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
    $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

    $stmt->execute();

    $corsi = [];
    
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $corsi[] = new Corso(
            $row['corso_Id'],
            $row['corso_Nome'], 
            $row['corso_Durata'], 
            $row['arr_Insegnamenti']

       
        );
    }

    if (count($corsi) > 0) {

    http_response_code(200);

    $response = [
        "success" => true,
        "corso" => array_map(function($corso) {
            return [
                "id" => $corso->getID(),
                "nome" => $corso->getNome(),
                "durata" =>$corso->getDurata(),
                "arr_Insegnamenti" => $corso->getArr_Insegnamenti(),

            ];
        }, $corsi)
    ];

    return $response;

  } else {
    ErrorHandler::badRequest("Il Corso richiesto non soddisfa i requisiti oppure e' inesistente");
    return;

    }

} catch (Exception $e) {
    return json_encode([
        "message" => "Internal Server Error", 
        "error" => $e->getMessage()
    ]);
}
}

?>