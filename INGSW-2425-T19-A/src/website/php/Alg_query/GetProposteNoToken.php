<?php
function getProposteNoToken($appelloId) {
    require_once __DIR__ . '/../Classi/Proposta.php';

    if (!isValidId($appelloId)) {
        ErrorHandler::badRequest("Appello non corretto");
        return;
    }



    try {
        $db = DbConnection::getInstance();
        $connection = $db->getNewConnection();

        $sql = "SELECT Proposte.Id, Proposte.Appello, Proposte.Preferenza, Proposte.DataProposta, Proposte.DataOrale
         FROM Proposte
         WHERE 
         Proposte.Appello = :appelloId;"; 

        $stmt = $connection->prepare($sql);
       $stmt->bindParam(':appelloId', $appelloId, PDO::PARAM_INT);

        $stmt->execute();

        $proposte = []; 

        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $proposte[] = new Proposta($row['Id'],  $row['Appello'], $row['Preferenza'],$row['DataProposta'], $row['DataOrale']);
        }
        if (count($proposte) > 0) {
            http_response_code(200); 
            return $proposte;
            } else 
            {
                ErrorHandler::badRequest("Proposte richieste non presenti o non soddisfano i requisiti necessari ");
                return;
            }



    } catch (Exception $e) {
        http_response_code(500);
        echo json_encode(["message" => "Internal Server Error", "error" => $e->getMessage()]);

        return [];
    }
}
?>
