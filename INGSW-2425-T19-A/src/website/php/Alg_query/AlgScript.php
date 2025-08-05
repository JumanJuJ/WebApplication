<?php
require_once  __DIR__ . '/../CreateCalendario.php';
include ('GetInsegnamentiAnno.php');
include ('GetAppelliAnno.php');
include ('GetAule.php');
include ('GetProposteNoToken.php');
require_once __DIR__ .'/../Classi/Sessione.php';
require_once __DIR__ .'/../Classi/Proposta.php';
require_once __DIR__ .'/../Classi/ErrorHandler.php';
require_once __DIR__ .'/../InputValidation.php';



function AlgScript($corso, $annoAcc) {

    $corsoId = $corso->getId();
    $corsoDurata = $corso->getDurata();
    $storeArray = [];
    $arrAppelliUnit = [];

    if (isset($_SESSION["user_id"])) {
        $userToken = $_SESSION["user_id"];
    } else {
        ErrorHandler::forbidden("Utente non autenticato");
        return;
    }

    if (!$corso instanceof Corso) {
        ErrorHandler::badRequest("Il corso passato non è corretto");
        return;
    }

    if (!isCurrentYear($annoAcc)) {
        ErrorHandler::badRequest("Anno non corretto");
        return;
    }

    if (!verifyIdentity($userToken, $corsoId)) {
        ErrorHandler::forbidden("Permessi richiesti non presenti");
        return;
    }


        for ($j = 1; $j <= 4; $j++) {
            try {
                $storeArray = []; 
        
                for ($i = 1; $i <= $corsoDurata; $i++) {

                    $duplicates = new SplQueue();

                    
                    // Recupero insegnamenti dell'anno
                    $insegnamentiAnno = getInsegnamentiAnno($i, $corsoId, $annoAcc);
                    $insegnamentiAnnoId = array_map(fn($insegnamento) => $insegnamento->getId(), $insegnamentiAnno);
        
                    // Recupero appelli
                    $appelliAnno = [];
                    foreach ($insegnamentiAnnoId as $insegnamentoId) {
                        $appelliAnno = array_merge($appelliAnno, getAppelliAnno($insegnamentoId, $annoAcc));
                    }
                    $appelliAnnoId = array_map(fn($appello) => $appello->getId(), $appelliAnno);
        
                    // Recupero proposte
                    $proposteAnno = [];
                    foreach ($appelliAnnoId as $appelloId) {
                        $proposteAnno = array_merge($proposteAnno, getProposteNoToken($appelloId) ?? []);
                    }

                 // verifichiamo che ci siano almeno due proposte per appello 

                 try {
                 foreach ($appelliAnno as $appello) {
                    $appelloId = $appello->getId();
                
                    $propostePerAppello = array_filter($proposteAnno, function($proposta) use ($appelloId) {
                        return $proposta->getAppelloId() === $appelloId;
                    });
                
                    if (count($propostePerAppello) < 2) {
                        http_response_code(400);
                        throw new Exception("Appello $appelloId ha meno di 2 proposte.");
                    }
                        
                  }

                } catch (Exception $e) {
                    echo json_encode([
                        "success" => false,
                        "error" => [
                            "code" => 400,
                            "message" => $e->getMessage()
                        ]
                    ]);
                    break 2;
                   // exit;

                  }
                
    
                    $result = (schedulingAlg($appelliAnno, $proposteAnno, $corsoId, $i, $j, $duplicates));
                    if (!$result["success"]) {
                        if ($j == 4) {
                            throw new Exception();
                        }
                        continue 2;

                    }

                    $arrAppelliUnit = $result["arrAppelli"];
                    $storeArray[$i - 1] = $arrAppelliUnit;
                }
        
                // Se è andato tutto bene nel try, costruiamo il calendario
                $arrAppelliMerge = array_merge(...$storeArray);
        
                buildCalendario($arrAppelliMerge, $corsoId, $annoAcc);
                $duplicates = $result ["arrDuplicates"];
        
            } catch (Exception $e) {
                echo "Errore nel ciclo j=$j: " . $e->getMessage() . "\n";
                continue;
            }
        }
    }

        
?>
