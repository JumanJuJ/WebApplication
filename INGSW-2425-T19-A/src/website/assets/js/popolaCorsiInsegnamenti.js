import { Corso } from "./Classi/Corso.js";
import { Insegnamento } from "./Classi/Insegnamento.js";
import "./jQuery/jquery.js"

export function buildCorsi(data) {
    if (data == null) {
        throw new TypeError("Dati non validi: data è null o undefined");
    }

    if (!Object.prototype.hasOwnProperty.call(data, "corso")) {
        throw new TypeError("Dati non validi: manca la proprietà 'corso'");
    }

    if (data.corso == null) {
        return;
    }

    if (!Array.isArray(data.corso)) {
        throw new TypeError("Dati non validi: corso non è un array");
    }

    if (data.corso.length === 0) {
        return;
    }

    const container = $("#corsi_insegnamenti");

    container.append($('<h2>Corso di studio:</h2>'));

    data.corso.forEach(item => {
        const rawId = item.id;
        const isValidId =
            (typeof rawId === "number" && rawId > 0) ||
            (typeof rawId === "string" && /^\d+$/.test(rawId) && Number(rawId) > 0);
        if (!isValidId) {
            throw new TypeError(`ID non valido (${rawId})`);
        }

        if (typeof item.nome !== "string" || !/^[A-Za-z ]+$/.test(item.nome)) {
            throw new TypeError(`Nome non valido (${item.nome})`);
        }

        const corso = new Corso(Number(rawId), item.nome, null, null);
        container.append($(corso.renderCorso()));
    });
}


export function buildInsegnamenti(data) {
    const container = $("#corsi_insegnamenti");

    if (!Array.isArray(data.insegnamenti)) {
        throw new TypeError("Dati non validi: manca la proprietà 'insegnamenti' come array");
    }
    if (data.insegnamenti.length > 0) {
        container.append($(`<h2 class="tuoiinsegnamenti">I tuoi insegnamenti:</h2>`));
    }

    data.insegnamenti.forEach(item => {
        if (typeof item.id !== "number" || item.id <= 0) {
            throw new TypeError(`ID insegnamento non valido (${item.id})`);
        }
        if (typeof item.nome !== "string" || !/^[A-Za-z ]+$/.test(item.nome)) {
            throw new TypeError(`Nome insegnamento non valido (${item.nome})`);
        }

        const insegnamento = new Insegnamento(item.id, item.nome);
        container.append($(insegnamento.renderInsegnamento()));
    });
}


try {
  const response = await fetch(`/getCorsi`);
  const data = await response.json();
  console.log(data);
  buildCorsi(data);
} catch(error) {
  console.error("FETCH ERROR:", error);
}

try {
  const response = await fetch(`/getInsegnamenti`);
  const data = await response.json();
  console.log(data);
  buildInsegnamenti(data);
} catch(error) {
  console.error("FETCH ERROR:", error);
}