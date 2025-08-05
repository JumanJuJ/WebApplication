<?php

require_once __DIR__ . '/Database/DbConnection.php';
require_once __DIR__ . '/Classi/Aula.php';
require_once __DIR__ . '/Classi/ErrorHandler.php';
require_once __DIR__ . '/Classi/Sessione.php';
require_once __DIR__ . '/InputValidation.php';
function getAulaModificata($plesso, $lettera, $test = null) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $findAule = 
    " SELECT Aule.Id, Aule.Plesso, Aule.Lettera, Aule.Stato
      FROM Aule
      WHERE Aule.Plesso = :plesso 
      AND Aule.Lettera = :lettera 
      AND Aule.Stato = 'Libera'
    ";


    $findAuleStmt = $connection->prepare($findAule);
    $findAuleStmt->bindParam(':plesso', $plesso, PDO::PARAM_STR);
    $findAuleStmt->bindParam(':lettera', $lettera, PDO::PARAM_STR);

    $findAuleStmt->execute();

    $aula = $findAuleStmt->fetch(PDO::FETCH_ASSOC);

    if ($test && !$aula) {
        ErrorHandler::notFound("Aula non trovata o occupata");
        return;

    }
    elseif (!$aula ) {
        ErrorHandler::notFound("Aula non trovata o occupata");
        exit;
        
    } else {

    return ["success" => true, "aula" => $aula];
    }


}


function getCorsoCalendario($id) {
  $db = DbConnection::getInstance();
  $connection = $db->getNewConnection();

  $query = "
      SELECT Corsi.Id
      FROM Corsi
      JOIN Calendario
      On Calendario.Corso = Corsi.Id
      WHERE Calendario.Id = :id  ";

  $stmt = $connection->prepare($query);
  $stmt->bindParam(':id', $id, PDO::PARAM_INT);

  $stmt->execute();

  $calendario = $stmt->fetch(PDO::FETCH_ASSOC);
  if (!$calendario) {
      ErrorHandler::notFound("Calendario non trovato o non confermato");
      return;
  } else {

  return [
      "success" => true,
      "corso" => $calendario['Id']
  ];
}
}


function getDateSessioni($id) {
    $db = DbConnection::getInstance();
    $connection = $db->getNewConnection();

    $query = "
        SELECT Sessioni.Id, Sessioni.Inizio, Sessioni.Fine, Sessioni.Stato
        FROM Sessioni
        JOIN Appelli
        ON Appelli.Sessione = Sessioni.Id
        WHERE Appelli.Id = :id
    ";

    $stmt = $connection->prepare($query);
    $stmt->bindParam(':id', $id, PDO::PARAM_INT);
    $stmt->execute();

    $row = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($row) {
        $sessione = new Sessione($row['Id'], $row['Inizio'], $row['Fine'], $row['Stato']);

        http_response_code(200);
        return [
            "success" => true,
            "sessione" => [
                "id" => $sessione->getId(),
                "inizio" => $sessione->getInizio(),
                "fine" => $sessione->getFine(),
                "stato" => $sessione->getStato()
            ]
        ];
    } else {
        ErrorHandler::badRequest("Sessione non trovata");
        return;
    }
}



?>