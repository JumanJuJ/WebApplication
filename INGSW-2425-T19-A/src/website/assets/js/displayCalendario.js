/*
    Questo script si occuperà di inserire i dati nella schermata corso:
    In base alle condizioni attuali dovrà essere mostrata una di tre alternative:

    Se l'utente non ha il permesso di vedere la pagina o il calendario non è ancora pronto:
        Mostrare un messaggio di errore

    Se il calendario è confermato:
        Mostrare il calendario finito
    
    Se il calendario è ancora in costruzione e l'utente è il presidente del corso / vicario:
        Mostrare le proposte di calendario
*/

import "./jQuery/jquery.js"
import { Calendario } from "./Classi/Calendario.js";
import { DIUtils, fetch_wrapper } from "./DIUtils.js";

let utils = new DIUtils();

export function renderContainerPerCalendari(anno) {

    if (!Number.isInteger(anno)) {
        return '';
    }

    return `
        <div id="calendario_${anno}" style="margin-bottom: 40px" >
            <div id="titolo_${anno}" style="background-color: cyan;" >
                <h2 style="text-align:left; padding-left:5px;" >Calendario anno accademico ${anno} - ${anno + 1}</h2>
            </div>
            <div id="container_calendario_${anno}" class="container" ></div>
        </div>
    `;
}

/*
    Inserisci in un elemento "container" un div contenente un calendario 
*/
export function aggiungiCalendario(calendario, container, proposta = false) {

    container.append(`
        <div id="cal_${calendario.id}"></div>
    `);
    let calContainer = $(`#cal_${calendario.id}`);
    
    let cal = new Calendario(calendario.id, calendario.arrAppelli, calendario.anno + 1, 1, proposta, utils);
    calContainer.append(cal.build());
    cal.attachButtons();

    return
}

export async function displayCalendario(fetch_fn = fetch_wrapper) {

    let oggi = new Date();
    let annoAccademico = oggi.getMonth() > 8 ? oggi.getFullYear() : oggi.getFullYear() - 1; //Primo anno dell'anno accademico XXXX-XXXX + 1
    let bodyPagina = $(`#contenitore_calendari`);
    let ruolo;
    //Recupero dei permessi
    try {
        const permessiResponse = await fetch_fn(`/whoami`);
        if (!permessiResponse.ok) throw new Error(`HTTP ${response.status}`);
        let resp = await permessiResponse.json();
        ruolo = resp['ruolo'];
    } catch {
        $(`#contenitore_calendari`).html("<h3>Errore nella comunicazione col server</h3>");
        return;
    }

    //Mostra i calendari per l'anno scorso, corrente e successivo
    for (let i = annoAccademico - 1; i < annoAccademico + 2; ++i) {
        bodyPagina.prepend(renderContainerPerCalendari(i));
        
        let container = $(`#container_calendario_${i}`);

        try {
            //Ricerca calendario confermato
            const response = await fetch_fn(`
                /getCalendariConfermati?anno=${i}&corso=${new URLSearchParams(location.search).get('corso')}
            `);
            if (!response.ok) throw new Error(`HTTP ${response.status}`);
            
            const data = await response.json();

            switch(data['Calendari'].length) {
                case 0:
                    switch(ruolo.includes("Presidente")) {
                        case false:
                            container.html("<h3>Nessun calendario trovato</h3>");
                            break;
                        case true:
                            //Ricerca proposte calendario
                            const response = await fetch_fn(`/getProposteCalendario?anno=${i}`);
                
                            if (!response.ok) throw new Error(`HTTP ${response.status}`);
                            const data = await response.json();
                
                            data['Calendari'].forEach(calendario => {
                                aggiungiCalendario(calendario, container, true);
                            });
                            break;
                    }
                    break;
                case 1:
                    aggiungiCalendario(data['Calendari'][0], container, false);
                    break;
                default:
                    container.html("<h3>Nessun calendario trovato</h3>");
            }

        } catch (err) {
            console.error("Fetch error:", err);
            container.html("<h3>Impossibile visualizzare il calendario al momento</h3>");
        }
    }
}

//await displayCalendario();