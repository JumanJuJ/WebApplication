/*
    Questo script si occupa di recuperare e mostrare il calendario specifico di un professore:
    esso deve contenere gli appelli di tutti gli insegnamenti del professore in questione.
*/

import "./jQuery/jquery.js"
import { Calendario } from "./Classi/Calendario.js";

function renderContainerPerCalendaro(anno) {
    return `
        <div id="calendario_${anno}" style="margin-bottom: 40px; background-color: #eee;" >
            <div id="titolo_${anno}" style="background-color: cyan;" >
                <h2 style="text-align:left; padding-left:5px;" >Calendario anno accademico ${anno - 1} - ${anno}</h2>
            </div>
            <div id="container_calendario_${anno}" class="container" ></div>
        </div>
    `;
}

async function getAppelliDelProfessore() {
  try {
    const response = await fetch(`/getAppelli`);
    const data = await response.json();
    return data.appelli.map(item => {
      const aulaObj = typeof item.aula === 'string'
        ? JSON.parse(item.aula)
        : item.aula;

      return {
        ...item,
        aula: aulaObj
      };
    });
  } catch (error) {
    console.error("FETCH ERROR:", error);
    return [];
  }
}

function renderCalendario(container, appelli, anno, mese) {
    let cal = new Calendario(0, appelli, anno, mese, false);
    container.append(cal.build());
    cal.attachButtons();
}

///////////////////////////////////
///////////////////////////////////
///////////////////////////////////

let oggi = new Date();
let anno = oggi.getMonth() > 8 ? oggi.getFullYear() + 1 : oggi.getFullYear();
let mese = new Date().getMonth() + 1;
let appelli = await getAppelliDelProfessore();
console.log(appelli[0]);

let container_html = renderContainerPerCalendaro(anno);
let section = $(`#container_mio_calendario`);
section.append(container_html);
let container = $(`#calendario_${anno}`);
renderCalendario(container, appelli, anno, mese);

