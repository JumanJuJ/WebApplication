<?php
session_start();

$uri = parse_url($_SERVER['REQUEST_URI'])["path"];
$uri_parts = explode('/', trim($uri, '/'));
$action = isset($uri_parts[0]) ? $uri_parts[0] : null;

if (!isset($_SESSION["user_id"]) && $action !== "login") {
    header("Location: pages/SchermataLogin.html");
    exit();
} else if ($action == "login") {
    if (isset($_POST["email"]) && isset($_POST["password"])) {
        $username = $_POST["email"];
        $password = $_POST["password"];
        include("php/Login.php");
        echo login($username, $password);
    } else {
        http_response_code(400);
        echo json_encode(["message" => "Bad Request"]);
    }
    exit();
}

$user = $_SESSION["user_id"];
$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        switch ($action) {
            case '':
                header("Location: pages/SchermataInsegnamenti.html");
                exit();

            case 'logout':
                session_destroy();
                header("Location: /pages/SchermataLogin.html");
                exit();

            case 'confermaCalendario':
                if (isset($_GET["id"])) {
                    $id = $_GET["id"];
                    include("php/ConfermaCalendario.php");
                    confermaCalendario($user, $id);
                } else {
                    http_response_code(400);
                    echo json_encode(["message" => "Bad Request"]);
                }
                break;

            case 'getAppelli':
                $insegnamento = isset($_GET["insegnamento"]) && $_GET["insegnamento"] !== '' ? $_GET["insegnamento"] : null;
                $corso = isset($_GET["corso"]) && $_GET["corso"] !== '' ? $_GET["corso"] : null;
                $sessione = isset($_GET["sessione"]) && $_GET["sessione"] !== '' ? $_GET["sessione"] : null;
                include("php/GetAppelli.php");
                $calendario = getAppelli($user, $insegnamento, $corso, $sessione);
                echo json_encode($calendario);
                break;

            case 'getCorsi':
                include("php/GetCorsi.php");
                $corsi = getCorsi($user);
                echo json_encode($corsi);
                break;

            case 'getInsegnamenti':
                include("php/GetInsegnamenti.php");
                $insegnamenti = getInsegnamenti($user);
                echo json_encode($insegnamenti);
                break;

            case 'getProposteCalendario':
            if (isset ($_GET["anno"])) {
                $anno = $_GET["anno"];
                include("php/GetProposteCalendario.php");
                $calendari = getProposteCalendario($user, $anno);
                echo json_encode($calendari);
                }
                break;

                case 'getCorsoCalendario':
                    if (isset ($_GET["id"])) {
                        $id = $_GET["id"];
                        include("php/HelpingFunctions.php");
                        $corsoCal = getCorsoCalendario($id);
                        echo json_encode($corsoCal);
                        }
                        break;
            

                case 'getCalendariConfermati':
                if (isset($_GET["anno"]) && $_GET["corso"]) {
                    $anno = $_GET["anno"];
                    $corso = $_GET["corso"];
                    include("php/GetCalendariConfermati.php");
                    $calendariConfermati = getCalendariConfermati($user, $anno, $corso);
                    echo json_encode($calendariConfermati);
                } else {
                    http_response_code(400);
                    echo json_encode(["message" => "Bad Request"]);

                }
                    break;

            case 'getProposte':
                if (isset($_GET["appello"])) {
                    $appello = $_GET["appello"];
                    include("php/GetProposte.php");
                    $proposte = getProposte($user, $appello);
                    echo json_encode($proposte);
                } else {
                    http_response_code(400);
                    echo json_encode(["message" => "Bad Request"]);
                }
                break;

            case 'getSessioni':
                include("php/GetSessioni.php");
                $sessioni = getSessioni($user);
                echo json_encode($sessioni);
                break;

                case 'getAula':
                    if (isset($_GET["plesso"]) && $_GET["lettera"]) {
                    include("php/HelpingFunctions.php");
                    $plesso = $_GET["plesso"];
                    $lettera = $_GET["lettera"];
                    $aula = getAulaModificata($plesso, $lettera);
                    echo json_encode($aula);
                    }
                    break;

                    case 'getDateSessioni':
                        if (isset($_GET["id"])) {
                        include("php/HelpingFunctions.php");
                        $id = $_GET["id"];
                        $sessione = getDateSessioni($id);
                        echo json_encode($sessione);
                        }
                        break;

            case 'whoami':
                include("php/WhoAmI.php");
                $identità = getIdentità($user);
                echo $identità;
                break;

            default:
                http_response_code(404);
                echo json_encode(["message" => "Action not found"]);
                break;
        }
        break;

    case 'POST':
        switch ($action) {
            case 'aggiungiProposta':
                if (isset($_POST["appello"]) && isset($_POST["preferenza"])) {
                    $appello = $_POST["appello"];
                    $preferenza = $_POST["preferenza"];
                    $data = isset($_POST["data"]) && $_POST["data"] !== '' ? $_POST["data"] : null;
                    $data_orale = isset($_POST["data_orale"]) && $_POST["data_orale"] !== '' ? $_POST["data_orale"] : null;

                    include("php/AggiungiProposta.php");
                    echo aggiungiProposta($user, $appello, $preferenza, $data, $data_orale);
                } else {
                    http_response_code(400);
                    echo json_encode(["message" => "Bad Request"]);
                }
                break;

            case 'modificaCalendario':
                include("php/ModificaCalendario.php");
                exit(modificaCalendario($user));

            default:
                http_response_code(404);
                echo json_encode(["message" => "Action not found"]);
                break;
        }
        break;

    case 'DELETE':
        switch ($action) {
            case 'rimuoviProposta':
                if (isset($_GET["id"])) {
                    $id = $_GET["id"];
                    include("php/RimuoviProposta.php");
                    echo rimuoviProposta($user, $id);
                } else {
                    http_response_code(400);
                    echo json_encode(["message" => "Bad Request"]);
                }
                break;

            default:
                http_response_code(404);
                echo json_encode(["message" => "Action not found"]);
                break;
        }
        break;

    default:
        http_response_code(404);
        echo json_encode(["message" => "Not Found"]);
        break;
}
?>