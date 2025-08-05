<?php
function getSessioni($userToken){
    require_once __DIR__ . '/Database/DbConnection.php';
    require_once __DIR__ . '/Classi/Sessione.php';
    require_once __DIR__ .'/../configs/Year_Config.php';
    require_once __DIR__ . '/Classi/ErrorHandler.php';


    

    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $sql = "SELECT Sessioni.Id, Sessioni.Inizio, Sessioni.Fine, Sessioni.Stato
         FROM Sessioni
         JOIN Professori_Sessioni
         ON Sessioni.Id = Professori_Sessioni.Sessione
         WHERE 
         Professori_Sessioni.Professore = :userToken
         AND Sessioni.AnnoAcc = :annoAcc"; 
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc',YEAR, PDO::PARAM_INT);


        $stmt->execute();

        $sessioni = [];  

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) { 
            $sessioni[] = new Sessione($row['Id'], $row['Inizio'], $row['Fine'], $row['Stato']);
        }


        if (count($sessioni) > 0) {
        http_response_code(200); 

        $response = [
            "success" => true,
            "sessione" => array_map(function($sessione) { 
                
                return [
                    "id" => $sessione->getId(),
                    "inizio" => $sessione->getInizio(),
                    "fine" => $sessione->getFine(),
                    "stato" =>$sessione->getStato()
                ];
            }, $sessioni)
        ];

        return $response;
    } else {
        ErrorHandler::badRequest("La Sessione richiesta non soddifsa i requisiti o non è presente");
        return;

    }

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}
?>