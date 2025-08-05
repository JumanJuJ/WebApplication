import { resetDOM } from "./tests.js";
import { displayCalendario, aggiungiCalendario, renderContainerPerCalendari } from "../../assets/js/displayCalendario.js";

//Caso: anno valido
//Aspettativa: il div viene renderizzato
test("Il container per i calendari riceve un anno valido", () => {
    let anno = 2025;
    let div = renderContainerPerCalendari(anno);

    let expected_div = `
        <div id="calendario_2025" style="margin-bottom: 40px" >
            <div id="titolo_2025" style="background-color: cyan;" >
                <h2 style="text-align:left; padding-left:5px;" >Calendario anno accademico ${anno} - ${anno + 1}</h2>
            </div>
            <div id="container_calendario_2025" class="container" ></div>
        </div>
    `;

    assert(div === expected_div, `Contenitore calendario inaspettato: ${div}`);
});

//Caso: anno in formato non valido
//Aspettativa: renderizzato un div di errore
test("Il container per i calendari riceve un anno non valido", () => {
    let anno = 'AAAAAAAAAAAAAAAAAAAAAAA';
    let div = renderContainerPerCalendari(anno);

    assert(div === '', `Contenitore calendario inaspettato: ${div}`);
});

//Caso: oggetto calendario valido
//Aspettativa: il calendario viene aggiunto al div
test("aggiungiCalendario riceve un calendario valido", () => {
    resetDOM();
    let anno = 2025;
    let container = $('#test_calendario');
    container.append(renderContainerPerCalendari(anno));
    let calendario = {
        id: 1,
        arrAppelli: [],
        anno: 2025
    };

    let container_calendario = $(`#calendario_${anno}`);
    aggiungiCalendario(calendario, container);

    let children = $('#cal_1').children().length;

    assert(children === 1, `Il div che contiene il calendario ha un numero inaspettato di nodi figli: ${children} invece che 1`);
});

//Caso: oggetto calendario non valido
//Aspettativa: Calendario lancia un errore
testMustFail("aggiungiCalendario riceve un calendario non valido", () => {
    resetDOM();
    let anno = 2025;
    let container = $('#test_calendario');
    container.append(renderContainerPerCalendari(anno));
    let calendario = {
        id: 1,
        arrAppelli: "Unga Bunga",
        anno: 2025
    };
    aggiungiCalendario(calendario, container);
});

//Caso: trovato un calendario confermato
test("displayCalendario trova un calendario confermato", async () => {
    resetDOM();
    const validCalendariUrlRegex = /^\/getCalendariConfermati\?anno=202\d&corso=null$/; //Anno 202X
    let fetch_mock = async function (url) {
        url = url.trim();
        assert(url === '/whoami' || validCalendariUrlRegex.test(url), 
            `URL chiamato non è corretto, atteso /whoami o /getCalendariConfermati?anno=202X&corso=null, trovato: ${url}`
        );

        if (url === '/whoami') {
            return {
                ok: true,
                status: 200,
                json: async () => ({
                    ruolo: "Unga Bunga"
                })
            };
        } else if (validCalendariUrlRegex.test(url)) {
            let cal = {
                id: 1,
                arrAppelli: [],
                anno: 2025
            };
            return {
                ok: true,
                status: 200,
                json: async () => ({
                    Calendari: [cal]
                })
            };
        } else {
            return {
                ok: false,
                status: 404,
                json: async () => ({ error: "Not found" })
            };
        }
    }

    await displayCalendario(fetch_mock);
    let children = $('#cal_1').children().length;

    assert(children === 1, `Il div che contiene il calendario ha un numero inaspettato di nodi figli: ${children} invece che 1`);

});

//Caso: nessun calendario confermato, l'utente è il presidente
test("displayCalendario trova proposte di calendario per il presidente", async () => {
    resetDOM();
    const validCalendariUrlRegex = /^\/getCalendariConfermati\?anno=202\d&corso=null$/; //Anno 202X
    const validProposteUrlRegex = /^\/getProposteCalendario\?anno=202\d$/; 
    let fetch_mock = async function (url) {
        url = url.trim();
        assert(url === '/whoami' || validCalendariUrlRegex.test(url) || validProposteUrlRegex.test(url), 
            `URL chiamato non è corretto, atteso /whoami o /getCalendariConfermati?anno=202X&corso=null o /getProposteCalendario?anno=202X,\n trovato: ${url}`
        );

        if (url === '/whoami') {
            return {
                ok: true,
                status: 200,
                json: async () => ({
                    ruolo: "Presidente"
                })
            };
        } else if (validCalendariUrlRegex.test(url)) {
            let cal = {
                id: 1,
                arrAppelli: [],
                anno: 2025
            };
                return {
                    ok: true,
                    status: 200,
                    json: async () => ({
                        Calendari: []
                    })
                };
        } else if (validProposteUrlRegex.test(url)) {
            let cal = {
                id: 1,
                arrAppelli: [],
                anno: 2025
            };
            return {
                ok: true,
                json: async () => ({
                    Calendari: [
                        cal,
                        cal,
                        cal,
                        cal,
                    ]
                })
            };
        } else {
            return {
                ok: false,
                status: 404,
                json: async () => ({ error: "Not found" })
            };
        }
    }

    await displayCalendario(fetch_mock);
    let children = $('#container_calendario_2025').children().length;

    assert(children === 4, `Il div che contiene il calendario ha un numero inaspettato di nodi figli: ${children} invece che 4`);
});

//Caso: nessun calendario confermato, l'utente non è il presidente
test("displayCalendario non trova un calendario confermato e l'utente non è il presidente", async () => {
    resetDOM();
    const validCalendariUrlRegex = /^\/getCalendariConfermati\?anno=202\d&corso=null$/; //Anno 202X
    let fetch_mock = async function (url) {
        url = url.trim();
        assert(url === '/whoami' || validCalendariUrlRegex.test(url), 
            `URL chiamato non è corretto, atteso /whoami o /getCalendariConfermati?anno=202X&corso=null, trovato: ${url}`
        );

        if (url === '/whoami') {
            return {
                ok: true,
                status: 200,
                json: async () => ({
                    ruolo: "Unga Bunga"
                })
            };
        } else if (validCalendariUrlRegex.test(url)) {
            return {
                ok: true,
                status: 200,
                json: async () => ({
                    Calendari: []
                })
            };
        } else {
            return {
                ok: false,
                status: 404,
                json: async () => ({ error: "Not found" })
            };
        }
    }

    await displayCalendario(fetch_mock);

    assert($("#container_calendario_2025").html() === "<h3>Nessun calendario trovato</h3>",
    `Il div dovrebbe contenere "<h3>Nessun calendario trovato</h3>", trovato: ${$("#container_calendario_2025").html()}`
    );
});

//Caso: errore nelle chiamate http
//Aspettativa: mostrato il div di errore
test("displayCalendario riceve un errore durante la fetch", async () => {
    resetDOM();
    const validCalendariUrlRegex = /^\/getCalendariConfermati\?anno=202\d&corso=null$/; //Anno 202X
    let fetch_mock = async function (url) {
        return {
            ok: false,
            status: 404,
            json: async () => ({ error: "Not found" })
        };
    }

    await displayCalendario(fetch_mock);

    assert($("#contenitore_calendari").html() === "<h3>Errore nella comunicazione col server</h3>",
    `Il div dovrebbe contenere "<h3>Errore nella comunicazione col server</h3>", trovato: ${$("#container_calendario_2025").html()}`
    )
});