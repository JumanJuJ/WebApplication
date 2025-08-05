<?php

class Appelli {
    public $id;
    public $insegnamento;
    public $nomeInsegnamento;
    public $dataScritto;
    public $dataOrale;
    public $aula;
    public $tipo;
    public $sessione;
    public $stato;

    public function __construct($id, $ins, $nome_ins, $type, $session, $stato, $dataScritto = null, $dataOrale = null, $aula = null) {
     
        if ($type !== 'Scritto' && $type !== 'Orale' && $type !== 'Scritto + Orale')  {
            //http_response_code(400);
            throw new Exception('Tipo non valido');

        }   
             
        if (!in_array($stato, ['Definitivo', 'Temporaneo'])) {
           // http_response_code(400);
            throw new Exception('Stato non valido');
        }
            
        $this->id = $id;
        $this->insegnamento = $ins;
        $this->nomeInsegnamento = $nome_ins;
        $this->tipo = $type;
        $this->sessione = $session;
        $this->stato = $stato;
        $this->dataScritto = $dataScritto;
        $this->dataOrale = $dataOrale;
        $this->aula = $aula;
    }

    public function getId() {
        return $this->id;
    }

    public function getInsegnamento() {
        return $this->insegnamento;
    }

    public function getInsegnamentoNome() {
        return $this->nomeInsegnamento;
    }

    public function getDataScritto() {
        return $this->dataScritto;
    }

    public function getDataOrale() {
        return $this->dataOrale;
    }

    public function getAula() {
        return $this->aula;
    }

    public function getTipo() {
        return $this->tipo;
    }

    public function getSessione() {
        return $this->sessione;
    }

    public function getStato() {
        return $this->stato;
    }

    public function setStato($stato) {
        if (!in_array($stato, ['Definitivo', 'Temporaneo'])) {
            throw new Exception('Stato non valido');
        }
        $this->stato = $stato;
    }

    public function setAula($aula) {
        $this->aula = $aula;
    }
    public function setTipo($tipo) {
        if (!in_array($tipo, ['Scritto', 'Orale', 'Scritto + Orale'])) {
            throw new Exception('Tipo non valido');
        }
        $this->tipo = $tipo;
    }

    public function toArray() {
        return [
            'id' => $this->id,
            'insegnamento' => $this->insegnamento,
            'nomeInsegnamento' => $this->nomeInsegnamento,
            'dataScritto' => $this->dataScritto,
            'dataOrale' => $this->dataOrale,
            'aula' => [
                'id' => $this->aula->id,
                'plesso' => $this->aula->plesso,
                'lettera' => $this->aula->lettera,
                'stato' => $this->aula->stato
            ],
            'tipo' => $this->tipo,
            'sessione' => $this->sessione,
            'stato' => $this->stato
        ];
    }
    

}
    

?>
