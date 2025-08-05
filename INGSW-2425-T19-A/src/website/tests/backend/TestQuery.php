<?php
require_once __DIR__ . '/../../php/GetInsegnamenti.php';
require_once __DIR__ . '/../../php/GetCorsi.php';
require_once __DIR__ . '/../../php/GetSessioni.php';
require_once __DIR__ . '/../../php/GetProposte.php';
require_once __DIR__ . '/../../php/GetCalendariConfermati.php';
require_once __DIR__ . '/../../php/GetProposteCalendario.php';
require_once __DIR__ . '/../../php/Login.php';
require_once __DIR__ . '/../../php/AggiungiProposta.php';
require_once __DIR__ . '/../../php/RimuoviProposta.php';
require_once __DIR__ . '/../../php/WhoAmI.php';
require_once __DIR__ . '/../../php/ConfermaCalendario.php';
require_once __DIR__ . '/../../php/ModificaCalendario.php';
require_once __DIR__ . '/../../php/GetAppelli.php';
require_once __DIR__ . '/TestPostGenerazioneCalendari.php'; 


function insertAppello($id, $insegnamento, $insegnamentoNome, $dataEsame, $dataOrale, $aula, $tipo, $sessione, $stato) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $insertSql = 
    " INSERT INTO Appelli (Id,Insegnamento, InsegnamentoNome, DataEsame, DataOrale, Aula, Tipo, Sessione, Stato, AnnoAcc) 
      VALUES (:id, :insegnamento, :insegnamentoNome, :dataEsame, :dataOrale, :aula, :tipo, :sessione, :stato, :annoAcc)
    ";

$aulaJson = json_encode($aula);
$insertStmt = $connection->prepare($insertSql);
$insertStmt->bindParam(':id', $id, PDO::PARAM_INT);
$insertStmt->bindParam(':insegnamento', $insegnamento, PDO::PARAM_INT);
$insertStmt->bindParam(':insegnamentoNome', $insegnamentoNome, PDO::PARAM_STR);
$insertStmt->bindParam(':dataEsame', $dataEsame, PDO::PARAM_STR);
$insertStmt->bindParam(':dataOrale', $dataOrale, PDO::PARAM_STR);
$insertStmt->bindParam(':aula', $aulaJson);
$insertStmt->bindParam(':tipo', $tipo, PDO::PARAM_STR);
$insertStmt->bindParam(':sessione', $sessione, PDO::PARAM_INT);
$insertStmt->bindParam(':stato', $stato, PDO::PARAM_STR);
$insertStmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);


$insertStmt->execute();

}

function insertJoin ($professore, $appello) {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();
    
        $insertSql = 
        " INSERT INTO Professori_Appelli (Professore, Appello) 
          VALUES (:professore, :appello)
        ";

$insertJoinStmt = $connection->prepare($insertSql);
$insertJoinStmt->bindParam(':professore', $professore, PDO::PARAM_INT);
$insertJoinStmt->bindParam(':appello', $appello, PDO::PARAM_INT);


$insertJoinStmt->execute();

}

function deleteAppello($id) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();
    $deleteSql =
     " DELETE FROM Appelli WHERE Appelli.Id = :id
    ";

    $deleteStmt = $connection->prepare($deleteSql);
    $deleteStmt->bindParam(':id', $id, PDO::PARAM_INT);
    $deleteStmt->execute();


}

function deleteJoin ($appello) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $deleteSql = 
    " DELETE FROM Professori_Appelli WHERE Appello = :appello
    ";

$deleteJoinStmt = $connection->prepare($deleteSql);
$deleteJoinStmt->bindParam(':appello', $appello, PDO::PARAM_INT);


$deleteJoinStmt->execute();

}

function clearProposte ($appello) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $clearSql = 
    " DELETE FROM Proposte WHERE Appello = :appello
    ";

$clearStmt = $connection->prepare($clearSql);
$clearStmt->bindParam(':appello', $appello, PDO::PARAM_INT);


$clearStmt->execute();
    
}

function clearCalendarioConfermato ($id ) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $clearSql = 
    " DELETE FROM Calendario WHERE Id = :id
    ";

$clearStmt = $connection->prepare($clearSql);
$clearStmt->bindParam(':id', $id, PDO::PARAM_INT);


$clearStmt->execute();
    
}


function resetAppelli($annoAcc) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $resetSql = "
        UPDATE Appelli
        SET DataOrale = NULL,
            DataEsame = NULL,
            Stato = 'Temporaneo',
            Aula = NULL
        WHERE Appelli.AnnoAcc = :annoAcc
    ";

    $resetStmt = $connection->prepare($resetSql);
    $resetStmt->bindParam(':annoAcc', $annoAcc, PDO::PARAM_INT);
    $resetStmt->execute();
}

function setWorstCase($worstDate, $annoAcc, $sessione) {
    try {

    $db = DbConnection::getInstance();
   $connection = $db->getNewConnection();
    //$testConnection->beginTransaction();


    $setSql = "
        UPDATE Proposte
        JOIN Appelli 
        ON Proposte.Appello = Appelli.Id
        JOIN Insegnamenti
        On Appelli.Insegnamento = Insegnamenti.Id
        SET DataProposta = :worstDate
        WHERE Insegnamenti.Anno = 1 AND
       Appelli.AnnoAcc = :annoAcc
       AND Appelli.Sessione = :sessione
       AND (Appelli.Tipo = 'Scritto + Orale' OR Appelli.Tipo = 'Scritto')
    ";

    $resetStmt = $connection->prepare($setSql);
    $resetStmt->bindParam(':worstDate', $worstDate, PDO::PARAM_STR);
    $resetStmt->bindParam(':annoAcc', $annoAcc, PDO::PARAM_INT);
    $resetStmt->bindParam(':sessione', $sessione, PDO::PARAM_INT);

    $resetStmt->execute();
    //testGetProposteCalendario(2,$annoAcc);

    //$testConnection->rollBack();
    echo("Rollback delle proposte effettuato");
    } catch (Exception $e) {
        echo("Errore nel test");
        exit;
    }
    

} 

function getLastCalendario () {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $getLast = 
    " SELECT *
     FROM Calendario
     ORDER BY Id DESC
     LIMIT 1;
    ";

    $getStmt = $connection->prepare($getLast);
    $getStmt ->execute();

    $calendario = $getStmt->fetch(PDO::FETCH_ASSOC);
    if ($calendario) {
        if (isset($calendario['arrAppelli'])) {
            $calendario['arrAppelli'] = json_decode($calendario['arrAppelli'], true);
        }
        return $calendario;
    } else {
        echo("Errore recupero id");
        exit;
    }

}

// rimuoviamo le proposte di un appello 
function invalidateAppello($appelloId) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();
    $invalidateSql = 
        "   DELETE Proposte
            FROM Proposte
            INNER JOIN Appelli ON Appelli.Id = Proposte.Appello
            WHERE Appelli.Id = :id;

        ";

$invalidateStmt = $connection->prepare($invalidateSql);
$invalidateStmt->bindParam(':id', $appelloId, PDO::PARAM_INT);
$invalidateStmt ->execute();

$row = $invalidateStmt->fetch(PDO::FETCH_ASSOC);

if (!$row) {
    echo("Proposte eliminate");
} else {
    echo("Appello inesistente");
    return;
}


}

function setStato($appello, $stato) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    if ($stato !== 'Definitivo' && $stato !== 'Temporaneo') {
        exit("stato passato non ammesso");
    }

    $setSql = 
    " UPDATE Appelli
      SET Appelli.Stato = :stato
      Where Appelli.Id = :id
      
    ";

    $setStmt = $connection->prepare($setSql);
    $setStmt -> bindParam(':id',$appello, PDO::PARAM_INT);
    $setStmt -> bindParam(':stato',$stato, PDO::PARAM_STR);
    $setStmt->execute();


    if ($setStmt->rowCount() > 0) {
        echo " Stato aggiornato con successo\n";
    } else {
        echo "Nessuna modifica effettuata (ID non trovato o stato già impostato)\n";
    }

}

function clearCalendariProposte($annoAcc) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $deleteSql = 
    " DELETE FROM Calendario WHERE Calendario.Anno = :annoAcc
    ";

$deleteStmt = $connection->prepare($deleteSql);
$deleteStmt -> bindParam(':annoAcc',$annoAcc, PDO::PARAM_INT);
$deleteStmt->execute();


if ($deleteStmt->rowCount() > 0) {
    echo " Eliminazione con successo\n";
} else {
    echo "Errore nell'eliminazione\n";
}

}

function randomReset() {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $randSql = 
    "UPDATE Proposte p
    JOIN Appelli a ON p.Appello = a.Id
    JOIN Professori_Insegnamenti pi ON pi.Insegnamento = a.Insegnamento
    JOIN Insegnamenti ins ON ins.Id = pi.Insegnamento
    SET 
        p.DataProposta = DATE_ADD('2026-01-07', INTERVAL FLOOR(RAND() * DATEDIFF('2026-02-28', '2026-01-07')) DAY),
        p.DataOrale = CASE 
                        WHEN a.Tipo = 'Scritto + Orale' 
                        THEN DATE_ADD('2026-01-07', INTERVAL FLOOR(RAND() * DATEDIFF('2026-02-28', '2026-01-07')) DAY)
                        ELSE NULL
                     END,
        p.Appello = a.Id,
        p.Professore = pi.Professore,
        p.Preferenza = FLOOR(RAND() * 5) + 1
    WHERE (a.Tipo = 'Scritto' OR a.Tipo = 'Scritto + Orale')
      AND a.Sessione = 300
      AND ins.Anno = 1;";

$randStmt = $connection->prepare($randSql);
$randStmt->execute();


$offWeek1= 
" UPDATE Proposte
JOIN Appelli ON Appelli.Id = Proposte.Appello
SET Proposte.DataProposta = DATE_ADD(Proposte.DataProposta, INTERVAL 2 DAY)
WHERE (Appelli.Tipo = 'Scritto' OR Appelli.Tipo = 'Scritto + Orale')
  AND YEAR(Proposte.DataProposta) = 2026
  AND DAYOFWEEK(Proposte.DataProposta) IN (1, 7);
";
$offWeekStmt1 = $connection->prepare($offWeek1);
$offWeekStmt1->execute();


$offWeek2= 
" UPDATE Proposte
JOIN Appelli ON Appelli.Id = Proposte.Appello
SET Proposte.DataOrale = DATE_ADD(Proposte.DataOrale, INTERVAL 2 DAY)
WHERE (Appelli.Tipo = 'Scritto + Orale')
  AND YEAR(Proposte.DataOrale) = 2026
  AND DAYOFWEEK(Proposte.DataOrale) IN (1, 7);
";
$offWeekStmt2 = $connection->prepare($offWeek2);
$offWeekStmt2->execute();


}


?>