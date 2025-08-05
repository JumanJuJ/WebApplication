<?php


function verifyIdentity($userToken, $corso) {
    
    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        // Verifichimao  che il calendario sia richiesto da un presidente del corso specificato
        $sql = "SELECT *
                FROM Professori
                WHERE Professori.Corso = :corso
                AND Professori.Ruolo = 'Professore + Presidente'
                AND Professori.Id = :userToken";

        $stmt = $connection->prepare($sql);
        $stmt->bindParam(':corso', $corso);
        $stmt->bindParam(':userToken', $userToken);
        $stmt->execute();

        return $stmt->rowCount() > 0;
    } catch (Exception $e) {
        http_response_code(500);
        return ["message" => "Internal Server Error"];
    }
}

function isValidDateTime($dataProposta) {
    if ($dataProposta === null) return false;
    // Verifichiamo che il formato della data sia yyyy-mm-dd hh:mm:ss
    $format = '/^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$/';
    return preg_match($format, $dataProposta);
}

function isValidPreferenza($preferenza) {
    return is_numeric($preferenza) && $preferenza >= 1 && $preferenza <= 5;
    
}

function isValidAnno($anno) {
    return is_numeric($anno) && strlen($anno) === 4 && $anno >= 2023 && $anno <= 2025;
}

function isValidId($id) {
    return is_numeric($id) && $id > 0 && intval($id) == $id;

}

function isCurrentYear($anno) {
    return is_numeric($anno) && $anno == YEAR;
}

function isValidEmail($username) {
    $pattern = '/^[a-z]+\.[a-z]+@docenti\.unipr\.it$/';
    return preg_match($pattern,$username);

}

function isValidPassword($password) {
    $pattern = '/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/';
    return preg_match($pattern,$password);

}


function checkRange($proposta1, $tipoAppello, $dataInizio, $dataFine) {
        
    $data = ($tipoAppello === 'Scritto' || $tipoAppello === 'Scritto + Orale') ? 
            $proposta1->getDate() : 
            $proposta1->getDataOrale();

    if (strtotime($data) < strtotime($dataInizio) || strtotime($data) > strtotime($dataFine)) {
        echo("error1");
        var_dump($proposta1);
        return false; // Fuori dal range
    }

    return true;

}

function checkRange2($dataScritto, $dataOrale, $tipoAppello, $dataInizio, $dataFine) {
    if ($tipoAppello === 'Scritto') {
        return strtotime($dataScritto) >= strtotime($dataInizio) &&
               strtotime($dataScritto) <= strtotime($dataFine);
    }

    if ($tipoAppello === 'Orale') {
        return strtotime($dataOrale) >= strtotime($dataInizio) &&
               strtotime($dataOrale) <= strtotime($dataFine);
    }

    if ($tipoAppello === 'Scritto + Orale') {
        return strtotime($dataScritto) >= strtotime($dataInizio) &&
               strtotime($dataScritto) <= strtotime($dataFine) &&
               strtotime($dataOrale) >= strtotime($dataInizio) &&
               strtotime($dataOrale) <= strtotime($dataFine);
    }

    return false;
}

function checkRange3($data, $dataInizio, $dataFine) {
    if ($data === null) return false;
    $timestamp = strtotime($data);
    if ($timestamp === false) return false;

    return ($timestamp >= strtotime($dataInizio) && $timestamp <= strtotime($dataFine));
}



function getSessioneFromAppello($appelloId) {
    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $getSess = "
            SELECT Sessioni.*
            FROM Sessioni
            JOIN Appelli ON Appelli.Sessione = Sessioni.Id
            WHERE Sessioni.Stato = 'Attiva'
            AND Appelli.Id = :appello
        ";

        $stmtGetSess = $connection->prepare($getSess);
        $stmtGetSess->bindParam(':appello', $appelloId);
        $stmtGetSess->execute();

        $sessione = $stmtGetSess->fetch(PDO::FETCH_ASSOC); 

        if ($sessione) {
            return new Sessione($sessione["Id"], $sessione["Inizio"], $sessione["Fine"], $sessione["Stato"]);
        } else {
            ErrorHandler::badRequest();
            return; 
        }

    } catch (Exception $e) {
        http_response_code(500);
        return ["message" => "Internal Server Error"];
    }
}

function getTipoFromAppello ($appelloId) {
    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $getApp = "
            SELECT *
            FROM Appelli
            WHERE Appelli.Id = :appello
        ";

        $stmtGetApp = $connection->prepare($getApp);
        $stmtGetApp->bindParam(':appello', $appelloId);
        $stmtGetApp->execute();

        $appello = $stmtGetApp->fetch(PDO::FETCH_ASSOC); 

        if ($appello) {
            return new Appelli ($appello["Id"], 
            $appello["Insegnamento"],
            $appello["InsegnamentoNome"],
            $appello ["Tipo"],
            $appello["Sessione"],
            $appello["Stato"],
            $appello["DataEsame"],
            $appello["DataOrale"],
            $appello["Aula"]
        );
        } else {
            return null; 
        }

    } catch (Exception $e) {
        http_response_code(500);
        return ["message" => "Internal Server Error"];
    }

}

function checkStateProposta () {

    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $get = "
        SELECT *
        FROM Calendario
        WHERE Calendario.Anno = :annoAcc
    ";

    $stmtGetApp = $connection->prepare($get);
    $stmtGetApp->bindValue(':annoAcc', YEAR);
    $stmtGetApp->execute();

    $calendario = $stmtGetApp->fetch(PDO::FETCH_ASSOC);

    if ($calendario) {
        return false;

    } else {
        return true;

    }


}

function getAnnoInsegnamento($insegnamento) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $get = "
        SELECT Insegnamenti.Anno
        FROM Insegnamenti
        WHERE Insegnamenti.Id = :insegnamento
    ";

    $stmtGetApp = $connection->prepare($get);
    $stmtGetApp->bindParam(':insegnamento', $insegnamento, PDO::PARAM_INT);
    $stmtGetApp->execute();

    $anno = $stmtGetApp->fetch(PDO::FETCH_ASSOC);

    if ($anno) {
        return $anno;
    } else {
        http_response_code(500);
        return ["message" => "Internal Server Error"];

    }



}

function checkDuplicateProposta($appello, $dataProposta) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $check = 
    "SELECT Proposte.Id, Proposte.Appello, Proposte.Preferenza, Proposte.DataProposta, Proposte.DataOrale
     FROM Proposte
     JOIN Appelli
     ON Proposte.Appello = Appelli.Id
     WHERE Proposte.Appello = :appello";

    $stmtcheck = $connection->prepare($check);
    $stmtcheck->bindParam(':appello', $appello, PDO::PARAM_INT);
    $stmtcheck->execute();

    $proposte = []; 

    while ($row = $stmtcheck->fetch(PDO::FETCH_ASSOC)) { 
        $proposte[] = new Proposta($row['Id'], $row['Appello'], $row['Preferenza'], $row['DataProposta'], $row['DataOrale']);
    }

    // Estrai solo la parte di data da $dataProposta
    $dataPropostaSoloData = date("Y-m-d", strtotime($dataProposta));

    foreach ($proposte as $proposta) {
        $dataPropostaEsistente = date("Y-m-d", strtotime($proposta->getDate()));

        if ($dataPropostaEsistente === $dataPropostaSoloData) {
            return true;
        }
    }

    return false;
}

function checkAppelloId ($id) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $get = 
    "SELECT *
    FROM Appelli
    WHERE Appelli.Id = :id
    AND Appelli.AnnoAcc = :annoAcc
    ";

    $stmtcheck = $connection->prepare($get);
    $stmtcheck->bindParam(':id', $id, PDO::PARAM_INT);
    $stmtcheck->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);
    $stmtcheck->execute();

    $row = $stmtcheck->fetch(PDO::FETCH_ASSOC);

    if ($row > 0) {
        return true;
    } else 
    {
        return false;
    }

}



?>