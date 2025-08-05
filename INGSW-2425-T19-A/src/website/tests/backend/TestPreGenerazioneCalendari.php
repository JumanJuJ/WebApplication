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
require_once __DIR__ . '/../../php/HelpingFunctions.php';
require_once __DIR__ . '/TestQuery.php';


///variabili di testing
$counterSuccess = 0;
$counterFail = 0;

///////////////////////////////////////////////////////////////
/// TEST Login.php 

function testLogin($username, $password) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST Login.php con userToken = $username e con password = $password ===\n";

    $response = login($username, $password);
    if ($response === null) {
        echo "❌ Nessuna risorsa trovata\n";
        $counterFail ++;
        return;

    }
    $responseDecoded = json_decode($response, true);

    if (isset($responseDecoded["success"]) && $responseDecoded["success"] === true) {
        echo " ✅ Login effetuato con successo\n";
        $counterSuccess ++;
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;
    }

    echo "\n";
}

///////////////////////////////////////////////////////////////
/// TEST WhoAmI.php con getIdentità

function testWhoAmIIdentity($userToken) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST WhoAmI.php getIdentity con userToken = $userToken ===\n";

    $response = getIdentità($userToken);
    if ($response === null) {
        echo "❌ Nessuna risorsa trovata\n";
        return;

    }
    $responseDecoded = json_decode($response, true);

    if (isset($responseDecoded["success"]) && $responseDecoded["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, identità trovata:\n";
            echo "- {$responseDecoded['nome']}: {$responseDecoded['cognome']}\n";
            
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;
    }

    echo "\n";
}

////////////////////////////////////////////////////////////////////





////////////////////////////////////////////////////////////////
/// TEST 1: GETINSEGNAMENTI

function testGetInsegnamenti($userToken) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getInsegnamenti.php con userToken = $userToken ===\n";

    $response = getInsegnamenti($userToken);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, insegnamenti trovati:\n";
        foreach ($response["insegnamenti"] as $ins) {
            echo "- {$ins['id']}: {$ins['nome']}\n";
        }
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
}

//////////////////////////////////////////////////////////////////////




///////////////////////////////////////////////////////////////////////
/// TEST 2: GETCORSI

function testGetCorsi($userToken) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getCorsi.php con userToken = $userToken ===\n";

    $response = getCorsi($userToken);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, corsi trovati:\n";
        foreach ($response["corso"] as $corso) {
            echo "- {$corso['id']}: {$corso['nome']} {$corso['durata']} {$corso['arr_Insegnamenti']}\n";
        }
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
}

////////////////////////////////////////////////////////////////////////




////////////////////////////////////////////////////////////////////////
/// TEST 3: GETSESSIONI

function testGetSessioni($userToken) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getSessioni.php con userToken = $userToken ===\n";

    $response = getSessioni($userToken);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo " ✅ Successo, sessioni trovate:\n";
        foreach ($response["sessione"] as $sessione) {
            echo "- {$sessione['id']}: {$sessione['inizio']} {$sessione['fine']} {$sessione['stato']}\n";
        }
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

//////////////////////////////////////////////////////////////////////////



/////////////////////////////////////////////////////////////////////////
/// TEST 4: GETPROPOSTE

function testGetProposte($userToken, $appelloId) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getProposte.php con userToken = $userToken e con appelloId = $appelloId ===\n";

    $response = getProposte($userToken, $appelloId);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, proposte trovate:\n";
        foreach ($response["proposta"] as $proposta) {
            echo "- {$proposta['id']}: {$proposta['AppelloId']} {$proposta['dataScritto']} {$proposta['dataOrale']}\n";
        }
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

/////////////////////////////////////////////////////////////////////////////////////////////////////




//////////////////////////////////////////////////////////////////////////////////////////////////////////
/// TEST 6:

function testAggiungiProposte($userToken, $appelloId, $preferenza, $dataProposta = null, $dataOrale = null) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST aggiungiProposte.php con userToken = $userToken e con appelloId = $appelloId, con dataScritto = $dataProposta e dataOrale = $dataOrale ===\n";

    $response = aggiungiProposta($userToken, $appelloId, $preferenza,$dataProposta, $dataOrale);
    if ($response === null) {
        echo "❌ Nessuna risorsa trovata";
        return;

    }
    $decodedResponse =  json_decode($response, true);


    if (isset($decodedResponse["success"]) && $decodedResponse["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, proposta aggiunta:\n";

    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}


//////////////////////////////////////////////////////////////////////////////////////////////////////





////////////////////////////////////////////////////////////////////////////////////////////////////////
//TEST: RimuoviProposta
function testRimuoviProposte($userToken, $propostaId, $test) {
    global $counterSuccess;
    global $counterFail;

    echo "=== TEST RimuoviProposte.php con userToken = $userToken e con proposta = $propostaId ===\n";

    $result = rimuoviProposta($userToken, $propostaId, $test);

    if (isset($result["success"]) && $result["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, proposta rimossa:\n";

    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

/////////////////////////////////////////////////////////////////////////////////////////////////////


/////////////////////////////////////////////////////////////////////////
/// TEST 4: GETPROPOSTE

function testGetAppelli($userToken, $insegnamento = null, $corso = null, $sessione = null) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getAppelli.php con userToken = $userToken e con insegnamento = $insegnamento, con corso = $corso e con sessione = $sessione ===\n";

    $response = getAppelli($userToken, $insegnamento, $corso, $sessione);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, appelli trovati:\n";
        foreach ($response["appelli"] as $appello) {
            echo "- {$appello['id']}: {$appello['insegnamento']} {$appello['nomeInsegnamento']} {$appello['dataScritto']}
            - {$appello['dataOrale']}: {$appello['aula']} {$appello['tipo']} {$appello['sessione']} {$appello['stato']}\n";
        }
    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

/////////////////////////////////////////////////////////////////////////////////////////////////////


///////////////////////////////////////////////////////////////////////////////////////////////////////
/// TEST HELPINGFUNCTION


function testGetAulaModificata($plesso, $lettera, $test) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getAulaModificata.php con plesso = $plesso e con lettera = $lettera ===\n";

    $response = getAulaModificata($plesso, $lettera, $test);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, aula trovata:\n";
        $aula = $response["aula"];
        echo "- Id: {$aula['Id']}, Plesso: {$aula['Plesso']}, Lettera: {$aula['Lettera']}, Stato: {$aula['Stato']}\n";

        

    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}


function testGetCorsoCalendario($id) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getCorsoCalendario.php con id = $id ===\n";

    $response = getCorsoCalendario($id);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, calendario trovato:\n";
        echo "- Id = {$response["corso"]}\n";

        

    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

function testGetDateSessioni($id) {
    global $counterSuccess;
    global $counterFail;
    echo "=== TEST getDateSessioni.php con id = $id ===\n";

    $response = getDateSessioni($id);

    if (isset($response["success"]) && $response["success"] === true) {
        $counterSuccess ++;
        echo "✅ Successo, sessione dell'appello trovato:\n";
        $sessione = $response["sessione"];
        echo "- Id: {$sessione['id']}, Inizio: {$sessione['inizio']}, Fine: {$sessione['fine']}, Stato: {$sessione['stato']}\n";

        

    } else {
        echo "❌ Errore: richiesta non soddisfatta";
        $counterFail ++;

    }

    echo "\n";
    
}

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////






?>