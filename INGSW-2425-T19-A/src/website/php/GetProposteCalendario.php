<?php
require_once __DIR__ . "/Alg_query/AlgScript.php";
require_once __DIR__ . "/Database/DbConnection.php";
require_once __DIR__ . '/Alg_query/GetSessioniAnno.php';
require_once __DIR__ . "/Classi/Calendario.php";
require_once __DIR__ . "/Classi/Corso.php";
require_once __DIR__ . '/Classi/Proposta.php';
require_once __DIR__ . '/Classi/Appelli.php';
require_once __DIR__ .'/../configs/Year_Config.php';
require_once __DIR__ .'/Classi/ErrorHandler.php';
require_once __DIR__ . '/InputValidation.php';
require_once __DIR__ . '/../tests/backend/TestQuery.php';


function getCalendariProposte($connection, $corsoId, $anno) {
    $sql = " 
        SELECT Calendario.Id, Calendario.arrAppelli, Calendario.Corso, Calendario.Anno, Calendario.Stato
        FROM Calendario
        WHERE Calendario.Stato = 'NonConfermato'
        AND Calendario.Corso = :corsoId
        AND Calendario.Anno = :anno
    ";

    $stmt = $connection->prepare($sql);
    $stmt->bindParam(':corsoId', $corsoId, PDO::PARAM_INT);
    $stmt->bindParam(':anno', $anno, PDO::PARAM_INT);
    $stmt->execute();

    $calendariProposte = [];
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        $calendariProposte[] = new Calendario(
            $row['Id'], 
            $row['Stato'],
            $row['Corso'],  
            $row['Anno'], 
            $row['arrAppelli']
        );
    }

    return $calendariProposte;
}


function getProposteCalendario($userToken, $anno, $test = null) {

    try {

        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();



        if (!isCurrentYear($anno)) {
            ErrorHandler::badRequest("Formato dell'anno specificato non corretto");
            return;
        }
    
        // Recupero il corso del presidente
        $corsoQuery = "
            SELECT Corsi.Id, Corsi.Nome, Corsi.Durata
            FROM Corsi
            JOIN Professori ON Professori.Corso = Corsi.Id
            WHERE Professori.Id = :userToken
        ";

        $stmt = $connection->prepare($corsoQuery);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->execute();

        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!$row) {
            ErrorHandler::notFound("Errore nel recupero del corso ");
            return;
        }

        $corso = new Corso($row["Id"], $row["Nome"], $row["Durata"]);
        $corsoId = $corso->getId();

        if (!VerifyIdentity($userToken, $corsoId)) {
            ErrorHandler::forbidden("Permessi non presenti");
            return;
        }

        $checkSql = 
        "
        SELECT Calendario.Id, Calendario.arrAppelli, Calendario.Anno, Calendario.Corso, Calendario.Stato
        FROM Calendario 
        WHERE Calendario.Corso = :corso
        AND Calendario.Stato = 'Confermato'
        AND Calendario.Anno = :anno;
        ";
        
        $stmtCheck = $connection->prepare($checkSql);
        $stmtCheck->bindParam(':corso', $corsoId, PDO::PARAM_INT);
        $stmtCheck->bindParam(':anno', $anno, PDO::PARAM_INT);
        $stmtCheck->execute();

        $calendariConfermati =  [];

        while ($row = $stmtCheck->fetch(PDO::FETCH_ASSOC)) {
            $calendariConfermati[] = new Calendario(
                $row['Id'], 
                $row['Stato'],
                $row['Corso'],  
                $row['Anno'], 
                $row['arrAppelli']
    
            );
        }
    
        if (count($calendariConfermati) > 0) {
            ErrorHandler::notFound("Nessun calendario disponibile, il Calendario è già stato confermato");
            return;
        }

        $calendariProposte = getCalendariProposte($connection, $corsoId, $anno);

        // Se non ci sono proposte, eseguiamo l'algoritmo 
        if (empty($calendariProposte)) {
            if ($test === true) {
                setWorstCase('2026-01-09', 2025,300);
                echo("Setup corrretto del worst case");
            }
            AlgScript($corso, $anno);
            
            $calendariProposte = getCalendariProposte($connection, $corsoId, $anno);
            

        }

        if (empty($calendariProposte)) {
            ErrorHandler::internalServerError("Non è stato possibile recuperare le proposte di calendario");
            return;
        }

        http_response_code(200);
        return [
            "success" => true,
            "Calendari" => array_map(function ($calendario) {
                return [
                    "id" => $calendario->getID(),
                    "corso" => $calendario->getCorso(),
                    "anno" => $calendario->getAnno(),
                    "stato" => $calendario->getStato(),
                    "arrAppelli" => $calendario->getarrAppelli()

                ];
            }, $calendariProposte),

        ];

        if ($test) {
            $connection->rollBack();
            echo("Rollback delle proposte effettuato");


        }
        

        

    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}
?>
