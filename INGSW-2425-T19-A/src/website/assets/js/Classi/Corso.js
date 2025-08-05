export class Corso {
    constructor(id, nome, durata, insegnamenti) {
        this.id = id;
        this.nome = nome;
        this.durata = durata;
        this.insegnamenti = insegnamenti;
    }

    renderCorso() {
        return (
            `
            <div class="classe">
                <a href="SchermataCorso.html?corso=${this.id.toString()}">${this.nome}</a>
            </div>
            `
        );
    }
}