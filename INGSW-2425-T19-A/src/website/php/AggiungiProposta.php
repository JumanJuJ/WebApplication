<?php
require_once __DIR__ . '/Database/DbConnection.php';
require_once __DIR__ . '/../configs/Year_Config.php';
require_once __DIR__ . '/Classi/ErrorHandler.php';
require_once __DIR__ . '/Classi/Proposta.php';
require_once __DIR__ . '/InputValidation.php';
require_once __DIR__ . '/Classi/Sessione.php';
require_once __DIR__ . '/Classi/Appelli.php';




function aggiungiProposta($userToken, $appelloId, $preferenza, $dataProposta = null, $dataOrale = null) {




    if (!checkStateProposta()) {
        ErrorHandler::badRequest ("Non e' piu' possibili modificare le proposte");
        return;

    }

    if (!isValidId($appelloId)) {
        ErrorHandler::badRequest("L'Id appello è malformato");
        return;
    }

    if (!checkAppelloId($appelloId)) {
        ErrorHandler::badRequest("L'Id dell'appello è inesistente");
        return;
    }
    
    if ($dataOrale === null && $dataProposta === null ) {
        ErrorHandler::badRequest("Bisogna specificare almeno una data");
        return;
    }

    if (!isValidPreferenza($preferenza)) {
        ErrorHandler::badRequest("La preferenza deve essere un valore tra 1 e 5 ");
        return;

    }

    if ($dataProposta!== null && !isValidDateTime($dataProposta)) {
        ErrorHandler::badRequest("Le date non sono in formato valido");
        return; 
       }

    if ($dataOrale !== null &&  !isValidDateTime($dataOrale)) {
        ErrorHandler::badRequest();
        return; 
    }


    
    $sessione = getSessioneFromAppello($appelloId);
    if (!$sessione) {
        //ErrorHandler::badRequest("Errore nel recupero sessione");
        return;
    }
    $dataInizio = $sessione->getInizio();
    $dataFine = $sessione ->getFine();
    $appello = getTipoFromAppello($appelloId);
    $tipoAppello = $appello->getTipo();


    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        if ($dataOrale === null && $dataProposta !== null) {

            //TIPO APPELLO SCRITTO 

        $checkQuery = 
        "SELECT 1
        FROM Professori_Appelli
        JOIN Appelli
        ON Professori_Appelli.Appello = Appelli.Id
        WHERE Professori_Appelli.Professore = :userToken
        AND Professori_Appelli.Appello = :Appello
        AND Appelli.Stato = 'Temporaneo'
        AND Appelli.Tipo = 'Scritto'
        AND Appelli.AnnoAcc = :annoAcc; ";
        $stmt = $connection->prepare($checkQuery);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindParam(':Appello', $appelloId, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

        $stmt->execute();

        // Se il professore è associato all'appello, facciamo l'inserimento
        if ($stmt->rowCount() > 0) {
            $insertQuery = "INSERT INTO Proposte (DataProposta, Appello, Preferenza, Professore) 
                            VALUES (:DataProposta, :AppelloId, :preferenza, :userToken)";
            $insertStmt = $connection->prepare($insertQuery);
            $insertStmt->bindParam(':DataProposta', $dataProposta, PDO::PARAM_STR);
            $insertStmt->bindParam(':AppelloId', $appelloId, PDO::PARAM_INT);
            $insertStmt->bindParam(':preferenza', $preferenza, PDO::PARAM_INT);
            $insertStmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);

            if (!checkRange2($dataProposta, null, $tipoAppello, $dataInizio, $dataFine)) {
            ErrorHandler::badRequest("La data e' fuori range della sessione");
            return;
             }

            if (checkDuplicateProposta($appelloId, $dataProposta)) {
                ErrorHandler::badRequest("Inserita per questo appello una data uguale");
                return;
            }

            $insertStmt->execute();

            http_response_code(200);
            return json_encode(["success" => true, "message" => "Proposta aggiunta con successo."]);
        } else {
            ErrorHandler::badRequest("La proposta si riferisce a un Appello che non soddisfa i requisiti o e' inesistente");
            return;
        }
    } elseif ($dataOrale !== null && $dataProposta === null) {

        // TIPO APPELLO ORALE

        $checkQuery = 
        "SELECT 1
        FROM Professori_Appelli
        JOIN Appelli
        ON Professori_Appelli.Appello = Appelli.Id
        WHERE Professori_Appelli.Professore = :userToken
        AND Professori_Appelli.Appello = :Appello
        AND Appelli.Stato = 'Temporaneo'
        AND Appelli.Tipo = 'Orale'
        AND Appelli.AnnoAcc = :annoAcc ";
        $stmt = $connection->prepare($checkQuery);
        $stmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
        $stmt->bindParam(':Appello', $appelloId, PDO::PARAM_INT);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

        $stmt->execute();

        // Se il professore è associato all'appello, facciamo l'inserimento
        if ($stmt->rowCount() > 0) {
            $insertQuery = "INSERT INTO Proposte (Appello, Professore, DataOrale, Preferenza) 
                            VALUES (:AppelloId, :userToken, :dataOrale, :preferenza)";
            $insertStmt = $connection->prepare($insertQuery);
            $insertStmt->bindParam(':dataOrale', $dataOrale, PDO::PARAM_STR);
            $insertStmt->bindParam(':AppelloId', $appelloId, PDO::PARAM_INT);
            $insertStmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
            $insertStmt->bindParam(':preferenza', $preferenza, PDO::PARAM_INT);


            if (!checkRange2(null, $dataOrale, $tipoAppello, $dataInizio, $dataFine)) {
            ErrorHandler::badRequest("La data e' fuori range della sessione");
            return;
             }

                if (checkDuplicateProposta($appelloId, $dataOrale)) {
                ErrorHandler::badRequest("Inserita per questo appello una data uguale");
                return;
            }


            $insertStmt->execute();

            http_response_code(200);
            return json_encode(["success" => true, "message" => "Proposta aggiunta con successo."]);
        } else {
            ErrorHandler::badRequest("La proposta si riferisce a un Appello che non soddisfa i requisiti o e' inesistente");
            return;
        }

    } elseif ($dataProposta !== null && $dataOrale !== null) {

        // TIPO APPELLO SCRITTO + ORALE

        $checkQuery = 
        "SELECT 1
        FROM Professori_Appelli
        JOIN Appelli
        ON Professori_Appelli.Appello = Appelli.Id
        WHERE Professori_Appelli.Professore = :userToken
        AND Professori_Appelli.Appello = :Appello
        AND Appelli.Stato = 'Temporaneo'
        AND Appelli.Tipo = 'Scritto + Orale'
        AND Appelli.AnnoAcc = :annoAcc ";
        $stmt = $connection->prepare($checkQuery);
        $stmt->bindParam(':userToken', $userToken);
        $stmt->bindParam(':Appello', $appelloId);
        $stmt->bindValue(':annoAcc', YEAR, PDO::PARAM_INT);

        $stmt->execute();

        // Se il professore è associato all'appello, facciamo l'inserimento
        if ($stmt->rowCount() > 0) {
            $insertQuery = "INSERT INTO Proposte (Appello, Professore, DataProposta, DataOrale, Preferenza) 
                            VALUES (:AppelloId, :userToken, :dataScritto, :dataOrale, :preferenza)";
            $insertStmt = $connection->prepare($insertQuery);
            $insertStmt->bindParam(':AppelloId', $appelloId, PDO::PARAM_INT);
            $insertStmt->bindParam(':dataScritto', $dataProposta,PDO::PARAM_STR);
            $insertStmt->bindParam(':dataOrale', $dataOrale, PDO::PARAM_STR);
            $insertStmt->bindParam(':userToken', $userToken, PDO::PARAM_INT);
            $insertStmt->bindParam(':preferenza', $preferenza, PDO::PARAM_INT);

            if (!checkRange2($dataProposta, $dataOrale, $tipoAppello, $dataInizio, $dataFine)) {
            ErrorHandler::badRequest("La data e' fuori range della sessione");
            return;
             }


            if (checkDuplicateProposta($appelloId, $dataProposta)) {
                ErrorHandler::badRequest("Inserita per questo appello una data uguale");
                return;
            }



            $insertStmt->execute();

            http_response_code(200);
            return json_encode(["success" => true, "message" => "Proposta aggiunta con successo."]);
        } else {
            ErrorHandler::badRequest("La proposta si riferisce a un Appello che non soddisfa i requisiti o e' inesistente");
            return;
        }

     } else {
        ErrorHandler::internalServerError();
        return;

    } 
    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);
    }
    
}
    

    
?>