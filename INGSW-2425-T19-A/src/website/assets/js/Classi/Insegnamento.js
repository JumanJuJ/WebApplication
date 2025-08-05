export class Insegnamento {
    constructor(id, nome) {
        this.id = id;
        this.nome = nome;
    }

    renderInsegnamento() {
        return (
            `
            <div class="classe">
                <a href="SchermataAppelli.html?insegnamento=${this.id.toString()}">${this.nome}</a>
            </div>
            `
        );
    }
}