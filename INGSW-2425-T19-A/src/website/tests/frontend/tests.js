import '../../assets/js/jQuery/jquery.js';

export function initDOM() {
    let testingDiv = $(`#testing_div`);

    testingDiv.append($(`<div id="corsi_insegnamenti"></div>`));
    testingDiv.append($(`<div id="test_calendario"></div>`));
    testingDiv.append($(`<div id="contenitore_calendari"></div>`));
}

//Svuotare certi elementi prima di ogni test per evitare che interagiscano tra di loro 
export function resetDOM() {
    $('#corsi_insegnamenti').html('');
    $('#test_calendario').html('');
    $(`#contenitore_calendari`).html('');
};

initDOM();


