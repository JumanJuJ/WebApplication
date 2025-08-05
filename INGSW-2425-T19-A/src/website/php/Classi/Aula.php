<?php

class Aula {
    public $id;
    public $plesso;
    public $lettera;
    public $stato;


public function __construct($Id, $Plesso, $Lettera, $Stato) {
    if ($Stato !== 'Libera' && $Stato !== 'Occupata') {
    //http_response_code(400);
        throw new Exception('Tipo non valido');
      }
    $this->id = $Id;
    $this->plesso = $Plesso;
    $this->lettera = $Lettera;
    $this->stato = $Stato;
}

public function getId() {
    return $this->id;
}

public function getPlesso() {
    return $this->plesso;
}

public function getLettera() {
    return $this->lettera;
}

public function getStato() {
    return $this->stato;
}


}

?>