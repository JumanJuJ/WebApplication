<?php
ob_start();
set_time_limit(0);  // Nessun limite di tempo
ini_set('memory_limit', '900M'); 



            function contains(SplQueue $dateUsateQueue, $dataScritto) {


                $dataScritto = new DateTime($dataScritto);

                foreach ($dateUsateQueue as $data) {
                    $dataCorrente = new DateTime($data);
            
                    if ($dataScritto->format('Y-m-d') === $dataCorrente->format('Y-m-d')) {
                        echo "✅ Match sulla data: " . $dataCorrente->format('Y-m-d') . "\n";
                        return true;
                    }
                }
            
                return false;
            }
    
    


function checkDuplicate($proposta1, $tipoAppello, SplQueue $dateUsateQueue) {

    
$data = ($tipoAppello === 'Scritto' || $tipoAppello === 'Scritto + Orale') ? 
        $proposta1->getDate() : 
        $proposta1->getDataOrale();


if (contains($dateUsateQueue, $data)) {
    return false; // Data già usata
}


$dateUsateQueue->enqueue($data);
return true;
}


// Funzione di ordinamento: meno proposte -> priorità più alta
function cmp($a, $b) {
    return count($a["proposte"]) - count($b["proposte"]);
}

// Troviamo l'aula con il minor numero di proposte
function getMin(&$auleArr, &$failCounter) {
    uasort($auleArr, 'cmp'); // Ordina in base al numero di proposte
    $trueArray = array_values($auleArr);

    if ($failCounter >= count($trueArray)) {
        $failCounter = 0;
    }

    return $trueArray[$failCounter]["aula"];
}

// verifichiamo, la distanza tra esami di uno stesso giorno deve essere almeno di più di 4 ore altrimenti si passa alla prossima aula
function differenzaOreMinima(DateTime $data1, DateTime $data2, int $oreMinime = 4): bool {
    $diff = $data1->diff($data2);
    $oreDifferenza = ($diff->days * 24) + $diff->h;
    return $oreDifferenza >= $oreMinime;
}



    function schedulingAule(SplQueue $auleDisponibili, $proposta1, $tipoAppello, $failCounter = 0) {
        static $auleArr = [];

        // Se la coda è vuota, cerchiamo l'aula con il minor carico

        if ($auleDisponibili->isEmpty()) {
            $aulaMin = getMin($auleArr, $failCounter);


            if (!isset($auleArr[$aulaMin->getId()])) {
                return null;
                
            }

            $proposteMinArr = $auleArr[$aulaMin->getId()]["proposte"];
            foreach ($proposteMinArr as $proposta) {
                $dataScritto = $proposta1->getDate();
                $dataOrale =  $proposta1->getDataOrale();

                if (($tipoAppello === 'Scritto' || $tipoAppello === 'Scritto + Orale') &&
                    ($proposta->getDate() !== null && !differenzaOreMinima(new DateTime($proposta->getDate()), new DateTime($dataScritto)))) {
                    return schedulingAule($auleDisponibili, $proposta1, $tipoAppello, ++$failCounter);
                }
                if ($tipoAppello === 'Orale' &&
                    ($proposta->getDataOrale() !== null && !differenzaOreMinima(new DateTime($proposta->getDataOrale()), new DateTime ($dataOrale)))) {
                    return schedulingAule($auleDisponibili, $proposta1, $tipoAppello, ++$failCounter);
                    }
            }

            $auleArr[$aulaMin->getId()]["proposte"][] = $proposta1;
            return $aulaMin;
        }

        // Se ci sono aule disponibili, assegniamo la prossima
        $aula = $auleDisponibili->dequeue();
        if (!isset($auleArr[$aula->getId()])) {
            $auleArr[$aula->getId()] = 
            ["aula" => $aula,
            "proposte" => []];
        }
        $auleArr[$aula->getId()]["proposte"][] = $proposta1;
        
        return $aula;
    }



    function confermaAppello($appello1, $dataScritto, $aula, $dataOrale) {
        $tipo = $appello1->getTipo();
        $appello1->setStato('Definitivo');
        


        if ($tipo === 'Scritto') {
            $appelloConfermato = new Appelli(
                $appello1->getId(),
                $appello1->getInsegnamento(),
                $appello1->getInsegnamentoNome(),
                $appello1->getTipo(),
                $appello1->getSessione(),
                $appello1->getStato(),
                $dataScritto, // Tipo 0: scritto
                null,
                $aula
            );
        } elseif ($tipo === 'Orale') {
            $appelloConfermato = new Appelli(
                $appello1->getId(),
                $appello1->getInsegnamento(),
                $appello1->getInsegnamentoNome(),
                $appello1->getTipo(),
                $appello1->getSessione(),
                $appello1->getStato(),
                null, // Tipo 1: orale
                $dataOrale,
                $aula

            );
        } elseif ($tipo === 'Scritto + Orale') {
            $appelloConfermato = new Appelli(
                $appello1->getId(),
                $appello1->getInsegnamento(),
                $appello1->getInsegnamentoNome(),
                $appello1->getTipo(),
                $appello1->getSessione(),
                $appello1->getStato(),
                $dataScritto, // Tipo 2: scritto+orale
                $dataOrale,
                $aula

            );

        }

    return $appelloConfermato;


}


function deleteDates(array &$propostePerSessione, $proposta) {
    foreach ($propostePerSessione as $key => $propostaSes) {
        if ($propostaSes->getAppelloId() === $proposta->getAppelloId()) {

            unset($propostePerSessione[$key]); 

        }
    }
    $propostePerSessione = array_values($propostePerSessione);
}

function checkId (array $appelliPerSessione, $proposta) {

    foreach ($appelliPerSessione as $appello) {
        if ($appello->getId() === $proposta->getAppelloId())
        return true;
    }

    return false;

}

function startPointGen ($genPoint, $sessione) {
    if ($genPoint === 1) { // caso 1: Lo starting point e l'inizio della sessione 
        $dataInizio = $sessione->getInizio();
        $dataIdeale = strtotime($dataInizio);

        return $dataIdeale;  

    } elseif ($genPoint === 2) { //caso 2: Lo starting point è la data finale della sessione 
        $dataFine = $sessione->getFine();
        $dataIdeale = strtotime($dataFine);

        return $dataIdeale;

    } elseif ($genPoint === 3) { //caso 3: Lo starting point è all'inizio della sessione
        $dataFine = $sessione->getFine();
        $dataIdeale = strtotime($dataFine);

        return $dataIdeale;

    } elseif ($genPoint === 4) { //caso 4: Lo starting point è all'inizio della sessione
        $dataInizio = $sessione->getInizio();
        $dataIdeale = strtotime($dataInizio);
        
        return $dataIdeale;

    }

}

function evaluetePreferenza ($preferenza, $coeff) {
 
    $points = 0;
    switch ($preferenza) {
        case 1: 
            $points = 0 * $coeff;
            break;
        case 2:
            $points = 2 * $coeff;
            break;
        case 3:
            $points = 4 * $coeff;
            break;
        case 4:
            $points = 6 * $coeff;
            break;
        case 5:
            $points = 8 * $coeff;
            break;
        default:
        throw new Exception ("Valore non valido");

    }

    return $points;
}

function evaluateDistance($distance, $durataSessione) {
    if ($distance <= 1) {
        return 10;
    }

    // SESSIONE LUNGA (>31 giorni)
    if ($durataSessione > 31) {
            if ($distance == 2) return 9;
            if ($distance == 4) return 6.5;
            if ($distance == 5) return 5;
            if ($distance == 6) return 3;
            if ($distance == 7) return 1;


        // Penalità crescente per distanze > 7
        if ($distance > 7) {
            $penalita = $distance - 7;
            $punteggio = 1 - $penalita;
            return round($punteggio, 2); 
        }
    }

    // SESSIONE BREVE (<=31 giorni)
    elseif ($durataSessione <= 31 && $durataSessione >= 15) {
        if ($distance == 2) return 6;
        if ($distance == 3) return 5;
        if ($distance == 4) return 3;
        if ($distance == 5) return 1;

        if ($distance > 5) {
            $punteggio = 1 - ($distance - 5);
            return round($punteggio, 2); 
        }
    } elseif ($durataSessione < 15 && $durataSessione > 0) {
            if ($distance == 2) return 4;
            if ($distance == 3) return 2;

    
            if ($distance >= 4) {
                $punteggio = 1 - ($distance - 5);
                return round($punteggio, 2); 
            }
    } else {
        ErrorHandler::internalServerError();
        return;
    }

    return 0;
}


function rating($propostePerSessione, $dataIdeale, $durataSessione, $coeff) {
    $maxPoints = PHP_INT_MIN;



    foreach($propostePerSessione as $proposta) {
        $points = 0;
        $preferenza = $proposta->getPreferenza();
        $points += evaluetePreferenza($preferenza, $coeff);
        if($proposta->getDate() !== null) {
            $date = $proposta->getDate();
            $distance = round(abs((strtotime($date) - ($dataIdeale)) / (60 * 60 * 24))); // distanza in giorni
 
            $points += evaluateDistance($distance, $durataSessione);
        } else {
            $dataOrale = $proposta->getDataOrale();
            $distance = round(abs((strtotime($dataOrale) - ($dataIdeale)) / (60 * 60 * 24))); // distanza in giorni 
            $points += evaluateDistance($distance, $durataSessione);
        }

        if ($points > $maxPoints) {
            $propostaMax = $proposta;
            $maxPoints = $points;
        }


    }

    return $propostaMax;
}

function findNext($data, $intervallo, $genPoint) {

    switch ($genPoint) {
        case 1:
            $dataIdeale = strtotime($data) + ($intervallo * 24 * 60 * 60);
            break;
        case 2:
            $dataIdeale = strtotime($data) - ($intervallo * 24 * 60 * 60);
            break;

        case 3:
            $dataIdeale = strtotime($data) - ($intervallo * 24 * 60 * 60);
            break;

        case 4:
            $dataIdeale = strtotime($data) + ($intervallo * 24 * 60 * 60);
            break;
        default:
        ErrorHandler::internalServerError("Errore nel calcolo dataIdeale");
        return;
     
    }
    return $dataIdeale;

}


function getCoeff ($genPoint) {
    switch ($genPoint) {
        case 1:
            $coeff = 1;
            break;
        case 2:
            $coeff = 1;
            break;

        case 3:
            $coeff = 0.5;
            break;

        case 4:
            $coeff = 1.5;
            break;
        default:
        ErrorHandler::internalServerError("Errore nel calcolo dataIdeale");
        return;
     
    }

    return $coeff;


}


function schedulingAlg(array $appelli, array $proposte, $corso, $anno, $genPoint, SplQueue $duplicates) {



    // Recupero le sessioni per il corso specifico
    $sessioniCorso = getSessioniAnno($corso, $anno);
    $arrAppelli = [];
    static $dateUsateQueue = new SplQueue();
    $dateUsateQueue = $duplicates;
    


    // Otteniamo gli appelli per ciascuna sessione
    foreach ($sessioniCorso as $sessione) {

        $appelliPerSessione = array_filter($appelli, function($appello) use ($sessione) {
            return $appello->getSessione() === $sessione->getId();
        });



        $propostePerSessione = array_filter($proposte, function($proposta) use ($appelliPerSessione) {
            foreach ($appelliPerSessione as $appello) {
                if ($proposta->getAppelloId() === $appello->getId()) {
                    return true;
                }
            }
            return false;
        });

        
        // Recupero aule disponibili
        $auleDisponibili = new SplQueue();
        $aule = getAule($corso, $anno, $sessione->getId());
        foreach ($aule as $aula) {
            $auleDisponibili->enqueue($aula);
            }



        // Contiamo quanti appelli ci sono per questa sessione
        $numeroAppelliSessione = count($appelliPerSessione);
        $dataInizio = $sessione->getInizio(); // ex. "2025-01-07"
        $dataFine = $sessione->getFine();
            
        $durataSessione = ((strtotime($dataFine) - strtotime($dataInizio)) / (60 * 60 * 24)); // Durata in giorni
        $intervallo = floor($durataSessione / ($numeroAppelliSessione + 1)); // Intervallo tra gli appelli
            
        // Impostiamo la data di inizio per la distribuzione
        // -> la dataIdeale iniziale è quella di inizio Sessione  
        //$dataIdeale = strtotime($dataInizio); //ex. int(1736208000)

        $dataIdeale = startPointGen($genPoint, $sessione);
        $coeff = getCoeff($genPoint);





        

        $counter = 0;
        while (!empty($appelliPerSessione)) {
            $counter ++;

            
            
            $proposta1 = rating($propostePerSessione, $dataIdeale, $durataSessione, $coeff);
            if (!$proposta1) { 
                break;
            }
                
        
            $appello1Id = $proposta1->getAppelloId();
        
            $appello1 = null;
            foreach ($appelliPerSessione as $appello) {
                if ($appello->getId() === $appello1Id) {
                    $appello1 = $appello;
                    $tipoAppello = $appello1->getTipo();
                    break;
                }
            }
        
            if (!$appello1) {
                throw new Exception("Errore: l'appello non esiste.");
            }
        
        
            //if (checkRange($proposta1, $tipoAppello, $dataInizio, $dataFine)) {
                if (checkDuplicate($proposta1, $tipoAppello, $dateUsateQueue)) {

                    $aula = SchedulingAule($auleDisponibili, $proposta1, $tipoAppello, 0);

                    
                    
                    if ($tipoAppello === 'Scritto') {
                        $dataScritto = $proposta1->getDate();
                        $arrAppelli[] = confermaAppello($appello1, $dataScritto, $aula, null);
                        //$dataIdeale = strtotime($dataScritto) + ($intervallo * 24 * 60 * 60);
                        $dataIdeale = findNext($dataScritto, $intervallo, $genPoint);

                    } elseif ($tipoAppello === 'Orale') {
                        $dataOrale = $proposta1->getDataOrale();
                        $arrAppelli[] = confermaAppello($appello1, null, $aula, $dataOrale);
                        //$dataIdeale = strtotime($dataOrale) + ($intervallo * 24 * 60 * 60);
                        $dataIdeale = findNext($dataOrale, $intervallo, $genPoint);
                    } elseif ($tipoAppello === 'Scritto + Orale') {
                        $dataScritto = $proposta1->getDate();
                        $dataOrale = $proposta1->getDataOrale();
                        $arrAppelli[] = confermaAppello($appello1, $dataScritto, $aula, $dataOrale);
                        //$dataIdeale = strtotime($dataScritto) + ($intervallo * 24 * 60 * 60);
                        $dataIdeale = findNext($dataScritto, $intervallo, $genPoint);

                    

                    }

                    
                    // elimino le proposte con appello uguale alla proposta già trovata 
                    foreach($propostePerSessione as $key => $proposta) {
                        if ($proposta->getAppelloId() === $appello1Id) {
                             unset($propostePerSessione[$key]);
                             break;
                      }
  
                      }
                      
                      
        
                    //elimino l'appello dall'array una volta trovato
                    foreach ($appelliPerSessione as $key => $appello) {
                        if ($appello1Id === $appello->getId()) {
                            unset($appelliPerSessione[$key]);
                            break; 
                        }
                    }


        
                    //elimino la proposta utilizzata dall'array 
                    deleteDates($propostePerSessione, $proposta1);
                } else {
                    deleteDates($propostePerSessione, $proposta1);

                    $flag = false;
                    foreach($propostePerSessione as $proposta) {
                        if ($proposta->getAppelloId() === $appello1->getId()) {
                            $flag = true;
                            break;

                        }

                    }

                    if (!$flag) {
                        ErrorHandler::badRequest("Non e' stato possibile generare il calendario");
                        return ["success" => false, "arrAppelli" => null];
                    }

                   global $exitFlag;
                   $exitFlag = false;
                     worstCaseFix($propostePerSessione, $appelliPerSessione, $proposta1, $appello1, $anno, $exitFlag); 
                     if ($exitFlag == true) {
                     return ["success" => false, "arrAppelli" => null];
                     }
                }
            {

            }
            if (empty($appelliPerSessione)) {
                break;
            }

        }
        
    }

    http_response_code(200);
    return [
        "success" => true,
        "arrAppelli" => $arrAppelli,
        "arrDuplicates" => $dateUsateQueue

    ];
}

function worstCaseFix(&$propostePerSessione, &$appelliPerSessione, $proposta1, $appello1, $anno, &$exitFlag) {
     static $localProposteOUT = []; 
     global $exitFlag;


    $appello1Id = $appello1->getId();
    $counter = 0;

    // Contiamo il numero di proposte per l'appello specificato
    foreach ($propostePerSessione as $proposta) {
        if ($proposta->getAppelloId() === $appello1Id) {
            $counter++;
        }
    }



    if (!isset($localProposteOUT[$appello1Id])) {
        $localProposteOUT[$appello1Id] = [];
    }



    $localProposteOUT[$appello1Id][] = $proposta1;
 

    // Se tutte le proposte di un appello sono state usate, rimuoviamo l'appello
    if ($counter > 0 && count($localProposteOUT[$appello1Id]) >= $counter) {
        $appelliPerSessione = array_values(array_filter($appelliPerSessione, function ($appello) use ($appello1Id) {
            return $appello->getId() !== $appello1Id;
        }));

        // Rimuoviamo anche tutte le proposte associate all'appello
        $propostePerSessione = array_values(array_filter($propostePerSessione, function($proposta) use ($appello1Id) {
            return $proposta->getAppelloId() !== $appello1Id;
        }));
        $propId = $proposta1->getId();



        unset($localProposteOUT[$appello1Id]);
        $exitFlag = true;
        http_response_code(400); 
        echo json_encode([
            "success" => false,
            "message" => "Non è stato possibile generare il calendario $anno: vincoli non rispettati",
        ]);
        return;
        
    
    }


    return; 
}






    function buildCalendario (array $arrAppelli, $corso, $anno){
        // creiamo il calendario 
        try {
            $db = DbConnection::getInstance();
            $connection = $db->getNewConnection();
            $stato = 'NonConfermato';

            $sql = " INSERT INTO Calendario (arrAppelli, Anno, Corso, Stato)
                     VALUES (:arrAppelli, :anno, :corso, :stato)";

            $stmt = $connection->prepare($sql);
            $json_appelli = json_encode($arrAppelli);
            $stmt->bindParam(':arrAppelli', $json_appelli);
            $stmt->bindParam(':anno', $anno);
            $stmt->bindParam(':corso', $corso);
            $stmt->bindParam(':stato', $stato);

            $stmt->execute();

            $calendarioId = $connection->lastInsertId();

            $sql = "SELECT * FROM Calendario WHERE Id = :id";
            $stmt = $connection->prepare($sql);
            $stmt->bindParam(':id', $calendarioId);
            $stmt->execute();

            // Creiamo e restituiamo un oggetto Calendario
            if ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
                return new Calendario($row['Id'], $row['Stato'], $row['Corso'], $row['Anno'], $row['arrAppelli']);
            }


        } catch (Exception $e) {
                http_response_code(500);
                return ["message" => "Internal Server Error"];

        }
}



?>