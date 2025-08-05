<?php
class Corso{
    public $nome;
    public $id;
    public $durata;
    public $arr_Insegnamenti = [];


    public function __construct($id, $nome, $durata, $Arr_Insegnamenti = [])
    {
        $this->id = $id;
        $this->nome = $nome;
        $this->durata = $durata;
        $this->arr_Insegnamenti = $Arr_Insegnamenti;
        
    }

    public function getNome(){
        return $this->nome;
    }

    public function getId(){
        return $this->id;
    }

    public function getArr_Insegnamenti(){
        return $this->arr_Insegnamenti;
    }

    public function getDurata(){
        return $this->durata;
    }

    public function setProposta(array $arr_Insegnamenti){
        $this->arr_Insegnamenti = $arr_Insegnamenti;

    }

}
?>