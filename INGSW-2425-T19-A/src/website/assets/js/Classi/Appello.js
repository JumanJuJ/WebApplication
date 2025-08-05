export class Appello {
    constructor(id, insegnamento, data, aula, tipo, sessione, orale_associato) {
        this.id = id;
        this.insegnamento = insegnamento;
        this.data = data;
        this.aula = aula;
        this.tipo = tipo;
        this.sessione = sessione;
        this.orale_associato = orale_associato;
    }

    proposte = Array();

    getProposte() {
        fetch(`actions/getProposte?${this.id}.php`)
        .then((response) => {
            return response.json();
        })
        .then(data => {
            console.log(data);
            return data;
        })
        .catch((error) => console.error("FETCH ERROR:", error));
    }

}