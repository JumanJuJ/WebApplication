<?php
class Sessione {
    public $id;
    public $inizio;
    public $fine;
    public $stato;

    public function __construct($id, $inizio, $fine, $stato)
    {
        if ($stato !== 'Attiva' && $stato !== 'Disattiva') {
            http_response_code(400);
            throw new Exception('Tipo non corretto');
        }
        $this->id = $id;
        $this->inizio = $inizio;
        $this->fine = $fine;
        $this->stato = $stato;
    }

    public function getId(){
        return $this->id;
    }

    public function getInizio(){
        return $this->inizio;
    }

    public function getFine(){
        return $this->fine;
    }

    public function getStato(){
        return $this->stato;
    }
}





?>