import '../../assets/js/jQuery/jquery.js';
import {rimuoviProposta, validaFormProposta} from '../../assets/js/popolaTabellaProposte.js';

//Caso: dati benformati (id positivo, dataScritto e dataOrale nel formato corretto, preferenza >=1 e <=5)
//Aspettativa: valid === 1 e messaggio d'errore vuoto
test("validaFormProposta riceve dati benformati", () => {
    let idAppello = 1;
    let dataScritto = "2025-09-01 15:30:00";
    let dataOrale = "2025-09-03 16:00:00";
    let preferenza = 1;
    let {valid, propostaError} = validaFormProposta({idAppello, dataScritto, dataOrale, preferenza});

    assert(
        valid === 1 && propostaError === ``,
        `Asserzione fallita: valid = ${valid}, propostaError = ${propostaError}`
    );
});

//Caso: dati nulli
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("validaFormProposta riceve dati nulli", () => { 
    let idAppello = null;
    let dataScritto = null;
    let dataOrale = null;
    let preferenza = null;
    return validaFormProposta({idAppello, dataScritto, dataOrale, preferenza});
});

//Caso: dati malformati (id negativo o nullo e/o dataScritto nel formato sbagliato e/o dataOrale nel formato sbagliato e/o preferenza <1 o >5)
//Aspettativa: valid === 0 e messaggio d'errore che mi avvisa dei problemi nei dati inseriti
test("validaFormProposta riceve dati malformati", () => {
    let idAppello = 0;
    let dataScritto = "AAAAAAAAAAAAA";
    let dataOrale = "AAAAAAAAAAAA";
    let preferenza = 6;
    let {valid, propostaError} = validaFormProposta({idAppello, dataScritto, dataOrale, preferenza});

    assert(
        valid === 0 && propostaError !== ``,
        `Asserzione fallita: valid = ${valid}, propostaError = ${propostaError}`
    );
});

//Caso: dati malformati (id negativo o nullo)
//Aspettativa: nessuna proposta rimossa, la funzione ritorna false
test("rimuoviProposta riceve dati malformati", async () => {
    let id = 0;
    let res = await rimuoviProposta(id);

    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati nulli
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("rimuoviProposta riceve dati nulli", async () => {
    return await rimuoviProposta(null);
});

//Caso: dati validi (id benformato (id > 0) ed esistente nel database)
//Aspettativa: proposta rimossa correttamente e la funzione ritorna true
/*test("rimuoviProposta riceve dati validi", async () => {
    const id = 3801;
    const res = await rimuoviProposta(id);

    assert(
        res === true,
        `Asserzione fallita: res= ${res}`
    );
});*/