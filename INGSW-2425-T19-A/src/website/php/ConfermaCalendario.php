<?php

require_once __DIR__ . "/InputValidation.php";
require_once __DIR__ . "/Database/DbConnection.php";
require_once __DIR__ . "/Classi/Corso.php";
require_once __DIR__ . "/Classi/Calendario.php";
require_once __DIR__ . "/Classi/Aula.php";
require_once __DIR__ . "/Classi/Appelli.php";
require_once __DIR__ . "/Classi/ErrorHandler.php";
require_once __DIR__ . "/../configs/Year_Config.php";

function deleteRoutine ($arrAppelli, $connection) {
    $deleteSql = 
    "DELETE
     FROM Appelli
     WHERE Appelli.AnnoAcc = :annoAcc
     
    ";


$stmtDEL = $connection->prepare($deleteSql);

$stmtDEL->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);
$stmtDEL->execute();
}
function insertRoutine($arrAppelli, $connection) {
    try {
        $stmtCheckBefore = $connection->prepare("SELECT COUNT(*) AS TOT_COUNT FROM Appelli");
        $stmtCheckBefore->execute();
        $rowBefore = $stmtCheckBefore->fetch(PDO::FETCH_ASSOC);
        $totCountBefore = $rowBefore['TOT_COUNT'];

        $counter = 0;

        foreach ($arrAppelli as $appello) {
            $sqlInsert = 
            " INSERT INTO Appelli (Id, Insegnamento, InsegnamentoNome, DataEsame, DataOrale, Aula, Tipo, Sessione, Stato, AnnoAcc)
              VALUES (:id, :insegnamento, :insegnamentoNome, :dataEsame, :dataOrale, :aula, :tipo, :sessione, 'Definitivo', :annoAcc)
            ";

            $id = $appello ['id'];
            $insegnamento = $appello ['insegnamento'];
            $insegnamentoNome = $appello ['nomeInsegnamento'];
            $dataEsame = $appello ['dataScritto'] ?? null;
            $dataOrale = $appello ['dataOrale'] ?? null;

            $aulaJson = json_encode($appello['aula']);

            $tipo = $appello['tipo'];
            $sessione = $appello ['sessione'];

            $stmt = $connection->prepare($sqlInsert);
            $stmt->bindParam(':id', $id, PDO::PARAM_INT);
            $stmt->bindParam(':insegnamento', $insegnamento, PDO::PARAM_INT);
            $stmt->bindParam(':insegnamentoNome', $insegnamentoNome, PDO::PARAM_STR);
            $stmt->bindParam(':dataEsame', $dataEsame, PDO::PARAM_STR);
            $stmt->bindParam(':dataOrale', $dataOrale, PDO::PARAM_STR);
            $stmt->bindParam(':aula', $aulaJson, PDO::PARAM_STR);
            $stmt->bindParam(':tipo', $tipo, PDO::PARAM_STR);
            $stmt->bindParam(':sessione', $sessione, PDO::PARAM_INT);
            $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);


            $stmt->execute();
            $counter++;
        }

        // controlliamo che nessun appello sia disperso 
        $stmtCheckAfter = $connection->prepare("SELECT COUNT(*) AS TOT_COUNT FROM Appelli");
        $stmtCheckAfter->execute();
        $rowAfter = $stmtCheckAfter->fetch(PDO::FETCH_ASSOC);
        $totCountAfter = $rowAfter['TOT_COUNT'];

        if ($totCountAfter - $totCountBefore === $counter) {
            http_response_code(200);
        } else {
            ErrorHandler::internalServerError("inserimento fallito");
            return;
        }
    } catch (Exception $e) {
        echo json_encode(["message" => "Insertion Error", "error" => $e->getMessage()]);
        http_response_code(500);
        return;
    }
}


function confermaCalendario($userToken, $id, $test = false) {
    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        // Recupero il corso del professore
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
            ErrorHandler::notFound("Corso non trovato");
            return;
        }

        $corso = new Corso($row["Id"], $row["Nome"], $row["Durata"]);
        $corsoId = $corso->getId();

        if (!verifyIdentity($userToken, $corsoId)) {
            ErrorHandler::forbidden("Permessi mancanti");
        }


        // modifichiamo la tabella del database

        $update = 
            "UPDATE Calendario
            SET Calendario.Stato = 'Confermato'
            WHERE Calendario.Id = :id
            AND Calendario.Corso = :corso
            AND Calendario.Stato = 'NonConfermato'
            AND Calendario.Anno = :annoAcc
            ";

        $stmt = $connection->prepare($update);
        $stmt->bindParam(':id', $id, PDO::PARAM_INT);
        $stmt->bindParam(':corso', $corsoId, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

        $stmt->execute();

        if ($stmt->rowCount() > 0 ) {
            $select = 
            " SELECT Calendario.Id, Calendario.Corso, Calendario.Anno, Calendario.Stato, Calendario.arrAppelli
              FROM Calendario
              WHERE Calendario.Id = :id
              AND Calendario.Stato = 'Confermato'
            ";

            $selectStmt = $connection->prepare($select);
            $selectStmt->bindParam("id", $id, PDO::PARAM_INT);
            $selectStmt->execute();

            $row = $selectStmt->fetch(PDO::FETCH_ASSOC);
            $arrAppelli = json_decode($row['arrAppelli'], true);
                $calendarioConfermato = new Calendario (
                    $row['Id'],
                    $row['Stato'],
                    $row['Corso'],
                    $row['Anno'],
                    $arrAppelli
                );
    
            deleteRoutine($arrAppelli, $connection);    
            insertRoutine($arrAppelli, $connection);
            http_response_code(200);
            if ($test) {
            return (["success" => true, "message" => "Operazione di conferma eseguita correttamente"]);

            } 
            echo json_encode (["success" => true, "message" => "Operazione di conferma eseguita correttamente"]);

        
         }else {
            ErrorHandler::badRequest("Non è stato possibile confermare il calendario");
            return;

        }



    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
}
?>
