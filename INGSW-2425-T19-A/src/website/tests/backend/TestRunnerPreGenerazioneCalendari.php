<?php
require_once __DIR__ . '/TestPreGenerazioneCalendari.php';
//////////////
//VARIABILI DA UTILIZZARE
$annoAcc = 2025;
$worstDate1 = '2026-01-09 10:00:00';
$counterSuccess = 0;
$counterFail = 0;
//$successPre = 21;
//$failPre = 26;
$counterAll = 47;

/////////////
echo "\n////////////////// INIZIO TEST PRE GENERAZIONE //////////////////\n";


///////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST Login.php \n");

echo("\nLogin caso funzionante\n");
testLogin("mario.rossi@docenti.unipr.it", "Mariorossi1$"); // caso funzionante

echo("\nLogin con username errato\n");
testLogin("maria.rossi@docenti.unipr.it", "Mariarossi1$"); // caso username password inesistenti

echo("\nLogin con password errata\n");
testLogin("a@test", "groot"); // caso username password non rispettano le regole del login

echo("\nLogin con dati malformati\n");
testLogin(123445, 45.5); // caso dati malformati


echo("\nFINE TEST Login.php \n");
echo("\n");
///////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST WhoAmIIdentity.php \n");


echo("\nCaso funzionante\n");
testWhoAmIIdentity(2); // caso funzionante

echo("\nCaso null\n");
testWhoAmIIdentity(null); // caso null

echo("\nCaso malformato\n");
testWhoAmIIdentity('hello'); // caso malformato

echo("\nFINE TEST WhoAmIdentity.php \n");
echo("\n");

/////////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST GetInsegnamenti.php \n");


echo("\nCaso funzionante\n");
testGetInsegnamenti(2); // caso funzionante

echo("\nCaso null \n");
testGetInsegnamenti(null); // caso null

echo("\ncaso malformato\n");
testGetInsegnamenti('hello'); // caso malformato

echo("\nFINE TEST getInsegnamenti.php\n");
echo("\n");
///////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST GetCorsi.php \n");

echo("\nCaso funzionante\n");
testGetCorsi(2); // caso funzionante

echo("\nPermessi non sufficienti\n");
testGetCorsi(3); // problema di permessi, lo userToken non ha i permessi 

echo("\ncaso corso insesistente\n");
testGetCorsi(null); // caso null

echo("\nCaso corso malformato\n");
testGetCorsi('hello'); // caso malformato

echo("\nFINE TEST GetCorsi.php\n");
echo("\n");
////////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST GetSessioni.php \n");


echo("\nCaso funzionante\n");
testGetSessioni(2); // caso funzionante

echo("\nCaso sessione inesistente\n");
testGetSessioni(null); // caso null

echo("\nCaso sessione malformato\n");
testGetSessioni('hello'); // caso malformato

echo("\nFINE TEST \n");
echo("\n");
////////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST GetProposte.php \n");


echo("\nCaso funzionante\n");
testGetProposte(2, 250); // caso funzionante

echo("\nProposta associata a un altro professore\n");
testGetProposte(2, 298); // caso id esistente ma non associato a questo professore

echo("\nCaso proposta inesistente\n");
testGetProposte(2, null); // caso appelloId non esistente

echo("\nCaso dati malformati\n");
testGetProposte(24.5, 'hello'); // caso dati malformati



echo("\nFINE TEST GetProposte.php\n");
echo("\n");

/////////////////////////////////////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST AggiungiProposte.php \n");


$dataProposta = "2026-08-02 10:00:00";
$dataOrale3 = "2026-07-02 10:00:00";
$dataOrale2 = "2026-09-21 11:00:00";
$dataOrale1 = "2026-02-11 10:00:00";
$preferenza = 3;

// Inserimenti per testing
insertAppello(249, 1, 'Algoritmi', $dataProposta, null, null, 'Scritto', 301, 'Definitivo');
insertAppello(248, 1, 'Algoritmi', null, null, null, 'Scritto', 301, 'Temporaneo');
insertAppello(247, 1, 'Algoritmi', null, null, null, 'Orale', 301, 'Temporaneo');
insertAppello(246, 1, 'Algoritmi', null, null, null, 'Scritto + Orale', 301, 'Temporaneo');

insertJoin(2,249);
insertJoin(2,248);
insertJoin(2,247);
insertJoin(2,246);

// TEST CASE 1
echo("\nCaso funzionante scritto\n");
testAggiungiProposte(2, 248, $preferenza, $dataProposta);

echo("\nCaso funzionante orale\n");
testAggiungiProposte(2, 247, $preferenza, null, $dataOrale3);

echo("\nCaso funzionante scritto + orale\n");
testAggiungiProposte(2, 246, $preferenza, $dataProposta, $dataOrale3);

echo("\nCaso id malformato\n");
testAggiungiProposte(2, 'hello', $preferenza, $dataProposta);

echo("\nCaso aggiungo proposta per appello di altro professore\n");
testAggiungiProposte(2, 267, $preferenza, $dataProposta);

echo("\nCaso aggiungo stessa data per l'appello\n");
testAggiungiProposte(2, 248, $preferenza, $dataProposta);

echo("\nControlliamo aggiunta proposta dell'appello 248\n");
testGetProposte(2, 248);

echo("\nControlliamo aggiunta proposta dell'appello 247\n");
testGetProposte(2, 247);

echo("\nControlliamo aggiunta proposta dell'appello 246\n");
testGetProposte(2, 246);

// TEST CASE 2
echo("\nCaso appello inesistente\n");
testAggiungiProposte(2, null, null, null);


echo("\nCaso appello confermato\n");
testAggiungiProposte(2, 249, $preferenza, $dataProposta);

echo("\nControlliamo proposta sbagliata\n");
testGetProposte(2, 292);

// TEST CASE 3
$dataPropostaOutRange = "2065-12-16 10:00:00";

echo("\nCaso data fuori range sessione\n");
testAggiungiProposte(2, 250, $preferenza, $dataPropostaOutRange);

echo("\nCaso data malformata\n");
testAggiungiProposte(2, 250, $preferenza, "10:00:00 2026-09-16");

echo("\nCaso data totalmente malformata\n");
testAggiungiProposte(2, 250, $preferenza, "163169");

echo("\nControlliamo aggiunta proposta errata\n");
testGetProposte(2, 250);

// TEST CASE 4
echo("\nCaso data non compatibile con tipo appello\n");
testAggiungiProposte(2, 250, $preferenza,null,$dataOrale2);

// Ripristino stato
deleteAppello(249);
deleteAppello(248);
deleteAppello(247);
deleteAppello(246);

deleteJoin(249);
deleteJoin(248);
deleteJoin(247);
deleteJoin(246);

echo("\nFINE TEST AggiungiProposte.php\n");
echo("\n");

/////////////////////////////////////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST RimuoviProposte.php \n");


// TEST CASE RIMOZIONE PROPOSTE
//setStato(263,'Temporaneo');
echo("\nCaso funzionante rimozione proposta\n");
testRimuoviProposte(2  , 3887, $test = true);

echo("\nCaso proposta inesistente\n");
testRimuoviProposte(2, null, $test = true);

echo("\nCaso elimino proposta di altro professore\n");
testRimuoviProposte(2, 444, $test = true);
//setStato(263,'Definit');


echo("\nFINE TEST RimuoviProposte.php\n");
echo("\n");

/////////////////////////////////////////////////////////////////////////////////////////////////////
echo("\nINZIO TEST GetAppelli.php \n");


// TEST GETAPPELLI

echo("\nCaso funzionante getAppelli con insegnamento\n");
testGetAppelli(2, 1);

echo("\nCaso insegnamento di un altro professore\n");
testGetAppelli(2, 6);

echo("\nCaso funzionante getAppelli (tutti insegnamenti)\n");
login("a@test", "groot");
$userToken = $_SESSION["user_id"];
testGetAppelli($userToken);

echo("\nCaso funzionante presidente richiede corso\n");
testGetAppelli(2, null, 101);

echo("\nCaso permessi mancanti\n");
testGetAppelli(3, null, 101);

echo("\nCaso corso associato non corretto\n");
testGetAppelli(2, null, 102);

echo("\nCaso funzionante appelli per sessione\n");
testGetAppelli(2, 1, null, 301);

echo("\nCaso dati null\n");
testGetAppelli(null, null, null, null);

//echo("\nCaso dati malformati\n");
//testGetAppelli(2.6, 'hello', null, 'hello');

echo("\nFINE TEST GetAppelli\n");
echo("\n");

///////////////////////////////////////////////////////////////////////////////////////////////////
//TEST  HELPINGFUNCTION.PHP

echo("\nINZIO TEST HelpingFunctions.php \n");


echo("\nCaso funzionante getAulaModificata\n");
testGetAulaModificata('Informatica', 'A', true);

echo("\nCaso malformato\n");
testGetAulaModificata('hello', 123, true);

echo("\nCaso null\n");
testGetAulaModificata(null, null, true);



echo("\nCaso funzionante getCorsoCalendario\n");
testGetCorsoCalendario(1272);

echo("\nCaso malformato\n");
testGetCorsoCalendario('hello');

echo("\nCaso null\n");
testGetCorsoCalendario(null);


echo("\nCaso funzionante getDateSessioni\n");
testGetDateSessioni(250);

echo("\nCaso malformato\n");
testGetDateSessioni('hello');

echo("\nCaso null\n");
testGetDateSessioni(null);


echo("\nFINE TEST HelpingFunctions.php\n");
echo("\n");

/////////////////////////////////////////////////////////////////////////////////////////////////////

// Riassunto finale
$counterSuccTot = $counterSuccess + $counterFail;
echo "Totale successi: $counterSuccTot/$counterAll\n";
//echo "Totale fallimenti: $counterFail/$failPost  \n";
$counterSuccTot = $counterSuccess + $counterFail;
if ($counterSuccTot == $counterAll) {
    echo("\n I test sono stati eseguiti correttamente ✅ \n");
} else {
    echo("\n I test non sono stati eseguiti correttamente ❌ \n");

}

/////////////////////////////////////////////////////////////////////////////////////////////////////

// Clear e reset finale
clearProposte(249);
clearProposte(248);
clearProposte(247);
clearProposte(246);

resetAppelli($annoAcc);
echo "\n////////////////// FINE TEST PRE GENERAZIONE //////////////////\n";


?>
