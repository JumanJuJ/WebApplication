import { isSaturday, isSunday, isDataCorrect } from "../../assets/js/dateUtility.js";

//Caso: dati benformati ma non validi in quanto il giorno è un sabato
//Aspettativa: ritorna true, indicando che il giorno è un sabato
test("isSaturday riceve dati non validi (il giorno è un sabato)", () => {
    const d = "2026-01-10 00:00:00";
    let res = isSaturday(d);

    assert(
        res === true,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati benformati e validi in quanto il giorno non è un sabato
//Aspettativa: ritorna false, indicando che il giorno non è un sabato
test("isSaturday riceve dati validi (il giorno non è un sabato)", () => {
    const d = "2026-01-09 00:00:00";
    let res = isSaturday(d);

    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati nulli
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("isSaturday riceve dati nulli", () => {
    return isSaturday(null);
});

//Caso: dati benformati ma non validi in quanto il giorno è una domenica
//Aspettativa: ritorna true, indicando che il giorno è una domenica
test("isSunday riceve dati non validi (il giorno è una domenica)", () => {
    const d = "2026-01-11 00:00:00";
    let res = isSunday(d);

    assert(
        res === true,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati benformati e validi in quanto il giorno non è una domenica
//Aspettativa: ritorna false, indicando che il giorno non è una domenica
test("isSunday riceve dati validi (il giorno non è una domenica)", () => {
    const d = "2026-01-09 00:00:00";
    let res = isSunday(d);

    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati nulli
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("isSunday riceve dati nulli", () => {
    return isSunday(null);
});

/*Caso: dati benformati (data nel formato yyyy-mm-dd hh:mm:ss) e validi 
        (mese, giorno, ore, minuti, secondi validi)*/
//Aspettativa: la funzione ritorna true, indicando che la data fornita ha senso, è scritta in modo corretto
test("isDataCorrect riceve dati benformati e validi", () => {
    const d = "2026-01-06 15:11:03";
    const res = isDataCorrect(d);
  
    assert(
        res === true,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati malformati (data non rispetta il formato yyyy-mm-dd hh:mm:ss)
//Aspettativa: la funzione ritorna false, indicando che la data fornita non ha senso, non è scritta in modo corretto
test("isDataCorrect riceve dati malformati (formato sbagliato)", () => {  
    const d = "AAAAAAAAAAAAAA";
    const res = isDataCorrect(d);
  
    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

/*Caso: dati benformati ma non validi (data nel formato yyyy-mm-dd hh:mm:ss ma con 
        mese, giorno, ore, minuti, secondi non validi)*/
//Aspettativa: la funzione ritorna false, indicando che la data fornita non ha senso, non è scritta in modo corretto
test("isDataCorrect riceve dati non validi", () => { 
    const d = "2026-16-40 66:65:64";
    const res = isDataCorrect(d);
  
    assert(
        res === false,
        `Asserzione fallita: res= ${res}`
    );
});

//Caso: dati nulli 
//Aspettativa: errore dovuto all'impossibilità di leggere dati nulli
testMustFail("isDataCorrect riceve dati nulli", () => {
    return isDataCorrect(null);
});