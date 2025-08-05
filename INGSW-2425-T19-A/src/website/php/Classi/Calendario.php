<?php
class Calendario{

    public $id;
    public $arrAppelli=[];
    public $corso;
    public $anno;
    public $stato;

    public function __construct($id,  $stato, $corso, $anno, $arrAppelli = []) {
        
        if ($stato !== 'Confermato' && $stato !== 'NonConfermato') {
           // http_response_code(400);
            throw new Exception('Tipo non corretto');
        }
            
        $this->id = $id;
        $this->stato = $stato;
        $this->corso = $corso;
        $this->anno = $anno;
        $this->arrAppelli = $arrAppelli;

    }

    public function getId(){
        return $this->id;
    }

    public function getArrAppelli(){
        return $this->arrAppelli;
    }

    public function getCorso(){
        return $this->corso;
    }

    public function getAnno(){
        return $this->anno;
    }

    public function getStato(){
        return $this->stato;
    }

}



?>