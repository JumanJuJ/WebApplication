<?php

function getProposte($userToken, $appelloId) {
    require_once __DIR__ . '/Database/DbConnection.php';
    require_once __DIR__ . '/Classi/Proposta.php'; 
    require_once __DIR__ .'/../configs/Year_Config.php';
    require_once __DIR__ . '/Classi/ErrorHandler.php';
    require_once __DIR__ . '/InputValidation.php';



    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        if (!isValidId($appelloId)) {
            ErrorHandler::badRequest("L' id appello richiesto non è in forma corretta");
            return;

        }

        $sql = 
        "SELECT Proposte.Id, Proposte.Appello, Proposte.Preferenza, Proposte.DataProposta, Proposte.DataOrale
         FROM Proposte
         JOIN Appelli
         ON Proposte.Appello = Appelli.Id
         WHERE 
         Proposte.Professore =  :userToken
         AND Proposte.Appello = :appelloId
         AND Appelli.AnnoAcc =  :annoAcc;"; 

        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindParam(':appelloId', $appelloId, PDO::PARAM_INT);
        $stmt->bindvalue(':annoAcc', YEAR, PDO::PARAM_INT);


        $stmt->execute();

        $proposte = []; 

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) { 
            $proposte[] = new Proposta($row['Id'],$row['Appello'], $row['Preferenza'], $row['DataProposta'],  $row['DataOrale']);
        }

        if (count($proposte) > 0) {
        http_response_code(200); 

        $response = [
            "success" => true,
            "proposta" => array_map(function($proposta) { 
                return [
                    "id" => $proposta->getId(),
                    "AppelloId" => $proposta->getAppelloId(),
                    "dataScritto" => $proposta->getDate(),
                    "dataOrale" => $proposta->getDataOrale(),
                    "preferenza" => $proposta->getPreferenza()

                ];
            }, $proposte)
        ];

        return $response;
    } else {
        ErrorHandler::badRequest("Proposte richieste non soddifano le i requisiti o sono inesistenti");
        return;
    }

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}
?>
