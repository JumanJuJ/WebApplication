import { DIUtils } from "../DIUtils.js";

export class Calendario {
    constructor(id, appelli, anno, mese = 1, isProposta = false, utils = new DIUtils()) {
        this.id = id;
        this.anno = Number.isInteger(anno) ? anno : 1970;
        this.mese = Number.isInteger(mese) && mese > 0 && mese < 13 ? mese : 1;
        this.appelli = typeof appelli === "string" ? JSON.parse(appelli) : appelli;
        this.insegnamenti = this.mappaInsegnamentiColori(this.appelli);
        this.isProposta = isProposta;
        this.utils = utils
    }

    //Recupera gli insegnamenti e assegna a ciascuno un colore 
    mappaInsegnamentiColori(appelli) {
        const mappa = {};
        const unici_insegnamenti = [...new Set(appelli.map(a => a.nomeInsegnamento))]; //Condizione per aggirare un'inconsistenza dei nomi del backend in attesa di un fix
        const total = unici_insegnamenti.length;

        unici_insegnamenti.forEach((nome, index) => {
            const hue = Math.floor((360 / total) * index);
            const color = `hsl(${hue}, 70%, 60%)`;
            mappa[nome] = color;
        });

        return mappa;
    }

    //Restituisce gli appelli corrispondenti alla proprietà mese
    filtraAppelliPerMese() {
        return this.appelli.filter(appello => {
            const dateStr = appello.dataScritto || appello.dataOrale;
            if (!dateStr) return false;

            const date = new Date(dateStr);
            return date.getFullYear() === this.anno && (date.getMonth() + 1) === this.mese;
        });
    }

    getNomeMese(mese) {
        const mesi = [
            "Gennaio", "Febbraio", "Marzo", "Aprile", "Maggio", "Giugno",
            "Luglio", "Agosto", "Settembre", "Ottobre", "Novembre", "Dicembre"
        ];
        return mesi[mese - 1];
    }

    modificaCalendario() {
        let calendarioDaModificare = {
            id: this.id,
            anno: this.anno,
            appelli: this.appelli
        };

        sessionStorage.setItem('Calendario da modificare', JSON.stringify(calendarioDaModificare));

        window.location.href = 'SchermataModificaCalendario.html';
    }

    async approvaCalendario() {
        let response = await fetch(`/confermaCalendario?id=${this.id}`);
        if (!response.ok) {
            
            alert(`ERRORE: ${response.status}`)
        } else {
            this.isProposta = false;
            
            alert(`Calendario approvato con successo!`)
            this.utils.reloadPage();
        }
        return;
    }

    refresh(direction) {
        let html = document.getElementById(`div_calendario_${this.id}`);

        if (!html) {
            console.log(`div_calendario_${this.id} non trovato`);
            return;
        }


        if (direction && this.mese < 12) {
            ++this.mese;
            html.innerHTML = this.build();
            this.attachButtons();
            return;
        }

        if (!direction && this.mese > 1) {
            --this.mese;
            html.innerHTML = this.build();
            this.attachButtons();
            return;
        }

        //refresh senza cambiare il giorno
        if (this.mese <= 1 || this.mese >= 12) {
            html.innerHTML = this.build();
            this.attachButtons();
            return;
        }

        html.innerHTML = `<div>Errore nella renderizzazione del calendario</div>`;
        return;
    }

    buildElementoAppello(colore, appello) {

        let orario = (appello.dataScritto) ? new Date(appello.dataScritto) :  new Date(appello.dataOrale)
        let ora = orario.getHours();
        let minuto = orario.getMinutes();
        if (minuto.toString().length !== 1)
            orario = `${ora}:${minuto}`;
        else 
            orario = `${ora}:0${minuto}`;

        return `
        <div class="appello" style="background-color: ${colore};" title="${appello.tipo}">
            ${appello.nomeInsegnamento}<br>
            Ore ${orario}<br>
            ${appello.tipo}<br>
            Plesso di ${appello.aula.plesso} Aula ${appello.aula.lettera}
        </div>
        `;
    }

    //Restituisce l'HTML da renderizzare
    build() {
        const giorniSettimana = ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom'];
        const primoGiorno = new Date(this.anno, this.mese - 1, 1);
        const giorniNelMese = new Date(this.anno, this.mese, 0).getDate();
        const inizioSettimana = (primoGiorno.getDay() === 0) ? 6 : primoGiorno.getDay() - 1; //Shiftato per iniziare il lunedì anzichè domenica

        const appelliDelMese = this.filtraAppelliPerMese();
        const eventiPerGiorno = {};

        appelliDelMese.forEach(appello => {
            const dateStr = appello.dataScritto || appello.dataOrale;
            const giorno = new Date(dateStr).getDate();
            if (!eventiPerGiorno[giorno]) eventiPerGiorno[giorno] = [];
            eventiPerGiorno[giorno].push(appello);
        });

        //Intestazione
        let html = `
        <div id="div_calendario_${this.id}" class="calendario" >
            <div class="calendario-header">
                <h2>${this.getNomeMese(this.mese)} ${this.anno}</h2>
                <div class="calendario-nav">
                    <button id="freccia_indietro_${this.id}" class="prev-month" >◀</button>
                    <button id="freccia_avanti_${this.id}" class="next-month" >▶</button>
                </div>
            </div>
            <div class="griglia-giorni-settimana">
            ${giorniSettimana.map(day => `<div class="giorno-settimana">${day}</div>`).join('')}
            </div>
            <div class="griglia-calendario">
        `;

        //Celle vuote prima del giorno 01
        for (let i = 0; i < inizioSettimana; i++) {
            html += `<div class="giorno vuoto"></div>`;
        }

        //Celle fino all'ultimo giorno del mese
        for (let giorno = 1; giorno <= giorniNelMese; giorno++) {
            html += `<div class="giorno">`;
            html += `<div class="data">${giorno}</div>`;

            if (eventiPerGiorno[giorno]) {
                eventiPerGiorno[giorno].forEach(appello => {
                    const colore = this.insegnamenti[appello.nomeInsegnamento];
                    html += this.buildElementoAppello(colore, appello);
                });
            }

            html += `</div>`; //cella
        }

        html += `</div>`; //griglia-calendario

        if (this.isProposta) {
            html += 
                `<div id="pulsanti_proposta_calendario">
                    <button id="modifica_proposta_calendario_${this.id}" class="proposta_calendario_button">Modifica Calendario</button> 
                    <button id="approva_proposta_calendario_${this.id}" class="proposta_calendario_button">Approva Calendario</button>
                </div>`;
        }

        html += `</div>`; //calendario

        return html;
    }

    attachButtons() {
        const tastoAvanti = document.querySelector(`#freccia_avanti_${this.id}`);
        const tastoIndietro = document.querySelector(`#freccia_indietro_${this.id}`);
        const tastoModifica = document.querySelector(`#modifica_proposta_calendario_${this.id}`);
        const tastoApprova = document.querySelector(`#approva_proposta_calendario_${this.id}`);

        if (tastoAvanti && tastoIndietro) {
            tastoAvanti.addEventListener('click', () => this.refresh(true));
            tastoIndietro.addEventListener('click', () => this.refresh(false));
        } else {
            console.error('Pulsanti non trovati');
        }

        if (tastoModifica && tastoApprova) {
            tastoModifica.addEventListener('click', () => this.modificaCalendario());
            tastoApprova.addEventListener('click', () => this.approvaCalendario());
        } else {
            if(this.isProposta) {
                console.error('Pulsanti non trovati');
            }
        }
    }
}