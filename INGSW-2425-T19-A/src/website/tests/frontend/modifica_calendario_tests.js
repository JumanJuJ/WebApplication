import '../../assets/js/jQuery/jquery.js';
import {isInSession, sessioneIsNotCorrect, validaModificaAppello} from '../../assets/js/popolaSchermataModificaCalendario.js';

//FETCH MOCKING:

//fetch originale
const originalFetch = window.fetch;

//funzione di supporto per mockare le fetch
function mockFetch(responseObj, ok = true) {
  window.fetch = () =>
    Promise.resolve({
      ok,
      json: () => Promise.resolve(responseObj)
    });
}

//funzione di supporto per ripristinare le fetch
function restoreFetch() {
  window.fetch = originalFetch;
}



//TESTS: 

//Caso: dati benformati (data nel formato yyyy-mm-dd hh:mm:ss) e validi (data dentro la sessione)
//Aspettativa: la funzione ritorna true, indicando che la data è dentro la sessione
test("isInSession riceve dati benformati e validi", () => {  
    const dateStr = "2026-01-08 15:11:03";
    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};
    const res = isInSession(dateStr, sessione);
  
    assert(
        res === true,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati benformati (data nel formato yyyy-mm-dd hh:mm:ss) ma non validi (data non dentro la sessione)
//Aspettativa: la funzione ritorna false, indicando che la data non è dentro la sessione
test("isInSession riceve dati dati benformati ma non validi", () => {  
    const dateStr = "2026-01-06 15:11:03";
    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};
    const res = isInSession(dateStr, sessione);
  
    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati nulli
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("sessioneIsNotCorrect riceve dati nulli", () => {
    return sessioneIsNotCorrect(null);
});

//Caso: dati malformati (id <= 0 e/o stato diverso da "Attiva"/"Disattiva" e/o data non corretta)
//Aspettativa: la funzione ritorna true, indicando che la sessione è non corretta
test("sessioneIsNotCorrect riceve dati malformati", () => {  
    const sessione = {id:-1,inizio:"AAAAAAA",fine:"AAAAAAAA",stato:"AAAAAAAA"};
    const res = sessioneIsNotCorrect(sessione);
  
    assert(
        res === true,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati benformati 
//Aspettativa: la funzione ritorna false, indicando che la sessione è corretta
test("sessioneIsNotCorrect riceve dati benformati", () => {  
    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};
    const res = sessioneIsNotCorrect(sessione);
  
    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati nulli
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("validaModificaAppello riceve dati nulli", async () => {
    return await validaModificaAppello({tipo:null, id:null, dataScritto:null, dataOrale:null, aula:null, sessione:null});
});

//Caso: dati validi e benformati
//Aspettativa: ritorna true e nessun messaggio d'errore destinato all'utente, indicando che la modifica è valida
test("validaModificaAppello riceve dati validi e benformati", async () => { 
    mockFetch({ success: true, aula: { Stato: "Libera" } });

    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};

    let {valid, modificaAppelloError} = await validaModificaAppello({tipo:"Scritto", id:311, 
        dataScritto:"2026-01-08 15:11:03", dataOrale:"", aula:"Plesso di Informatica aula B", sessione:sessione});

    restoreFetch();

    assert(
        valid === true && modificaAppelloError === "",
        `Asserzione fallita: valid= ${valid}, modificaAppelloError= ${modificaAppelloError}`
    );
});

//Caso: dati malformati (tipo malformato)
//Aspettativa: errore causa controllo lato frontend non superato
testMustFail("validaModificaAppello riceve tipo malformato", async () => {
    mockFetch({ success: true, aula: { Stato: "Libera" } });

    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};

    let {valid, modificaAppelloError} = await validaModificaAppello({tipo:"AAAAAAAAA", id:311, 
        dataScritto:"2026-01-08 15:11:03", dataOrale:"", aula:"Plesso di Informatica aula B", sessione:sessione});

    restoreFetch();

    return {valid, modificaAppelloError};
});

//Caso: dati malformati (id malformato)
//Aspettativa: errore causa controllo lato frontend non superato
testMustFail("validaModificaAppello riceve id malformato", async () => {
    mockFetch({ success: true, aula: { Stato: "Libera" } });

    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};

    let {valid, modificaAppelloError} = await validaModificaAppello({tipo:"Scritto", id:-4, 
        dataScritto:"2026-01-08 15:11:03", dataOrale:"", aula:"Plesso di Informatica aula B", sessione:sessione});

    restoreFetch();

    return {valid, modificaAppelloError};
});

//Caso: dati non corretti (sessione non corretta)
//Aspettativa: errore causa controllo lato frontend non superato
testMustFail("validaModificaAppello riceve sessione non corretta", async () => {
    mockFetch({ success: true, aula: { Stato: "Libera" } });

    const sessione = {id:-4,inizio:"AAAAAAA",fine:"AAAAAAAAAA",stato:"AAAAAAAAAA"};

    let {valid, modificaAppelloError} = await validaModificaAppello({tipo:"Scritto", id:311, 
        dataScritto:"2026-01-08 15:11:03", dataOrale:"", aula:"Plesso di Informatica aula B", sessione:sessione});

    restoreFetch();

    return {valid, modificaAppelloError};
});

//Caso: dati tipo e id benformati, sessione corretta, dataScritto e/o dataOrale e/o aula malformati
//Aspettativa: ritorna false e un messaggio d'errore destinato all'utente, indicando che la modifica non è valida
test("validaModificaAppello riceve tipo e id benformati, sessione corretta, dataScritto e/o dataOrale e/o aula malformati", async () => { 
    mockFetch({ success: true, aula: { Stato: "Libera" } });
    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};
    
    let {valid, modificaAppelloError} = await validaModificaAppello({tipo:"Scritto", id:311, 
        dataScritto:"AAAAAAAAAAAA", dataOrale:"", aula:"AAAAAAAAAAAAAA", sessione:sessione});
    
    restoreFetch();

    assert(
        valid === false && modificaAppelloError !== "",
        `Asserzione fallita: valid= ${valid}, modificaAppelloError= ${modificaAppelloError}`
    );
});

//Caso: dati tipo e id benformati, sessione corretta ma dataScritto e/o dataOrale e/o aula benformati ma non validi
//Aspettativa: ritorna false e un messaggio d'errore destinato all'utente, indicando che la modifica non è valida
test("validaModificaAppello riceve tipo e id benformati, sessione corretta ma dataScritto e/o dataOrale e/o aula benformati ma non validi", async () => {
    mockFetch({ success: true, aula: { Stato: "Libera" } });

    const sessione = {id:300,inizio:"2026-01-07",fine:"2026-02-28",stato:"Attiva"};

    let {valid, modificaAppelloError} = await validaModificaAppello({tipo:"Scritto", id:311, 
        dataScritto:"2026-01-06 15:11:03", dataOrale:"", aula:"Plesso di Abcdefg aula B", sessione:sessione});

    restoreFetch();
    
    assert(
        valid === false && modificaAppelloError !== "",
        `Asserzione fallita: valid= ${valid}, modificaAppelloError= ${modificaAppelloError}`
    );
});