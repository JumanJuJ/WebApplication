import "./jQuery/jquery.js";

import { isSaturday, isSunday, isDataCorrect } from "./dateUtility.js";

//funzione di utility per IsInSession
export function parseDataSenzaOrario(dt) {
    let datePart = dt;
    const [year, month, day] = datePart.split('-').map(Number);
    return new Date(year, month - 1, day);
}

//funzione di utility per IsInSession
export function parseDataConOrario(dt) {
    let [datePart, timePart] = dt.split(' ');
    const [year, month, day] = datePart.split('-').map(Number);
    return new Date(year, month - 1, day);
}

//verifica se la data si trova nella sessione ad essa associata
export function isInSession(dateStr, sessione) {
    const target = parseDataConOrario(dateStr);
    const start = parseDataSenzaOrario(sessione.inizio);
    const end = parseDataSenzaOrario(sessione.fine);
    return target >= start && target <= end;
}

//verifico se la sessione è non corretta
export function sessioneIsNotCorrect(sessione) {
    if (sessione.id <= 0) {
      return true;
    }
  
    if (sessione.stato !== 'Attiva' && sessione.stato !== 'Disattiva') {
      return true;
    }
  
    const re = /^(\d{4})-(\d{2})-(\d{2})$/;
    if (!sessione.inizio.match(re)) {
        return true;
    }
    if (!sessione.fine.match(re)) {
        return true;
    }
  
    return false;
}

//verifica se la modifica apportata all'appello è valida
export async function validaModificaAppello({tipo, id, dataScritto, dataOrale, aula, sessione}) { 

    //caso dati nulli
    if (tipo === null || id === null || dataScritto === null || dataOrale === null || aula === null || sessione == null) {
        throw new Error(`validaModificaAppello riceve dati nulli`);
    }

    //caso tipo malformato
    if (tipo != "Scritto" && tipo != "Orale" && tipo != "Scritto + Orale") {
        throw new Error(`validaModificaAppello riceve un tipo malformato`);
    }
       
    //caso id malformato
    if (id <= 0) {
        throw new Error(`validaModificaAppello riceve un id malformato`);
    }

    //caso sessione non corretta
    if (sessioneIsNotCorrect(sessione)) {
        throw new Error(`validaModificaAppello riceve una sessione non corretta`);
    }
    
    let modificaAppelloError = "";
    let valid = true;

    //validazione di dataScritto e/o dataOrale
    const dateRegex = /^\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}$/;
    if (tipo === "Scritto") {
        if (!dateRegex.test(dataScritto)) {
            modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, deve essere nel formato yyyy-mm-dd hh:mm:ss! `;
            valid = false;
        }
        else if (!isDataCorrect(dataScritto)) {
            modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, la data inserita non esiste! `;
            valid = false;
        }
        else {
            if (isSaturday(dataScritto)) {
                modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, la data inserita cade di sabato! `;
                valid = false;
            }
            else if (isSunday(dataScritto)) {
                modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, la data inserita cade di domenica! `;
                valid = false;
            }
            if (!isInSession(dataScritto, sessione)) {
                modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, essa deve appartenere alla sessione ${sessione.inizio}/${sessione.fine}! `;
                valid = false;
            }
        }
    }
    else if (tipo === "Orale") {
        if (!dateRegex.test(dataOrale)) {
            modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, deve essere nel formato yyyy-mm-dd hh:mm:ss! `;
            valid = false;
        }
        else if (!isDataCorrect(dataOrale)) {
            valid = false;
            modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, la data inserita non esiste! `;
        }
        else {
            if (isSaturday(dataOrale)) {
                modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, la data inserita cade di sabato! `;
                valid = false;
            }
            else if (isSunday(dataOrale)) {
                modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, la data inserita cade di domenica! `;
                valid = false;
            }
            if (!isInSession(dataOrale, sessione)) {
                modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, essa deve appartenere alla sessione ${sessione.inizio}/${sessione.fine}! `;
                valid = false;
            }
        }
    }
    else if (tipo === "Scritto + Orale") {
        if (!dateRegex.test(dataScritto) && !dateRegex.test(dataOrale)) {
            modificaAppelloError+=`Date per lo Scritto e per l'Orale dell'appello ${id} non valide, devono essere nel formato yyyy-mm-dd hh:mm:ss! `;
            valid = false;
        }
        else if (!dateRegex.test(dataScritto)) { 
            modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, deve essere nel formato yyyy-mm-dd hh:mm:ss! `;
            valid = false;
        }
        else if (!dateRegex.test(dataOrale)) { 
            modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, deve essere nel formato yyyy-mm-dd hh:mm:ss! `;
            valid = false;
        }
        else if (!isDataCorrect(dataScritto) && !isDataCorrect(dataOrale)) {
            valid = false;
            modificaAppelloError+=`Date per lo Scritto e per l'Orale dell'appello ${id} non valide, le date inserite non esistono! `;
        }
        else if (!isDataCorrect(dataScritto)) {
            valid = false;
            modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, la data inserita non esiste! `;
        }
        else if (!isDataCorrect(dataOrale)) {
            valid = false;
            modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, la data inserita non esiste! `;
        }
        else {
            if (isSaturday(dataScritto)) {
                modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, la data inserita cade di sabato! `;
                valid = false;
            }
            else if (isSunday(dataScritto)) {
                modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, la data inserita cade di domenica! `;
                valid = false;
            }
            if (isSaturday(dataOrale)) {
                modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, la data inserita cade di sabato! `;
                valid = false;
            }
            else if (isSunday(dataOrale)) {
                modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, la data inserita cade di domenica! `;
                valid = false;
            }
            if (!isInSession(dataScritto, sessione)) {
                modificaAppelloError+=`Data per lo Scritto dell'appello ${id} non valida, essa deve appartenere alla sessione ${sessione.inizio}/${sessione.fine}! `;
                valid = false;
            }
            if (!isInSession(dataOrale, sessione)) {
                modificaAppelloError+=`Data per l'Orale dell'appello ${id} non valida, essa deve appartenere alla sessione ${sessione.inizio}/${sessione.fine}! `;
                valid = false;
            }
        }
    }
    
    //verifica che aula sia benformata
    const aulaRegex = /^Plesso di (.+) aula ([A-Z])$/;
    if (!aulaRegex.test(aula)) {
        modificaAppelloError+=`Aula dell'appello ${id} non valida, il suo formato deve essere del tipo: "Plesso di Chimica aula A"! `;
        valid = false;
    }
    else {
        //verifica che aula sia valida (esistente e libera) 
        let match = aula.match(aulaRegex);
        let plesso = match[1]; 
        let lettera = match[2];
        
        try { 
            const response = await fetch(`/getAula?plesso=${plesso}&lettera=${lettera}`); 
            const data = await response.json();
            if (!data.success) {
                throw new Error(`L'aula ${lettera} del plesso ${plesso} inserita per l'appello ${id} non esiste! `);
            }
            else if (data.aula.Stato !== "Libera") {
                valid = false;
                modificaAppelloError+=`L'aula inserita per l'appello ${id} è occupata! `;
            }
        }
        catch (error) {
            valid = false;
            modificaAppelloError+=error.message;
        }

    }
    return {valid, modificaAppelloError};
}

//recupero il calendario da modificare
var calendar = JSON.parse(sessionStorage.getItem('Calendario da modificare'));

let course;

(async () => { 
    //recupero il corso di studio
    try {
        const response = await fetch(`/getCorsoCalendario?id=${calendar.id}`);
        const data = await response.json();
        console.log(data);
        if (!data.success) {
            throw new Error(`Corso non trovato per il calendario ${calendar.id}`);
        }
        course = data.corso;
    } catch (error) {
        console.error("FETCH ERROR: ", error);
    }

    console.log(course);
    console.log(calendar.anno);

    //creo il JSON del calendario modificato
    let cal = {
        calendario: {
            Id: calendar.id,
            Stato: "NonConfermato",
            Corso: parseInt(course, 10),
            Anno: calendar.anno - 1,
            arrAppelli: calendar.appelli
        }
    };

    console.log(cal.calendario.Id);
    
    //costruisco l'intestazione della tabella degli appelli da modificare
    var container = $("#container_appelli_modificabili");
    container.append($(`
        <form id="form_tabella_appelli"> 
            <table id="tabella_appelli">   
                <thead>
                    <tr>
                        <th>id</th>
                        <th>insegnamento</th>
                        <th>data scritto</th>
                        <th>data orale</th>
                        <th>aula</th>
                        <th>tipo</th>
                        <th>sessione</th>
                    </tr>
                </thead>
                <tbody></tbody>
            </table>
            <button id="bottone_salva_modifiche" type="submit">Conferma Calendario</button>
            <div id="modificaError"></div>
        </form>`)
    );
    
    //costruisco la tabella degli appelli da modificare
    if (cal.calendario.arrAppelli.length === 0) { //caso nessun appello
        var tabella = $(`#tabella_appelli > tbody >:last-child`);
        var row = $(`
            <tr>
                <td colspan="7">Non è presente alcun appello.</td>
            </tr>
        `);
        tabella.append(row);
    }
    else {
        (cal.calendario.arrAppelli).forEach(appello => {
            var tabella = $(`#tabella_appelli > tbody:last-child`);
            var row = $("<tr></tr>");
    
            row.append(`<td>${appello.id}</td>`);
            row.append(`<td>${appello.nomeInsegnamento}</td>`);
    
            if (appello.tipo == "Scritto") {
                row.append(`<td><input type="text" id="input_dataScritto_appello_${appello.id}" value="${appello.dataScritto}"></td>`);
                row.append(`<td>-</td>`);
            } else if (appello.tipo == "Scritto + Orale") {
                row.append(`<td><input type="text" id="input_dataScritto_appello_${appello.id}" value="${appello.dataScritto}"></td>`);
                row.append(`<td><input type="text" id="input_dataOrale_appello_${appello.id}" value="${appello.dataOrale}"></td>`);
            } else if (appello.tipo == "Orale") {
                row.append(`<td>-</td>`);
                row.append(`<td><input type="text" id="input_dataOrale_appello_${appello.id}" value="${appello.dataOrale}"></td>`);
            }
    
            row.append(`<td><input type="text" id="input_aula_appello_${appello.id}" value="Plesso di ${appello.aula.plesso} aula ${appello.aula.lettera}"></td>`);
            row.append(`<td>${appello.tipo}</td>`);
            row.append(`<td>${appello.sessione}</td>`);
            
            tabella.append(row);
        });
    }
    
    //Aggiorno la pagina
    $(function() {
    
        //gestione del submit del form con validazione lato client e invio AJAX
        $("#form_tabella_appelli").on("submit", async function(e) {
            e.preventDefault();
            $("#modificaError").hide().text("");
            let messaggioErrore = "";

            if (cal.calendario.arrAppelli.length == 0) { //caso nessun appello
                messaggioErrore = "Non sono presenti appelli, non puoi modificare un calendario vuoto! ";
                alert(`Errore nella conferma del calendario: ${messaggioErrore}`);
                location.reload();
            }
            else { //caso in cui sono presenti appelli
                let ciSonoErrori = false;
                let ciSonoModifiche = false;
            
                //controllo ciascun appello nella tabella
                for (let i = 0; i < cal.calendario.arrAppelli.length; i++) {
                    let appello = cal.calendario.arrAppelli[i];
                    var id = appello.id;
                    var dataScritto;
                    var dataOrale;
        
                    if (appello.tipo === "Scritto") {
                        dataScritto = $(`#input_dataScritto_appello_${id}`).val().trim();
                        dataOrale = "";
                    }
                    else if (appello.tipo === "Orale") {
                        dataScritto = "";
                        dataOrale = $(`#input_dataOrale_appello_${id}`).val().trim();
                    }
                    else { //appello.tipo === "Scritto + Orale" 
                        dataScritto = $(`#input_dataScritto_appello_${id}`).val().trim();
                        dataOrale = $(`#input_dataOrale_appello_${id}`).val().trim();
                    }
                    
                    var aula = $(`#input_aula_appello_${id}`).val().trim();
                    let aulaOriginale = `Plesso di ${appello.aula.plesso} aula ${appello.aula.lettera}`;
                    
                    //recupero la sessione legata all'appello corrente
                    let sessione;
                    try {
                        const response = await fetch(`/getDateSessioni?id=${id}`);
                        const data = await response.json();
                        console.log(data);
                        if (data.success) 
                            sessione = data.sessione;
                        else
                            throw new Error(`sessione relativa all'appello ${id} non trovata!`); 
                    }
                    catch(error) {
                        ciSonoErrori = true;
                        console.error("FETCH ERROR: ", error); 
                    }
                        

                    //verifica che ci siano state modifiche all'appello
                    if ((appello.tipo === "Scritto" && dataScritto != appello.dataScritto) || (appello.tipo === "Orale" && dataOrale != appello.dataOrale) || ((appello.tipo === "Scritto + Orale" && (dataScritto != appello.dataScritto || dataOrale != appello.dataOrale))) || (aula != aulaOriginale)) {
                        
                        let tipo = appello.tipo;
                        let tmp;
                        //verifica (lato client) che le modifiche all'appello siano valide 
                        try {
                            tmp = await validaModificaAppello({tipo, id, dataScritto, dataOrale, aula, sessione});
                        }
                        catch(error) {
                            tmp = { valid: false, modificaAppelloError: error.message };
                            console.error("ERROR: ", error); 
                        }

                        let {valid, modificaAppelloError} = tmp;
                        
                        messaggioErrore += modificaAppelloError;
        
                        if (!valid) //caso modifiche all'appello non valide
                            ciSonoErrori = true;
                        else { //modifico l'appello nel calendario modificato
                            ciSonoModifiche = true;
                            cal.calendario.arrAppelli[i].dataScritto = dataScritto;
                            cal.calendario.arrAppelli[i].dataOrale = dataOrale;
                            
                            let aulaRegex = /^Plesso di (.+) aula ([A-Z])$/;
                            let match = aula.match(aulaRegex);
                            let plesso = match[1]; 
                            let lettera = match[2];
                            cal.calendario.arrAppelli[i].aula.plesso = plesso;
                            cal.calendario.arrAppelli[i].aula.lettera = lettera;
                        }
                    }
                }
        
                let modificaEffettuata = true;

                console.log(cal.calendario.arrAppelli);
        
                //se tutte le validazioni sono state superate con successo e senza errori, e se ci sono state modifiche al calendario
                //allora modifico effettivamente il calendario inviando i dati
                if (!ciSonoErrori && ciSonoModifiche) {
                    try {
                        const response = await fetch('/modificaCalendario', {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/json"
                            },
                            body: JSON.stringify({ calendario: cal.calendario })
                        });
        
                        const data = await response.json();
        
                        if (!response.ok) {
                            const serverMsg = data?.error?.message || "Errore nella modifica del calendario!";
        
                            if (serverMsg.includes("Date modificate errate")) {
                                throw new Error("Non puoi inserire più appelli di insegnamenti dello stesso anno del corso e appartenenti allo stesso corso nello stesso giorno!");
                            }
        
                            throw new Error(serverMsg);
                        }
        
                        if (!data.success) {
                            throw new Error("Errore: Modifica non riuscita per motivi sconosciuti.");
                        }
        
                        console.log("Modifica effettuata:", data);
        
                    } catch (err) {
                        modificaEffettuata = false;
                        messaggioErrore += err.message + " ";
                        alert(`Errore nella modifica del calendario: ${messaggioErrore}`);
                        location.reload();
                        console.error("ERROR: ", err); }
                } else {
                    modificaEffettuata = false;
                }

                //se tutte le validazioni sono state superate con successo e senza errori, 
                //confermo effettivamente il calendario appena modificato inviando i dati 
                if (!ciSonoErrori && (modificaEffettuata || !ciSonoModifiche)) {
                    try {
                        let response = await fetch(`/confermaCalendario?id=${cal.calendario.Id}`);
                        const data = await response.json();
                        console.log(data);
                        if (data.success) {
                            alert(`Calendario approvato con successo!`);
                            location.href = `SchermataCorso.html?corso=${cal.calendario.Corso.toString()}`;
                        }
                    } catch (err) {
                        alert(`Errore nella conferma del calendario: ${err}`);
                        location.reload();
                        console.error("ERROR: ", err);
                    }
                }
                else {
                    alert(`Errore nella conferma del calendario: ${messaggioErrore}`);
                    location.reload();
                }
            }
        });
    });
})()