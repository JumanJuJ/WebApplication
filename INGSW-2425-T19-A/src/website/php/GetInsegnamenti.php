<?php

function getInsegnamenti($userToken) {
    require_once __DIR__ . '/Database/DbConnection.php';
    require_once __DIR__ . '/Classi/Insegnamenti.php'; 
    require_once __DIR__ .'/../configs/Year_Config.php';
    require_once __DIR__ .'/Classi/ErrorHandler.php';


    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $sql = "SELECT Id, Nome
         FROM Insegnamenti
         JOIN Professori_Insegnamenti
         ON Insegnamenti.Id = Professori_Insegnamenti.Insegnamento
         WHERE 
         Professori_Insegnamenti.Professore = :userToken
         AND Insegnamenti.AnnoAcc = :annoAcc"; 

        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);
        $stmt->execute();

        $insegnamenti = [];

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) { 
            $insegnamenti[] = new Insegnamenti($row['Id'], $row['Nome']);
        }

        if (count($insegnamenti) > 0) {

            http_response_code(200); 

            $response = [
                "success" => true,
                "insegnamenti" => array_map(function($insegnamento) { 
                    return [
                        "id" => $insegnamento->getId(),
                        "nome" => $insegnamento->getNome(),
                    ];
                }, $insegnamenti)
            ];

            return $response;
        } else {
            ErrorHandler::badRequest("L'insegnamento richiesto non soddisfa i requisiti oppure e' inesistente");
            return;

        }

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}
?>
