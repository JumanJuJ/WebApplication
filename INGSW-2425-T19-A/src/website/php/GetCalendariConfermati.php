<?php
require_once __DIR__ . "/Database/DbConnection.php";
require_once __DIR__ . "/Classi/Calendario.php";
require_once __DIR__ . "/Classi/Corso.php";
require_once __DIR__ . "/Classi/ErrorHandler.php";
require_once __DIR__ . '/InputValidation.php';



function getCalendariConfermati($userToken, $anno, $corso) {

    if (!isValidAnno($anno)) {
        ErrorHandler::badRequest();
        return;
    }

    if (!isValidId($corso)) {
        ErrorHandler::badRequest();
        return;
    }


    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        //check identità
        $sqlCheck = 
        " SELECT Professori.Id
          FROM Professori
          WHERE Professori.Id = :userToken
        ";

        $stmtCheck = $connection->prepare($sqlCheck);
        $stmtCheck->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmtCheck->execute();
        $row = $stmtCheck->fetch(PDO::FETCH_ASSOC);
        if (!$row) {
            ErrorHandler::forbidden("Non hai i permessi richiesti");
            return;        
        }

        $sql = "
        SELECT Calendario.Id, Calendario.arrAppelli, Calendario.Anno, Calendario.Corso, Calendario.Stato
        FROM Calendario 
        WHERE Calendario.Corso = :corso
        AND Calendario.Stato = 'Confermato'
        AND Calendario.Anno = :anno
    ";
    
    $stmt = $connection->prepare($sql);
    $stmt->bindParam(':corso', $corso, PDO::PARAM_INT);
    $stmt->bindParam(':anno', $anno, PDO::PARAM_INT);
    $stmt->execute();

    $calendariConfermati = [];

    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $calendariConfermati[] = new Calendario(
            $row['Id'], 
            $row['Stato'],
            $row['Corso'],  
            $row['Anno'], 
            $row['arrAppelli']

        );
    }

    //if (count($calendariConfermati) > 0) {
    http_response_code(200);

    $response = [
        "success" => true,
        "Calendari" => array_map(function($calendario) {
            return [
                "id" => $calendario->getID(),
                "anno" => $calendario->getAnno(),
                "corso" =>$calendario->getCorso(),
                "stato" =>$calendario->getStato(),
                "arrAppelli" => $calendario->getarrAppelli()


            ];
        }, $calendariConfermati)
    ];

    return $response;
//} else { 
  //  ErrorHandler::badRequest("Il Calendario richiesto non soddisfa i requisiti oppure e' inesistente ");   
    //return;

//}
}

    catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }

    return $calendariConfermati;
}
