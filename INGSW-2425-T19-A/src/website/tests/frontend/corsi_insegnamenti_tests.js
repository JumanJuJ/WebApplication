/*
----------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
                                            popolaCorsiInsegnamenti.js
----------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------------------------------
*/

import { resetDOM } from "./tests.js";
import { buildCorsi } from "../../assets/js/popolaCorsiInsegnamenti.js";

//Caso: dati ricevuti sono indefiniti o nulli
//Aspettativa: non viene aggiunto niente al documento
test("buildCorsi riceve dati nulli", () => {
    let data = { corso: undefined };
    buildCorsi(data);
    const container = $('#corsi_insegnamenti');
    assert(container.children().length === 0, 'Non deve essere aggiunto niente al DOM per dati undefined');

    data = { corso: null };
    buildCorsi(data);
    assert(container.children().length === 0, 'Non deve essere aggiunto niente al DOM per dati null');
});

//Caso: dati esistono ma sono vuoti
//Aspettativa: nessun errore, div vuoto
test("buildCorsi riceve dati vuoti", () => {
    resetDOM();
    const container = $(`#corsi_insegnamenti`);
    let data = {corso: []};
    buildCorsi(data);
    assert(container.children().length === 0, `corsi_insegnamenti contiene: ${container.html()}`);
});



//Caso: dati malformati
//Aspettativa: eccezione sollevata durante la lettura dei dati
testMustFail("buildCorsi riceve dati malformati", () => {
    resetDOM();
    let data = {
        corso: [
            {
                id: "AAAAAAAAAAAAAAA",
                nome: 29,
            }
        ]
    };
    buildCorsi(data);
});

//Caso: dati validi
//Aspettativa: html generato correttamente
test("buildCorsi riceve dati validi", () => {
    resetDOM();
    const container = $(`#corsi_insegnamenti`);
    let data = {
        corso: [
            {id: 18, nome: "Informatica"},
            {id: 20, nome: "Fisica"}
        ]
    };

    buildCorsi(data);
    assert(container.children().length === 3, 'Devono esistere il titolo <h2> e i due corsi');
    assert(container.children().first().prop('tagName') === 'H2', 'Il primo elemento deve essere un titolo <h2>');
    assert(container.children().eq(1).prop('tagName') === 'DIV', 'Il secondo elemento deve essere il <div> del primo corso');
    assert(container.children().eq(2).prop('tagName') === 'DIV', 'Il terzo elemento deve essere il <div> del secondo corso');
});