import "./jQuery/jquery.js";
import { Appelli } from "./Classi/Appelli.js";
import { Sessione } from "./Classi/Sessione.js";
import { Proposta } from "./Classi/Proposta.js";
import { isSaturday, isSunday, isDataCorrect } from "./dateUtility.js";

export async function rimuoviProposta(id) {
    
    var res = false;

    if (id === null) {
        throw new Error(`rimuoviProposta riceve dati nulli`);
    }

    if (id > 0) {
        await $.ajax({
        url: `/rimuoviProposta?id=${id}`,
        type: 'DELETE',
        success: function() {
            res = true;
        },
        error: function(err) {
            throw new Error(`Errore dal server, rimuoviProposta riceve dati non validi, `+ err);
        }
        });
    }

    return res;
}

export function validaFormProposta({idAppello, dataScritto, dataOrale, preferenza}) {
    let propostaError = "";
    let valid = 1;

    if (idAppello === null || dataScritto === null || dataOrale === null || preferenza === null) {
        throw new Error(`validaFormProposta riceve dati nulli`);
    }
    
    //validazione della preferenza: deve essere un numero compreso tra 1 e 5 (inclusi)
    if (preferenza < 1 || preferenza > 5) {
        propostaError+="preferenza non valida! Deve essere un numero compreso tra 1 (min preferenza) e 5 (max preferenza) (inclusi)! ";
        valid = 0;
    }

    //validazione di idAppello: deve essere un numero positivo
    if (idAppello === "" || isNaN(idAppello) || parseInt(idAppello) <= 0) {
        propostaError+="IdAppello non valido! Deve essere un numero positivo! ";
        valid = 0;
    }

    //validazione del formato data
    var dateRegex = /^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$/;
    if (dataScritto != "") {
        if (dataOrale != "") { //caso 1: scritto + orale
            if (dateRegex.test(dataScritto) && dateRegex.test(dataOrale) && (!isDataCorrect(dataScritto) || !isDataCorrect(dataOrale))) {
                propostaError+="Date per lo Scritto o/e per l'Orale non valida/e!";
                valid = 0;
            }
            else if (!dateRegex.test(dataScritto) && !dateRegex.test(dataOrale)) {
                propostaError+="Date per lo Scritto e per l'Orale non valide! Devono essere nel formato yyyy-mm-dd hh:mm:ss! ";
                valid = 0;
            }
            else if (!dateRegex.test(dataScritto)) {
                propostaError+="Data per lo Scritto non valida! Deve essere nel formato yyyy-mm-dd hh:mm:ss! ";
                valid = 0;
            }
            else if (!dateRegex.test(dataOrale)) {
                propostaError+="Data per l'Orale non valida! Deve essere nel formato yyyy-mm-dd hh:mm:ss! ";
                valid = 0;
            }
            else if ((isSaturday(dataScritto) || isSunday(dataScritto)) && (isSaturday(dataOrale) || isSunday(dataOrale))) {
                propostaError+="Date per lo Scritto e per l'Orale non valide! Non possono essere sabati o domeniche! ";
                valid = 0;
            }
            else if (isSaturday(dataScritto)) {
                propostaError+="Data per lo Scritto non valida! Gli appelli non possono essere fissati di sabato! ";
                valid = 0;
            }
            else if (isSunday(dataScritto)) {
                propostaError+="Data per lo Scritto non valida! Gli appelli non possono essere fissati di domenica! ";
                valid = 0;
            }
            else if (isSaturday(dataOrale)) {
                propostaError+="Data per l'Orale non valida! Gli appelli non possono essere fissati di sabato! ";
                valid = 0;
            }
            else if (isSunday(dataOrale)) {
                propostaError+="Data per l'Orale non valida! Gli appelli non possono essere fissati di domenica! ";
                valid = 0;
            }
        }
        else { //caso 2: solo scritto
            if (dateRegex.test(dataScritto)&& !isDataCorrect(dataScritto)) {
                propostaError+="Date per lo Scritto non valida!";
                valid = 0;
            }
            else if (!dateRegex.test(dataScritto)) {
                propostaError+="Data per lo Scritto non valida! Deve essere nel formato yyyy-mm-dd hh:mm:ss! ";
                valid = 0;
            }
            else if (isSaturday(dataScritto)) {
                propostaError+="Data per lo Scritto non valida! Gli appelli non possono essere fissati di sabato! ";
                valid = 0;
            }
            else if (isSunday(dataScritto)) {
                propostaError+="Data per lo Scritto non valida! Gli appelli non possono essere fissati di domenica! ";
                valid = 0;
            }
        }
    }
    else {
        if (dataOrale != "") { //caso 3: solo orale
            if (dateRegex.test(dataOrale) && !isDataCorrect(dataOrale)) {
                propostaError+="Date per l'Orale non valida!";
                valid = 0;
            }
            else if (!dateRegex.test(dataOrale)) {
                propostaError+="Data per l'Orale non valida! Deve essere nel formato yyyy-mm-dd hh:mm:ss! ";
                valid = 0;
            }
            else if (isSaturday(dataOrale)) {
                propostaError+="Data per l'Orale non valida! Gli appelli non possono essere fissati di sabato! ";
                valid = 0;
            }
            else if (isSunday(dataOrale)) {
                propostaError+="Data per l'Orale non valida! Gli appelli non possono essere fissati di domenica! ";
                valid = 0;
            }
        }
        else { //errore: ne scritto ne orale
            propostaError+="Inserire una data per lo Scritto e/o una data per l'Orale! ";
            valid = 0;
        }
    }

    return {valid, propostaError};
}

var sessioni = [];
var appelli = [];

//Recupero le sessioni
await fetch(`/getSessioni`)
    .then((response) => {
        return response.json();
    })
    .then(data => {
        console.log(data);
        data.sessione.forEach(item => {
            sessioni.push(new Sessione(item.id, item.inizio, item.fine));
        });
    })
    .catch((error) => console.error("FETCH ERROR:", error));

//Recupero gli appelli per ogni sessione
for (const sessione of sessioni) {
    try {
        const response = await fetch(`/getAppelli?sessione=${sessione.id.toString()}&insegnamento=${new URLSearchParams(location.search).get('insegnamento').toString()}`);
        const data = await response.json();
        console.log(data);
        data.appelli.forEach(item => {
            appelli.push(new Appelli(item.id, item.sessione, item.tipo));
        });
    } catch (error) {
        console.error("FETCH ERROR:", error);
    }
}

//Recupero le proposte per ogni appello
for (const appello of appelli) {
    try {
        const response = await fetch(`/getProposte?appello=${appello.id.toString()}`)
        const data = await response.json();
        console.log(data);
        data.proposta.forEach(proposta => {
            appello.proposte.push(new Proposta(proposta.id, proposta.dataScritto || "No", proposta.dataOrale || "No", proposta.preferenza));
        });
    } catch(error) {
        console.error("FETCH ERROR:", error);
    }
};

//Aggiorno la pagina
$(function() {

    //Form di aggiunta appelli
    var formContainer = $("#form_container");
    formContainer.append(`
        <h1 style="font-weight: bold;" >Aggiungi Appelli</h1>
        <hr/>
        <form id="formAggiungiProposta" action="/aggiungiProposta" method="POST">
            <label for="idAppello">Id Appello:</label>
            <input type="number" id="idAppello" name="idAppello" required>
            <br>
            <label for="dataScritto">Data Scritto:</label>
            <input type="text" id="dataScritto" name="dataScritto" placeholder="yyyy-mm-dd hh:mm:ss">
            <br>
            <label for="dataOrale">Data Orale o Orale Associato:</label>
            <input type="text" id="dataOrale" name="dataOrale" placeholder="yyyy-mm-dd hh:mm:ss">
            <br>
            <label for="preferenza">Preferenza:</label>
            <input type="number" id="preferenza" name="preferenza" placeholder="numero da 1 a 5" required>
            <br>
            <button type="submit">Invia</button>
            <div id="propostaError"></div>
        </form>
    `);

    //gestione del submit del form con validazione lato client e invio AJAX
    $("#formAggiungiProposta").on("submit", function(e) {
        e.preventDefault();

        $("#propostaError").hide().text("");

        var idAppello = $("#idAppello").val().trim();
        var dataScritto = $("#dataScritto").val().trim();
        var dataOrale = $("#dataOrale").val().trim();
        var preferenza = $("#preferenza").val().trim();

        let tmp;
        try {
            tmp = validaFormProposta({idAppello, dataScritto, dataOrale, preferenza});
        }
        catch(error) {
            console.error("ERROR:", error);
        }
        const {valid, propostaError} = tmp;

        $("#propostaError").text(propostaError).show();

        if (!valid)
            return;

        //se la validazione è superata, invia i dati tramite AJAX
        $.post("/aggiungiProposta", {
            appello: idAppello,
            data: dataScritto,
            data_orale: dataOrale,
            preferenza: preferenza,
        })
        .done(function(response) {
            if (response.fail) {
                $("#propostaError").text(response.message || "Errore nell'inserimento della proposta.").show();
            } else {
                location.reload();
            }
        })
        .fail(function(xhr, status, error) {
            var text = xhr.responseText || "";

            var messages = [];
            text.replace(/"message"\s*:\s*"([^"]+)"/g, function(_, m) {
                messages.push(m);
            });

            var display = messages.length
                ? messages.join(" - ")
                : (xhr.statusText || text);

            $("#propostaError")
                .text('Errore nella comunicazione con il server di tipo ' + display)
                .show();
        });
    });

    var container = $("#container_appelli");
    //Crea sections per sessioni
    sessioni.forEach(sessione => {
        container.append($(`
            <section id="sessione_${sessione.id}">
                <h1>Sessione ${sessione.start} | ${sessione.end}</h1>
            </section>`));
    })

    //Crea tabelle appelli
    appelli.forEach(appello => {
        var container_appello = $(`#sessione_${appello.sessione}`);
        var empty_section = $(`<section id="appello_${appello.id}"></section>`);
        container_appello.append(empty_section);
        var section = $(`#appello_${appello.id}`);
        var title = $(`<h2>Appello <span style="text-decoration: underline;">${appello.id}</span> ${appello.tipo}</h2>`);
        section.append(title);
        section.append($(`
            <table id="appello_table_${appello.id}">
                <thead>
                    <tr>
                        <th>Proposta Scritto</th>
                        <th>Proposta Orale</th>
                        <th>Preferenza</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody></tbody>
            </table>`)
        );
        var tabella = $(`#appello_table_${appello.id} > tbody:last-child`);
        
        //Riempi tabelle appelli
        if (appello.proposte.length === 0) {
            var row = $(`
                <tr>
                    <td>Non è stata inserita alcuna proposta al momento</td>
                    <td></td>
                    <td></td>
                    <td></td>
                </tr>
            `);
            tabella.append(row);
        }

        for (const proposta of appello.proposte) {
            var row = $(`
                <tr>
                    <td>${proposta.data}</td>
                    <td>${proposta.dataOrale}</td>
                    <td>${proposta.preferenza}</td>
                    <td><button id="button_${proposta.id}">Elimina</button></td>
                </tr>
            `);
            tabella.append(row);
            $(`#button_${proposta.id}`).click(async function() {
                try {
                    if (await rimuoviProposta(proposta.id)) {
                        alert("Proposta rimossa correttamente!");
                        location.reload();
                    }
                    else {
                        alert("Errore durante la rimozione della proposta");
                    }
                }
                catch(error) {
                    console.error("ERROR:", error);
                    alert("Errore durante la rimozione della proposta");
                }
            });
        }
    });
});