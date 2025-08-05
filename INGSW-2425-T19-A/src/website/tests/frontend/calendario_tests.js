/*
----------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
                                                Calendario.js
----------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
*/

import '../../assets/js/jQuery/jquery.js';
import { resetDOM } from './tests.js';
import { Calendario } from '../../assets/js/Classi/Calendario.js';
import { DIUtils } from '../../assets/js/DIUtils.js';

//Caso: il calendario riceve dati validi
//Aspettativa: il calendario viene costruito correttamente
test('Calendario costruito con dati validi', () => {
    const data = {
        id: 1,
        appelli: [{ nomeInsegnamento: 'Analisi Matematica', dataScritto: '2023-05-01' }],
        anno: 2023,
        mese: 5,
        isProposta: true
    };

    const calendario = new Calendario(data.id, data.appelli, data.anno, data.mese, data.isProposta);
    
    assert(calendario.id === 1, `ID atteso: 1, ID dell'istanza': ${calendario.id}`);
    assert(calendario.anno === 2023, `Anno atteso: 2023, Anno dell'istanza: ${calendario.anno}`);
    assert(calendario.mese === 5, `Mese atteso: 5, Mese dell'istanza: ${calendario.mese}`);
    assert(calendario.appelli.length === 1, `Dimensione array appelli attesa: 1, Dimensione array appelli dell'istanza: ${calendario.appelli.length}`);
    assert(calendario.isProposta === true, `Valore isProposta atteso: true, Valore isProposta dell'istanza: ${calendario.isProposta}`);
    assert(typeof calendario.insegnamenti === 'object', `Insegnamenti non inizializzato correttamente, ha tipo: ${typeof calendario.insegnamenti}`);
});

//Caso: il calendario riceve una lista appelli malformata (non in forma di json o json string)
//Aspettativa: viene sollevata un'eccezione
testMustFail('Calendario costruito con appelli malformati', () => {
    const data = {
        id: 1,
        appelli: '{ nomeInsegnamento: "Matematica", dataScritto: "2023-05-01" }', //Non scritto come array
        anno: 2023,
        mese: 1
    };
    
    const calendario = new Calendario(data.id, data.appelli, data.anno, data.mese);
});

//Caso: il calendario riceve un mese in un formato non intero
//Aspettativa: il calendario viene costruito con il mese di default (1 - Gennaio)
test('Calendario costruito con mese malformato', () => {
    const data = {
        id: 1,
        appelli: [],
        anno: 2023,
        mese: 'AAAAAAAAA'
    };
    
    const calendario = new Calendario(data.id, data.appelli, data.anno, data.mese);

    assert(calendario.mese === 1, `Errore nella selezione del mese di default (1) del calendario, mese: ${calendario.mese}`);
});

//Caso: il calendario riceve un anno in formato non intero
//Aspettativa: il calendario viene costruito con l'anno di default 1970
test('Calendario costruito con anno malformato', () => {
    const data = {
        id: 1,
        appelli: [],
        anno: "AAAAAAAAAA",
        mese: 6
    };
    
    const calendario = new Calendario(data.id, data.appelli, data.anno, data.mese);

    assert(calendario.anno === 1970, `Errore nella selezione dell'anno di default (1970) del calendario, annp: ${calendario.anno}`);
});

//Caso: nessun caso particolare
//Aspettativa: ogni insegnamento riceve un colore unico
test('Calendario.mappaInsegnamentiColori deve assegnare colori unici agli insegnamenti', () => {
    const appelli = [
        { nomeInsegnamento: 'Analisi Matematica', dataScritto: '2025-06-01' },
        { nomeInsegnamento: 'Fisica', dataScritto: '2025-06-02' },
        { nomeInsegnamento: 'Analisi Matematica', dataScritto: '2025-06-03' }
    ];

    const calendario = new Calendario(1, appelli, 2025, 5);
    const colori = calendario.insegnamenti;

    assert(colori['Analisi Matematica'], 'Analisi Matematica dovrebbe avere un colore');
    assert(colori['Fisica'], 'Fisica dovrebbe avere un colore');
    assert(Object.keys(colori).length === 2, `Devono esistere 2 colori, ce ne sono ${Object.keys(colori).length}`);
});

//Caso: nessun caso particolare
//Aspettativa: gli appelli vengono correttamente filtrati per mese
test('filtraAppelliPerMese funziona correttamente', () => {
    const appelli = [
        { nomeInsegnamento: 'Analisi Matematica', dataScritto: '2023-07-01' },
        { nomeInsegnamento: 'Fisica', dataScritto: '2023-06-01' },
        { nomeInsegnamento: 'Algoritmi e Strutture Dati', dataScritto: '2023-06-02' }
    ];

    const calendario = new Calendario(1, appelli, 2023, 6);
    const appelliFiltrati = calendario.filtraAppelliPerMese();

    assert(appelliFiltrati.length === 2, `Devono esserci 2 appelli per giugno, trovati: ${appelliFiltrati.length === 2}`);
    assert(appelliFiltrati.every(appello => new Date(appello.dataScritto).getMonth() === 5), 'Tutti gli appelli devono essere a giugno');
});

//Caso: Il calendario viene segnato come proposta o come calendario confermato
//Aspettativa: i pulsanti Modifica Calendario e Approva Calendario sono renderizzati solo se è una proposta
test('I pulsanti per la manipolazione del calendario sono renderizzati condizionalmente', () => {
    resetDOM();

    let container = $('#test_calendario');

    const proposta = new Calendario(1, [], 2023, 6, true);
    const non_proposta = new Calendario(1, [], 2023, 6, false);

    container.html(proposta.build());
    assert(
        $(`#modifica_proposta_calendario_1`).length === 1 && $(`#approva_proposta_calendario_1`).length === 1,
        `Pulsanti di manipolazione del calendario non trovati in una proposta`
    );

    container.html(non_proposta.build());
    assert(
        $(`#modifica_proposta_calendario_1`).length === 0 && $(`#approva_proposta_calendario_1`).length === 0,
        `Pulsanti di manipolazione del calendario trovati in una non-proposta`
    );
});

//Caso: nessun caso particolare
//Aspettativa: i pulsanti per navigare il calendario funzionano correttamente (mandano il mese avanti o indietro di 1 senza uscire dall'anno)
test('Calendario passa al mese successivo e precedente', () => {
    resetDOM();
    let container = $('#test_calendario');

    let calendario = new Calendario(1, [], 2025, 1, true);

    container.append(calendario.build());
    calendario.attachButtons();

    //Avanti di un mese
    calendario.refresh(true)
    assert(
        $(`#div_calendario_${calendario.id} h2`).text() === `Febbraio 2025`,
        `Il titolo del calendario dovrebbe essere 'Febbraio 2025' ma è: ${$(`#div_calendario_${calendario.id} h2`).text()}`
    );

    //Indietro di un mese
    calendario.refresh(false);
    assert(
        $(`#div_calendario_${calendario.id} h2`).text() === `Gennaio 2025`,
        `Il titolo del calendario dovrebbe essere 'Gennaio 2025' ma è: ${$(`#div_calendario_${calendario.id} h2`).text()}`
    );

    //Indietro oltre al limite consentito
    calendario.refresh(false);
    assert(
        $(`#div_calendario_${calendario.id} h2`).text() === `Gennaio 2025`,
        `Il titolo del calendario dovrebbe essere 'Gennaio 2025' ma è: ${$(`#div_calendario_${calendario.id} h2`).text()}`
    );

    //Avanti oltre al limite consentito
    resetDOM();
    calendario = new Calendario(1, [], 2025, 12, true);
    container = $('#test_calendario');
    container.append(calendario.build());
    calendario.attachButtons();

    calendario.refresh(true);
    assert(
        $(`#div_calendario_${calendario.id} h2`).text() === `Dicembre 2025`,
        `Il titolo del calendario dovrebbe essere 'Dicembre 2025' ma è: ${$(`#div_calendario_${calendario.id} h2`).text()}`
    );

});

//Caso: un appello viene approvato con successo
//Aspettativa: mostrato il corretto alert e refresh della pagina
test('Il calendario viene approvato con successo', async () => {
    
    let chiamate = 0;

    let oldFetch = window.fetch;
    window.fetch = async function (url) {
        assert(url === '/confermaCalendario?id=10', `URL chiamato non è corretto, atteso /confermaCalendario?id=10, trovato: ${url}`);
        return {
            ok: true
        };
    };

    let modifiedUtils = new DIUtils();
    /*modifiedUtils.alert = function(message) {
        assert(
            message === 'Calendario approvato con successo!',
            `Messaggio di alert atteso: 'Calendario approvato con successo!', trovato: ${message}`
        );
        ++chiamate;
        return;
    }*/
    modifiedUtils.reloadPage = function() {
        ++chiamate;
        return;
    }

    const calendario = new Calendario(10, [], 2025, 6, true, modifiedUtils);
    await calendario.approvaCalendario();

    window.fetch = oldFetch;

    //assert(chiamate === 2, `Attese 2 chiamate di funzione, chiamate: ${chiamate}`);
    assert(chiamate === 1, `Attesa 1 chiamate di funzione, chiamate: ${chiamate}`);
      
});

//Caso: un'approvazione di appello viene rifiutata o si verifica un'errore
//Aspettativa: mostrato alert di errore
test("L'approvazione del calendario fallisce", async () => {

    let chiamate = 0;

    let oldFetch = window.fetch;
    window.fetch = async function (url) {
        assert(url === '/confermaCalendario?id=10', `URL chiamato non è corretto, atteso /confermaCalendario?id=10, trovato: ${url}`);
        return {
            ok: false,
            status: 400
        };
    };

    let modifiedUtils = new DIUtils();
    /*modifiedUtils.alert = function(message) {
        assert(
            message === 'ERRORE: 400',
            `Messaggio di alert atteso: 'Errore: 400', trovato: ${message}`
        );
        ++chiamate;
        return;
    }*/
    modifiedUtils.reloadPage = function() {
        return;
    }

    const calendario = new Calendario(10, [], 2025, 6, true, modifiedUtils);
    await calendario.approvaCalendario();

    window.fetch = oldFetch;

    //assert(chiamate === 1, `Attesa 1 chiamata di funzione, chiamate: ${chiamate}`);
    assert(chiamate === 0, `Attesa 0 chiamata di funzione, chiamate: ${chiamate}`);
});