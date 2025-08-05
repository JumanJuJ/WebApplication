//Passiamo questo wrapper per Dependency Injection per rendere possibile la modifica nei test

export class DIUtils {
    reloadPage() {
        location.reload();
    }

    alert(message) {
        this.alert(message);
    }
}

export async function fetch_wrapper(url) {
    return await fetch(url);
}