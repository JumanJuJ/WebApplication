<?php

class Proposta {
public $date;
public $id;
public $appelloId;
public $dataOrale;
public $preferenza;
public function __construct($id, $AppelloId, $preferenza, $date = null, $dataOrale = null)
    {
        if ($date === null && $dataOrale === null) {
            //http_response_code(400);

            throw new Exception("Devi passare almeno una data");
        }
        $this->id = $id;
        $this->appelloId = $AppelloId;
        $this->preferenza = $preferenza;
        $this->date = $date;
        $this->dataOrale = $dataOrale;


    }

    
    public function getId() {
        return $this->id;
    }

    public function getDate() {
        return $this->date;
    }

    public function getAppelloId() {
        return $this->appelloId;
    }

    public function getPreferenza() {
        return $this->preferenza;
    }

    public function getDataOrale() {
        return $this->dataOrale;
    }

    public function setDate($date) {
        $this->date = $date;
    }

    public function getDataAlg() {
        if ($this->date !== null) { //tipo 1 e 3
            return $this->date;
        }
        if ($this->dataOrale !== null) { //tipo2
            return $this->dataOrale;
        }
        throw new Exception("Error");
    }


}


?>