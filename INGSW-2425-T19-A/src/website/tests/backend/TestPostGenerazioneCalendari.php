<?php
require_once __DIR__ . '/TestPreGenerazioneCalendari.php';
/////////////////////////////////////////////////////////////////////////////////////////////
///TEST 6: getProposteCalendario

function testGetProposteCalendario($userToken, $anno, $test) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getProposteCalendario.php con userToken = $userToken, con anno = $anno ===\n";

    try {
    $response = getProposteCalendario($userToken, $anno, $test);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, calendari trovati:\n";
        foreach ($response["Calendari"] as $calendario) {
            echo "- {$calendario['id']}: {$calendario['arrAppelli']} {$calendario['corso']} {$calendario['anno']} {$calendario['stato']}\n";
        }
    } else {
        echo " ❌ Errore: richiesta non soddisfatta";
        $counterFail ++;
    }
}
catch (Exception $e) {
    echo "❌ Errore generazione calendario: " . $e->getMessage() . "\n";
    $counterFail++;
}

    echo "\n";
    
}


////////////////////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////////////////////////


// TEST: modificaCalendario
function testModificaCalendario($userToken, $data) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST modificaCalendario.php con userToken = $userToken ===\n";

    $response = modificaCalendario($userToken, $data);
    if ($response === null) {
        echo " ❌ Nessuna risorsa trovata o errore incontrato\n";
        echo("\n");
        $counterFail ++;
        return;

    }


    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, calendario modificato:\n";
    } else {
        echo " ❌ Errore: richiesta non soddisfatta\n";
        $counterFail ++;

    }

    echo("\n");
}

//////////////////////////////////////////////////////////////////////////////////////////////////
// TEST confermaCalendario
function testConfermaCalendario($userToken, $id, $test= true) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST confermaCalendario.php con userToken = $userToken, con calendario = $id ===\n";

    $response = confermaCalendario($userToken, $id, $test);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, calendario confermato:\n";

    } else {
        echo " ❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

///////////////////////////////////////////////////////////////////////////////////////////////////


/////////////////////////////////////////////////////////////////////////////////////////////////
/// TEST 5: GetCalendariConfermati
function testGetCalendariConfermati($userToken, $anno, $corso) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getCalendariConfermati.php con userToken = $userToken, con anno = $anno, con corsoId = $corso ===\n";

    $response = getCalendariConfermati($userToken, $anno, $corso);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, calendari trovati:\n";
        foreach ($response["Calendari"] as $calendario) {
            echo "- {$calendario['id']}: {$calendario['arrAppelli']} {$calendario['corso']} {$calendario['anno']} {$calendario['stato']}\n";
        }
    } else {
        echo " ❌Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

/////////////////////////////////////////////////////////////////////////////////////////////


/////////////////////////////////////////////////////////////////////////////////////////////////////////
// TEST getAppelliAnno
function testGetAppelliAnno($insegnamento, $annoAcc) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getAppelliAnno con insegnamento = $insegnamento e annoAcc = $annoAcc ===\n";

    $response = getAppelliAnno($insegnamento, $annoAcc);

    if ($response !== null) {
        $counterSuccess ++;
        echo " ✅ Successo, appelli dell'anno trovati:\n";
        foreach ($response as $appello) {
            echo "- ID: {$appello->getID()}, Insegnamento: {$appello->getInsegnamento()}, ";
            echo " InsegnamentoNome: {$appello->getInsegnamentoNome()}";
            echo " Tipo: {$appello->getTipo()}";
            echo " Sessione: {$appello->getSessione()}";
            echo " Stato: {$appello->getStato()}";
            echo " Aula: {$appello->getAula()}\n";


        }
    } else {
        echo " ❌ Errore: richiesta non soddisfatta o nessun appello trovato\n";
        $counterFail ++;

    }

    echo("\n");
}

///////////////////////////////////////////////////////////////////////////////////////////////////////


/////////////////////////////////////////////////////////////////////////////////////////////////////////
// TEST getAule
function testGetAule($corso, $anno, $sessione) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getAule.php con userToken =  ===\n";

    $response = getAule($corso, $anno, $sessione);

    if ($response !== null) {
        $counterSuccess ++;
        echo " ✅ Successo, aule dell'anno trovati:\n";
        foreach ($response as $aula) {
            echo "- ID: {$aula->getId()}, ";
            echo " Plesso: {$aula->getPlesso()}";
            echo " Lettera: {$aula->getLettera()}";
            echo " Stato: {$aula->getStato()}\n";


        }
    } else {
        echo " ❌ Errore: richiesta non soddisfatta o nessun aula trovata\n";
        $counterFail ++;

    }


    echo("\n");
}

///////////////////////////////////////////////////////////////////////////////////////////////////////



/////////////////////////////////////////////////////////////////////////////////////////////////////////
// TEST GetInsegnamentiAnno
function testGetInsegnamentiAnno($anno, $corso, $annoAcc) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getInsegnamentiAnno.php con userToken =  ===\n";

    $response = getInsegnamentiAnno($anno, $corso, $annoAcc);

    if ($response !== null) {
        $counterSuccess ++;
        echo " ✅ Successo, insegnamenti dell'anno trovati:\n";
        foreach ($response as $insegnamento) {
            echo "- ID: {$insegnamento->getId()}, ";
            echo " Nome: {$insegnamento->getNome()}";
            echo " Anno: {$insegnamento->getAnno()}\n";


        }
    } else {
        echo " ❌ Errore: richiesta non soddisfatta o nessun insegnamento trovato\n";
        $counterFail ++;

    }


    echo("\n");
}


///////////////////////////////////////////////////////////////////////////////////////////////////////



/////////////////////////////////////////////////////////////////////////////////////////////////////////
// TEST ProposteNoToken
function testGetProposteNoToken($appelloId) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getProposteNoToken.php con userToken =  ===\n";

    $response = getProposteNoToken($appelloId);

    if ($response !== null) {
        $counterSuccess ++;
        echo " ✅ Successo, proposte trovate:\n";
        foreach ($response as $proposta) {
            echo "- ID: {$proposta->getId()}, ";
            echo " Appello: {$proposta->getAppelloId()}";
            echo " Preferenza: {$proposta->getPreferenza()}";
            echo " DataScritto: {$proposta->getDate()}";
            echo " DataOrale: {$proposta->getDataOrale()}\n";



        }
    } else {
        echo " ❌ Errore: richiesta non soddisfatta o nessuna proposta trovata\n";
        $counterFail ++;

    }


    echo("\n");
}


///////////////////////////////////////////////////////////////////////////////////////////////////////



/////////////////////////////////////////////////////////////////////////////////////////////////////////
// TEST getSessioniAnno
function testGetSessioniAnno($corso, $anno) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getSessioniAnno.php con userToken =  ===\n";

    $response = getSessioniAnno($corso, $anno);

    if ($response !== null) {
        $counterSuccess ++;
        echo " ✅ Successo, sessioni dell'anno trovate:\n";
        foreach ($response as $sessione) {
            echo "- ID: {$sessione->getId()}, ";
            echo " Inizio: {$sessione->getInizio()}";
            echo " Fine: {$sessione->getFine()}";
            echo " Stato: {$sessione->getStato()}\n";



        }
    } else { 
        echo " ❌ Errore: richiesta non soddisfatta o nessuna sessione trovata\n";
        $counterFail ++;

    }


    echo("\n");
}


///////////////////////////////////////////////////////////////////////////////////////////////////////




?>