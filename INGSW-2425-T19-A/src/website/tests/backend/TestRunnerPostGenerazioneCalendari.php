<?php
require_once __DIR__ . '/TestRunnerPreGenerazioneCalendari.php';
require_once __DIR__ . '/TestPreGenerazioneCalendari.php';

ini_set('memory_limit', '512M'); 

echo "\n////////////////// INIZIO TEST POST GENERAZIONE //////////////////\n";


////////////////////////////////////////////////////////////////////////////////////////////
$counterSuccess = 0;
$counterFail   = 0;
//$successPost = 9;
//$failPost = 33;
$counterAll = 42;

login("mario.rossi@docenti.unipr.it", "Mariorossi1$");
$userToken2 = $_SESSION["user_id"];

echo("\nINZIO TEST GetProposteCalendario.php \n\n");

echo "\nCaso funzionante, creo le 4 proposte\n";
testGetProposteCalendario($userToken2, $annoAcc, false); //caso funzionante creo le proposte

//echo "\nCaso funzionante, stampo le proposte già esistenti\n";
//testGetProposteCalendario($userToken2, $annoAcc); //caso funzionete stampo le proposte

echo "\nCaso errato anno non corrente\n";
testGetProposteCalendario($userToken2, 2027, false); //caso anno non corrente

echo "\nCaso errato permessi insufficienti\n";
testGetProposteCalendario(3, 2025, false); //caso permessi insufficienti

echo "\nCaso errato anno null\n";
testGetProposteCalendario($userToken2, null, false); //caso anno malformato

echo "\nCaso errato anno malformato\n";
testGetProposteCalendario($userToken2, 'hello', false); //caso anno malformato

echo("FINE TEST GetProposteCalendario.php\n\n");

////////////////////////////////////////////////////////////////////////////////////////////////
echo "\nCaso errato Aggiungo proposta dopo la getProposteCalendario\n";
testAggiungiProposte(2, 250, $preferenza, $dataProposta);

echo "\nCaso errato Rimuovo proposta dopo getProposteCalendario\n";
testRimuoviProposte(2, 3887,  $test = true);
////////////////////////////////////////////////////////////////////////////////////////////////

    $originalNonJson = getLastCalendario();
    $originalData = ["calendario" => $originalNonJson];

    login("mario.rossi@docenti.unipr.it", "Mariorossi1$");
    $userToken = $_SESSION["user_id"];

    $data = $originalData;

    $lettera = 'D';
    $data["calendario"]["arrAppelli"][0]["aula"][1]["plesso"]["lettera"] = $lettera;
    $data["calendario"]["arrAppelli"][0]["aula"][1]["dataScritto"] = "2026-02-09 10:00:00";
    echo "\nCaso funzionante, cambio aula e data\n"; //caso funzionante cambio aule e data
    testModificaCalendario($userToken, $data);

$lettera = 'D';
$data["calendario"]["arrAppelli"][0]["aula"][1]["plesso"]["lettera"] = $lettera;
$data["calendario"]["arrAppelli"][0]["aula"][1]["dataScritto"] = "2026-02-09 10:00:00";
echo "\nCaso errato permessi insufficienti\n"; //caso permessi insufficienti
testModificaCalendario(3, $data);


$data = $originalData;
$data["calendario"]["Stato"] = 'hello';
$data["calendario"]["Anno"] = 2023;
echo "\nCaso errato, cambio parametri inviolabili del calendario\n"; // cambio parametri inviolabili del calendario
testModificaCalendario($userToken, $data);

$data = $originalData;
$data["calendario"]["arrAppelli"][0]["Id"] = 310;
$data["calendario"]["arrAppelli"][0]["Stato"] = 'Temporaneo';
$data["calendario"]["arrAppelli"][0]["Sessione"] = 301;
$data["calendario"]["arrAppelli"][0]["Insegnamento"] = 555;
$data["calendario"]["arrAppelli"][0]["nomeInsegnamento"] = 'Algebra';
$data["calendario"]["Anno"] = 2023;
echo "\nCaso errato, cambio parametri inviolabili degli appelli\n"; // caso cambio parametri inviolabili degli appelli 
testModificaCalendario($userToken, $data);

$data = $originalData;
$data["calendario"]["arrAppelli"][0]["dataScritto"] = "2026-12-09 10:00:00";
echo "\nCaso errato, inserisco data fuori sessione\n"; // data fuori sessione
testModificaCalendario($userToken, $data);

$data = $originalData;
$data["calendario"]["arrAppelli"][0]["dataScritto"] = "2026-06-09 10:00:00";
echo "\nCaso errato, inserisco data già occupata da un appello dello stesso anno\n"; // data occupata
testModificaCalendario($userToken, $data);

$data = $originalData;
$data["calendario"]["arrAppelli"][0]["dataScritto"] = null;
echo "\nCaso errato, cancello data appello\n"; //cancello data appello 
testModificaCalendario($userToken, $data);

/*
$data = $originalData;
$data["calendario"]["arrAppelli"][0]["plesso"]["lettera"] = 'Z';
echo "\nCaso errato, aula inesistente\n"; // aula inesistente 
testModificaCalendario($userToken, $data);
*/

$data = $originalData;
$data["calendario"]["arrAppelli"][0]["dataScritto"] = "hello";
echo "\nCaso errato, dati malformati\n"; //dati malformati
testModificaCalendario($userToken, $data);

$data = $originalData;
echo "\nResetto il calendario allo stato originale\n"; // reset
testModificaCalendario($userToken, $data);

echo("FINE TEST \n\n");

///////////////////////////////////////////////////////////////////////////////////////////////////
$calendarioId = $originalData["calendario"]["Id"];
///////////////////////////////////////////////////////////////////////////////////////////////////

echo "\nCaso funzionante\n"; //caso funzionante
testConfermaCalendario(2, $calendarioId);

echo "\nMancanza di permessi\n"; // mancanza di permessi
testConfermaCalendario(3, $calendarioId);

echo "\nID malformato\n"; //id malformato
testConfermaCalendario(2, 'hello');

echo "\nCaso null\n"; // caso null
testConfermaCalendario(2, null);

echo "\nCaso calendario già confermato\n"; //caso calendario già confermato 
testConfermaCalendario(2, $calendarioId);

echo "Anno non corrente\n"; // caso anno
testConfermaCalendario(2, 903);

echo("FINE TEST \n\n");

///////////////////////////////////////////////////////////////////////////////////////////////////
echo "\nCaso funzionante\n";
testGetCalendariConfermati(2, $annoAcc, 101);

echo "\nCaso funzionante\n";
testGetCalendariConfermati(2, 2027, 101);

echo "\nCaso dati null\n";
testGetCalendariConfermati(2, null, null);

echo "\nCaso calendario non confermato\n";
testGetCalendariConfermati(2, 2027, 101);

echo "\nCaso dati malformati\n";
testGetCalendariConfermati(2, 2026.7, 'hello');


echo("FINE TEST \n\n");

/////////////////////////////////////////////////////////////////////////////////////////////
echo "\nMostro gli appelli dopo conferma calendario\n";
testGetAppelli(2, 1);

echo "\nChiamo getProposteCalendario se esiste già un calendario confermato\n";
testGetProposteCalendario($userToken2, $annoAcc, false);

echo "\nCaso errato: Aggiungo proposte a un appello già definitivo\n";
testAggiungiProposte(2, 250, $preferenza, $dataProposta);

echo "\nCaso errato: Rimuovo proposte a un appello già definitivo\n";
testRimuoviProposte(2, 3887,  $test = true);

////////////////////////////////////////////////////////////////////////////////////////////////

echo "\nCaso funzionante\n";
testGetAppelliAnno(2, $annoAcc);


echo "\nCaso malformato\n";
testGetAppelliAnno(2, 'hello');

echo "Caso null\n";
testGetAppelliAnno(null, $annoAcc);

echo "Caso anno non corrente\n";
testGetAppelliAnno(2, 2023);

echo("FINE TEST \n\n");

///////////////////////////////////////////////////////////////////////////////////////////////////////

echo "Caso valido\n";
testGetAule(101, 2, sessione: 301);

echo "Caso malformato\n";
testGetAule('hello', 2.25, sessione: 'hello');

echo "Caso null\n";
testGetAule(null, null, null);

echo("FINE TEST \n\n");

///////////////////////////////////////////////////////////////////////////////////////////////////////
echo "Caso funzionante\n";
testGetInsegnamentiAnno(1, 101, $annoAcc);

echo "Caso malformato\n";
testGetInsegnamentiAnno(1.1, 'hello', 'hello');

echo "Caso null\n";
testGetInsegnamentiAnno(null, null, null);

echo "Caso anno passato\n";
testGetInsegnamentiAnno(1, 101, 2023);

echo("FINE TEST \n\n");

///////////////////////////////////////////////////////////////////////////////////////////////////////

// CLEAR DATI DEI TEST NEL DATABASE

//clearCalendarioConfermato($calendarioId);
clearCalendariProposte($annoAcc);
resetAppelli($annoAcc);

//////////////////////////////////////////////////////////////////////////////////////////////////////////
// TEST comportamento di AlgScript e CreateCalendario

$appelloId = 264;

echo "Caso con meno di due proposte per un appello\n";
insertAppello(200,4, 'Archietettura degli Elaboratori', null, null, null, 'Orale', 300, 'Temporaneo');
testGetProposteCalendario(2, $annoAcc, false);

deleteAppello(200);
echo"\n RESET COMPLETATO \n";

echo "Caso irrisolvibile: calendario non generabile per conflitto date dello stesso anno \n";
//setWorstCase($worstDate1, $annoAcc, 300);
testGetProposteCalendario(2,$annoAcc, $test = true);


randomReset();
echo("Reset delle proposte");


///////////////////////////////////////////////////////////////////////////////////////////////////////
$counterSuccTot = $counterSuccess + $counterFail;
echo "Totale successi: $counterSuccTot/$counterAll\n";
//echo "Totale fallimenti: $counterFail/$failPost  \n";
$counterSuccTot = $counterSuccess + $counterFail;
if ($counterSuccTot == $counterAll) {
    echo("\n I test sono stati eseguiti correttamente ✅ \n");
} else {
    echo("\n I test non sono stati eseguiti correttamente ❌ \n");

}

echo "\n////////////////// FINE TEST POST GENERAZIONE //////////////////\n";

?>
