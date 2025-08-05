(function() {
    let tests = [];
    let testsMustFail = [];

    window.assert = function(condition, message = "Asserzione fallita") {
        if (!condition) {
            throw new Error(message);
        }
    }

    window.test = function(nome, funzione) {
        tests.push({ nome, funzione });
    }

    window.testMustFail = function(nome, funzione) {
        testsMustFail.push({ nome, funzione });
    }

    window.runTests = async function() {
        console.log(`Esecuzione dei ${tests.length} test che devono passare...`)
        
        let passati = 0;
        let falliti = 0;

        for (const { nome, funzione } of tests) {
            try {
                await funzione();
                console.log(
                    `%c✅ Test "${nome}": PASSATO`,
                    'color: green; font-weight: bold;'
                );
                ++passati;
            } catch (e) {
                console.error(
                    `%c❌ Test "${nome}": FALLITO\n➡️ Errore: ${e.message}`,
                    'color: red; font-weight: bold;'
                );
                ++falliti;
            }
        };

        console.log(`Risultati: ${passati} test passati, ${falliti} test ${falliti != 1 ? "falliti" : "fallito"}`);
    }

    window.runTestsThatMustFail = async function() {
        console.log(`Esecuzione dei ${testsMustFail.length} test che devono fallire...`)

        let passati = 0;
        let falliti = 0;

        for (const { nome, funzione } of testsMustFail) {
            try {
                await funzione();
                console.error(
                    `%c❌ Test "${nome}": FALLITO`,
                    'color: red; font-weight: bold;'
                );
                ++falliti;
            } catch (e) {
                console.log(
                    `%c✅ Test "${nome}": PASSATO`,
                    'color: green; font-weight: bold;'
                );
                ++passati;
            }
        };

        console.log(`Risultati: ${passati} test passati, ${falliti} test ${falliti != 1 ? "falliti" : "fallito"}`);
    }

    window.beginTesting = async function() {
        await runTests();
        console.log('\n');
        await runTestsThatMustFail();
        return;
    }
})();