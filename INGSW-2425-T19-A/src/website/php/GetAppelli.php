<?php

function getAppelli($userToken, $insegnamento = null, $corso = null, $sessione = null) {
    require_once __DIR__ . '/Database/DbConnection.php';
    require_once __DIR__ . '/Classi/Appelli.php';
    require_once __DIR__ . '/Classi/ErrorHandler.php';
    require_once __DIR__ . '/InputValidation.php';
    require_once __DIR__ . '/../configs/Year_Config.php';



    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        if ($insegnamento !== null && !isValidId($insegnamento)) {
            ErrorHandler::badRequest("L'Id dell'insegnamento è malformato");
        }

        if ($corso !== null && !isValidId($corso)) {
            ErrorHandler::badRequest("L'Id del corso è malformato");
        }

        if ($sessione !== null && !isValidId($sessione)) {
            ErrorHandler::badRequest("L'Id della sessione è malformato");
        }

        // otteniamo gli appelli per uno specifico insegnamento del professore
     if ($sessione === null && $insegnamento !== null && $corso === null ) {
        $sql = "SELECT Appelli.Id, Appelli.Insegnamento AS Insegnamento, Appelli.InsegnamentoNome, Appelli.Tipo, Appelli.Sessione, Appelli.Stato, 
        Appelli.DataEsame, Appelli.DataOrale, Appelli.Aula
        FROM Appelli 
        JOIN Professori_Insegnamenti
        ON Appelli.Insegnamento = Professori_Insegnamenti.Insegnamento
        WHERE Professori_Insegnamenti.Insegnamento = :insegnamento
        AND Professori_Insegnamenti.Professore = :userToken
        AND Appelli.AnnoAcc = :annoAcc";
        
        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':insegnamento', $insegnamento, PDO::PARAM_INT);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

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

        if (count($appelli) > 0 ) {
        http_response_code(200);

        $response = [
            "success" => true,
            "appelli" => array_map(function($appello) {
                return [ 
                    "id" => $appello->getId(),
                    "insegnamento" => $appello->getInsegnamento(),
                    "nomeInsegnamento" => $appello->getInsegnamentoNome(),
                    "dataScritto" => $appello->getDataScritto(),
                    "dataOrale" => $appello->getDataOrale(),
                    "aula" => $appello->getAula(),
                    "tipo" => $appello->getTipo(),
                    "sessione" => $appello->getSessione(),
                    "stato" =>$appello->getStato()
                ];
            }, $appelli)
        ];

        return $response;
    } else {
        ErrorHandler::badRequest("L'appello richiesto è inesistente o non soddisfa i requisiti necessari");
        return ;
    }

        // il professore richeiede gli appelli di tutti i suoi insegnamenti 
    } elseif ( $sessione === null && $insegnamento === null && $corso === null) {
        $sql = 
    "   SELECT Appelli.Id, Appelli.Insegnamento AS Insegnamento, Appelli.InsegnamentoNome, Appelli.Tipo, Appelli.Sessione, Appelli.Stato, 
        Appelli.DataEsame, Appelli.DataOrale, Appelli.Aula
        FROM Appelli
        JOIN Professori_Insegnamenti
        ON Appelli.Insegnamento = Professori_Insegnamenti.Insegnamento
        WHERE Professori_Insegnamenti.Professore = :userToken
        AND Appelli.Stato = 'Definitivo'
        AND Appelli.AnnoAcc = :annoAcc";

        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR-1, PDO::PARAM_INT);
        $stmt->execute();

        $appelli = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $appelli[] = new Appelli(
                $row['Id'],
                $row['Insegnamento'], 
                $row['InsegnamentoNome'], 
                $row['Tipo'], 
                $row['Sessione'],
                $row['Stato'],
                $row['DataEsame'], 
                $row['DataOrale'],
                $row['Aula']
            );
        }

        if (count($appelli) > 0) {
        http_response_code(200);
        return [
            "success" => true,
            "appelli" => array_map(function($appello) {
                return [ 
                    "id" => $appello->getId(),
                    "insegnamento" => $appello->getInsegnamento(),
                    "nomeInsegnamento" => $appello->getInsegnamentoNome(),
                    "dataScritto" => $appello->getDataScritto(),
                    "dataOrale" => $appello->getDataOrale(),
                    "aula" => $appello->getAula(),
                    "tipo" => $appello->getTipo(),
                    "sessione" => $appello->getSessione(),
                    "stato" => $appello->getStato()
                ];
            }, $appelli)
        ];
    } else {
        ErrorHandler::badRequest("L'appello richiesto è inesistente o non soddisfa i requisiti necessari");
        return;
    }

      
    } // i lpresidnete richiede tutti gli appelli del corso di cui è presidente
     elseif ($insegnamento === null && $sessione === null && $corso !== null && verifyIdentity($userToken, $corso)) {
        $sql = 
      " SELECT Appelli.Id, Appelli.Insegnamento AS Insegnamento, Appelli.InsegnamentoNome, Appelli.Tipo, Appelli.Sessione, Appelli.Stato, 
        Appelli.DataEsame, Appelli.DataOrale, Appelli.Aula
        FROM Appelli
        JOIN Corsi_Insegnamenti 
        ON Appelli.Insegnamento = Corsi_Insegnamenti.Insegnamento
        JOIN Professori_Insegnamenti 
        ON Corsi_Insegnamenti.Insegnamento = Professori_Insegnamenti.Insegnamento
        WHERE Corsi_Insegnamenti.Corso = :corso
        AND Appelli.AnnoAcc = :annoAcc
        ";

        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':corso', $corso, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);
        $stmt->execute();

        $appelli = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $appelli[] = new Appelli(
                $row['Id'],
                $row['Insegnamento'], 
                $row['InsegnamentoNome'], 
                $row['Tipo'], 
                $row['Sessione'],
                $row['Stato'],
                $row['DataEsame'],
                $row ['DataOrale'], 
                $row['Aula'] 
            );
        }

        if (count($appelli) > 0) {
        http_response_code(200);
        return [
            "success" => true,
            "appelli" => array_map(function($appello) {
                return [ 
                    "id" => $appello->getId(),
                    "insegnamento" => $appello->getInsegnamento(),
                    "nomeInsegnamento" => $appello->getInsegnamentoNome(),
                    "dataScritto" => $appello->getDataScritto(),
                    "dataOrale" => $appello->getDataOrale(),
                    "aula" => $appello->getAula(),
                    "tipo" => $appello->getTipo(),
                    "sessione" => $appello->getSessione(),
                    "stato" =>$appello->getStato()
                ];
            }, $appelli)
        ];
    } else {
        ErrorHandler::badRequest("L'appello richiesto è inesistente o non soddisfa i requisiti necessari");
        return;

    }
    } //  richiedo tutti gli appelli della sepcifica sessione (per il calendario) 
    elseif ($sessione !== null && $insegnamento !== null && $corso === null) {

        $sql = "
        SELECT Appelli.Id, Appelli.Insegnamento AS Insegnamento, Appelli.InsegnamentoNome, Appelli.Tipo, Appelli.Sessione, Appelli.Stato, 
        Appelli.DataEsame, Appelli.DataOrale, Appelli.Aula
        FROM Appelli
        JOIN Professori_Insegnamenti
        ON Appelli.Insegnamento = Professori_Insegnamenti.Insegnamento
        JOIN Professori_Sessioni
        ON Professori_Sessioni.Professore = Professori_Insegnamenti.Professore
        JOIN Sessioni
        ON Professori_Sessioni.Sessione = Sessioni.Id
        WHERE Professori_Insegnamenti.Professore = :userToken
        AND Professori_Sessioni.Sessione = :sessione
        AND Appelli.Sessione = :sessione
        AND Professori_Insegnamenti.Insegnamento = :insegnamento
        AND Appelli.AnnoAcc = :annoAcc
        AND Sessioni.Stato = 'Attiva' 
        ";

        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindParam(':sessione', $sessione, PDO::PARAM_INT);
        $stmt->bindParam(':insegnamento', $insegnamento, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);
        $stmt->execute();

        $appelli = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $appelli[] = new Appelli(
                $row['Id'],
                $row['Insegnamento'], 
                $row['InsegnamentoNome'], 
                $row['Tipo'], 
                $row["Sessione"],
                $row['Stato'],
                $row['DataEsame'], 
                $row['DataOrale'],
                $row['Aula']
            );
        }

        //if (count($appelli) > 0) {
        http_response_code(200);
            return [
                "success" => true,
                "appelli" => array_map(function($appello) {
                    return [ 
                        "id" => $appello->getId(),
                        "insegnamento" => $appello->getInsegnamento(),
                        "nomeInsegnamento" => $appello->getInsegnamentoNome(),
                        "dataScritto" => $appello->getDataScritto(),
                        "dataOrale" => $appello->getDataOrale(),
                        "aula" => $appello->getAula(),
                        "tipo" => $appello->getTipo(),
                        "sessione" => $appello->getSessione(),
                        "stato" => $appello->getStato()
                    ];
                }, $appelli)
        ];
        /*
    } else {
        ErrorHandler::badRequest("L'appello richiesto è inesistente o non soddisfa i requisiti necessari");
        return;
    }
        */

    } else {
        ErrorHandler::badRequest("Parametri passati non corretti");
    }


    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}

?>
