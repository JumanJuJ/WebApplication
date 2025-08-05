<?php

require_once __DIR__ . "/Database/DbConnection.php";
require_once __DIR__ . "/Classi/Calendario.php";
require_once __DIR__ . "/Classi/Corso.php";
require_once __DIR__ . "/Classi/Appelli.php";
require_once __DIR__ . "/Classi/Aula.php";
require_once __DIR__ .'/Classi/ErrorHandler.php';
require_once __DIR__ . '/InputValidation.php';
require_once __DIR__ .'/../configs/Year_Config.php';
require_once __DIR__ . "/Classi/Sessione.php";



function getModificaAula($connection, $plesso, $lettera) {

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
    if (!$aula) {
        ErrorHandler::notFound("Aula non trovata o occupata");
        exit;
    }

    return ["success" => true, "aula" => $aula];


}

function updateRoutine($arrAppelli, $connection) {
    try {

        foreach ($arrAppelli as $appello) {
            $stato = 'Definitivo';

            $sqlUpdateApp = 
                " UPDATE Appelli
                SET  
                    DataEsame = :dataEsame, 
                    DataOrale = :dataOrale, 
                    Aula = :aula, 
                    Stato = :stato
                WHERE Appelli.Id = :id
                ";



            $id = $appello ['id'];
            $dataEsame = $appello ['dataScritto'] ?? null;
            $dataOrale = $appello ['dataOrale'] ?? null;

            $aulaJson = json_encode($appello['aula']);


            $stmtUpdateApp = $connection->prepare($sqlUpdateApp);
            $stmtUpdateApp->bindParam(':id', $id, PDO::PARAM_INT);

            $stmtUpdateApp->bindParam(':dataEsame', $dataEsame, PDO::PARAM_STR);
            $stmtUpdateApp->bindParam(':dataOrale', $dataOrale, PDO::PARAM_STR);
            $stmtUpdateApp->bindParam(':aula', $aulaJson, PDO::PARAM_STR);
            $stmtUpdateApp->bindParam(':stato', $stato, PDO::PARAM_STR);




            $stmtUpdateApp->execute();
        }
        return (["success" => true, "message" => "Inserimento effettuato correttamente" ]);


    } catch (Exception $e) {
        echo json_encode(["message" => "Update Error", "error" => $e->getMessage()]);
        http_response_code(500);
        return;
    }
}


function modificaCalendario($userToken, $dataTest = null) {  //dataTest è solo ai fini del testing
    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        // PARTE 1: Recupero il corso del professore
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
            ErrorHandler::forbidden("Non hai i permessi richiesti");
            return;
        }

        // PARTE 2: Ottenere i dati
        if ($dataTest !== null ) { // per testing
            $inputData = $dataTest;
        } else {



        if ($_SERVER['CONTENT_TYPE'] !== 'application/json') {
            ErrorHandler::badRequest("Il contenuto deve essere in formato JSON.");
            return;
        }
    

        $inputData = json_decode(file_get_contents("php://input"), true);
    }


        
        $calendarioArray = $inputData['calendario'] ?? [];


        if (empty($calendarioArray)) {
            ErrorHandler::notFound("E' necessario inserire almeno una modifica per il calendario");
            return;

        }
            

            $id = $calendarioArray['Id'];
            $stato = $calendarioArray['Stato'];
            $corso = $calendarioArray['Corso'];
            $anno = $calendarioArray['Anno'];
            $arrAppelliNew = [];
            $arrAppelliNew = $calendarioArray['arrAppelli'];

            $arrAppelliNewRaw = $calendarioArray['arrAppelli'];
            $arrAppelliNew = is_array($arrAppelliNewRaw) && count($arrAppelliNewRaw) === 1 && is_array($arrAppelliNewRaw[0])
            ? $arrAppelliNewRaw[0]
            : $arrAppelliNewRaw;


            
            $calendarioNew = new Calendario($id, $stato, $corso, $anno, $arrAppelliNew);

            $calendarioId = $calendarioNew->getId();

            foreach($arrAppelliNew as $appello) {
                $aula = new Aula (
                    $appello ['aula'] ['id'],
                    $appello ['aula'] ['plesso'],
                    $appello ['aula'] ['lettera'],
                    $appello ['aula']['stato']
                );

            $arrAppelliNewObj[] = new Appelli(
                $appello['id'], 
                $appello['insegnamento'], 
                $appello['nomeInsegnamento'], 
                $appello['tipo'], 
                $appello['sessione'],
                $appello ['stato'],
                $appello ['dataScritto'] ?? null,
                $appello ['dataOrale'] ?? null, 
                $aula
               );
            }
        

        
        

        // PARTE 3: CHECK CORRETTEZZA
        $sqlGet = "
            SELECT Calendario.Id, Calendario.arrAppelli, Calendario.Corso, Calendario.Anno, Calendario.Stato
            FROM Calendario
            WHERE Calendario.Id = :id
            AND Calendario.Stato = 'NonConfermato'
        ";


        $stmtGet = $connection->prepare($sqlGet);
        $stmtGet->bindParam(':id', $calendarioId, PDO::PARAM_INT);
        $stmtGet->execute();

           $row = $stmtGet->fetch(PDO::FETCH_ASSOC);
            $arrAppelliOld = json_decode($row['arrAppelli'], true);
            $calendarioOld = new Calendario (
                $row['Id'],
                $row['Stato'],
                $row['Corso'],
                $row['Anno'],
                $arrAppelliOld
            );

                   
           $arrAppelliOldObj = []; 
           
           
           foreach ($arrAppelliOld as $appello) {

            $aula = new Aula (
                $appello ['aula'] ['id'],
                $appello ['aula'] ['plesso'],
                $appello ['aula'] ['lettera'],
                $appello ['aula'] ['stato']
            );
               $arrAppelliOldObj[] = new Appelli(
                $appello['id'], 
                $appello['insegnamento'], 
                $appello['nomeInsegnamento'], 
                $appello['tipo'], 
                $appello['sessione'],
                $appello ['stato'],
                $appello ['dataScritto'] ?? null,
                $appello ['dataOrale'] ?? null, 
                $aula
               );
           }
           

           $mapAppelliOld = [];
           foreach ($arrAppelliOldObj as $appOld) {
               $mapAppelliOld[$appOld->getId()] = $appOld;
           }
           
           // Controllo che il calendario sia lo stesso (immutabile tranne date/aula)
           if ($calendarioOld->getCorso() !== $calendarioNew->getCorso() || 
               $calendarioOld->getAnno() !== $calendarioNew->getAnno() || 
               $calendarioOld->getId() !== $calendarioNew->getId() ||
               $calendarioOld->getStato() !== $calendarioNew->getStato()) {
                http_response_code(400);
                throw new Exception("Cambiati parametri immutabili del calendario");
               //ErrorHandler::badRequest("Cambiati parametri immutabili del calendario");
           }

           
           // Ciclo su tutti i nuovi appelli
           foreach ($arrAppelliNewObj as $key => $appelloNew) {
               $id = $appelloNew->getId();
           
               // Appello non esiste nel vecchio calendario
               if (!isset($mapAppelliOld[$id])) {
                   ErrorHandler::badRequest("Appello con ID $id non trovato nel calendario originale");
                   return;
               }
           
               $appelloOld = $mapAppelliOld[$id];
           
               // Controllo i campi immutabili
               if (
                   $appelloOld->getId() !== $appelloNew->getId() ||
                   $appelloOld->getInsegnamento() !== $appelloNew->getInsegnamento() ||
                   $appelloOld->getTipo() !== $appelloNew->getTipo() ||
                   $appelloOld->getSessione() !== $appelloNew->getSessione() ||
                   $appelloOld->getStato() !== $appelloNew->getStato() ||
                   $appelloOld->getInsegnamentoNome() !== $appelloNew->getInsegnamentoNome()
               ) {
                    //http_response_code(400);
                   ErrorHandler::badRequest("Cambiati parametri immutabili dell'appello con ID $id");
                   return;
               }
           
               // Dati relativi al tipo di appello
               $dataScritto = $appelloNew->getDataScritto();
               $dataOrale = $appelloNew->getDataOrale();
               $sessione = getSessioneFromAppello($id);
               $tipoAppello = getTipoFromAppello($id)->getTipo();
               $dataInizio = $sessione->getInizio();
               $dataFine = $sessione->getFine();
           
               // Validazioni in base al tipo
               switch ($appelloNew->getTipo()) {
                   case 'Scritto':
                       if ($dataScritto === null || $dataOrale !== null) {
                           ErrorHandler::badRequest("Appello 'Scritto' con ID $id deve avere solo la data scritta");
                           return;
                       }
                       if (!isValidDateTime($dataScritto) || 
                           !($appelloNew->getAula() instanceof Aula) ||
                           !checkRange3($dataScritto, $dataInizio, $dataFine)) {
                           ErrorHandler::badRequest("Data scritta o aula non valide per appello ID $id");
                           return;
                       }
                       break;
           
                   case 'Orale':
                       if ($dataScritto !== null || $dataOrale === null) {
                           ErrorHandler::badRequest("Appello 'Orale' con ID $id deve avere solo la data orale");
                           return;
                       }
                       if (!isValidDateTime($dataOrale) || 
                           !($appelloNew->getAula() instanceof Aula) ||
                           !checkRange3($dataOrale, $dataInizio, $dataFine)) {
                           ErrorHandler::badRequest("Data orale o aula non valide per appello ID $id");
                           return;
                       }
                       break;
           
                   case 'Scritto + Orale':
                       if ($dataScritto === null || $dataOrale === null) {
                           ErrorHandler::badRequest("Appello 'Scritto + Orale' con ID $id deve avere entrambe le date");
                           return;
                       }
                       if (!isValidDateTime($dataScritto) || 
                           !isValidDateTime($dataOrale) || 
                           !($appelloNew->getAula() instanceof Aula) ||
                           !checkRange3($dataScritto,   $dataInizio, $dataFine) || !checkRange3($dataOrale,$dataInizio,$dataFine)) {
                           ErrorHandler::badRequest("Date o aula non valide per appello ID $id");
                           return;
                       }
                       break;
           
                   default:
                       ErrorHandler::badRequest("Tipo appello non riconosciuto per ID $id");
                       return;
               }

               //controllo regola date stesso anno
               $arrDateAnno = [];

               foreach ($arrAppelliNewObj as $appelloN) {
                   if ($appelloN->getTipo() == 'Scritto' || $appelloN->getTipo() == 'Scritto + Orale') {
                       $data = $appelloN->getDataScritto();
                   } else {
                       $data = $appelloN->getDataOrale();
                   }
                        
                   $insegnamento = $appelloN->getInsegnamento();
                   $anno = getAnnoInsegnamento($insegnamento);

               
                    $arrDateAnno[] = [
                       "data" => $data,
                       "anno" => $anno  
                   ];
                }
               
               
            for ($i = 0; $i < count($arrDateAnno); $i++) {
                for ($j = $i + 1; $j < count($arrDateAnno); $j++) {

                    $data1 = date("Y-m-d", strtotime($arrDateAnno[$i]["data"]));
                    $data2 = date("Y-m-d", strtotime($arrDateAnno[$j]["data"]));

                    if (
                        $data1 === $data2 &&
                        $arrDateAnno[$i]["anno"] === $arrDateAnno[$j]["anno"]
                    ) {
                        ErrorHandler::badRequest(
                            "Date modificate errate, non si possono mettere più appelli di insegnamenti dello stesso anno del corso nello stesso giorno"
                        );
                        return;
                    }
                }
            }


           
               // Controllo aula
               $aulaOld = $appelloOld->getAula();
               $aulaNew = $appelloNew->getAula();
           
               if (
                   $aulaNew->getId() !== $aulaOld->getId() ||
                   $aulaNew->getStato() !== $aulaOld->getStato()
               ) {
                   ErrorHandler::badRequest("Modifica non ammessa su ID/Stato aula (immutabili) per appello ID $id");
                   return;
               }
           
               // Se plesso o lettera cambiano, aggiorno l'aula
               if (
                   $aulaNew->getPlesso() !== $aulaOld->getPlesso() ||
                   $aulaNew->getLettera() !== $aulaOld->getLettera()
               ) {
                   $plesso = $aulaNew->getPlesso();
                   $lettera = $aulaNew->getLettera();
           
                   $result = getModificaAula($connection, $plesso, $lettera);
                   if ($result["success"]) {
                       $aulaData = $result["aula"];
                       $aulaObj = new Aula($aulaData["Id"], $aulaData["Plesso"], $aulaData["Lettera"], $aulaData["Stato"]);
                       $arrAppelliNewObj[$key]->setAula($aulaObj);
                   } else {
                       ErrorHandler::badRequest("Impossibile trovare aula con Plesso $plesso e Lettera $lettera");
                       return;
                   }
               }
           
           }

           

            //PARTE 4: INSERIMENTO EFFETTIVO NEL DB

            $arrAppelliNew = array_map(fn($a) => $a->toArray(), $arrAppelliNewObj);
            $arrAppelliNewJson = json_encode($arrAppelliNew);


            $sqlUpdateCal =  "UPDATE Calendario 
                           SET arrAppelli = :arrAppelliNew
                           WHERE Calendario.Id = :id
                           AND Calendario.Stato = 'NonConfermato'
                          ";

            $stmtInsertCal = $connection->prepare($sqlUpdateCal);
            $stmtInsertCal->bindParam(':id', $calendarioId, PDO::PARAM_INT);
            $stmtInsertCal->bindParam(':arrAppelliNew', $arrAppelliNewJson, PDO::PARAM_STR);

            $stmtInsertCal->execute();



   //         }
            
                http_response_code(200);

                if ($dataTest) {
                    return ["success" => true, "message" => "Operazione di modifica eseguita correttamente"];
                }
                echo json_encode (["success" => true, "message" => "Operazione di modifica eseguita correttamente"]);

    } catch (Exception $e) { 
        http_response_code(400);
        echo json_encode(["message" => "Bad Request", "error" => $e->getMessage()]);
    }
}
        
    
    


?>
