<?php
class Insegnamenti{
    public $id;
    public $nome;
    public $anno;

    public function __construct($id, $nome, $anno = null) {
        $this->id = $id;
        $this->nome = $nome;
        $this->anno = $anno;
    }
       public function getId() {
        return $this->id;
    }

    public function getNome() {
        return $this->nome;
    }

    public function getAnno() {
        return $this->anno;
    }
}



?>