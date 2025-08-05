<?php

class ErrorHandler {

    public static function badRequest($message = null) {
        http_response_code(400);
        echo json_encode(array(
            "success" => false,
            "error" => array(
            "code" => 400,
            "message" => "bad request. " . $message
            
        )));
    }

    public static function unauthorizedAccess($message = null) {
        http_response_code(401);
        echo json_encode(array(
            "success" => false,
            "error" => array(
            "code" => 401,
            "message" => "Unauthorized Access or Wrong Credentials. " . $message
        )));
    }

    public static function forbidden($message = null) {
        http_response_code(403);
        echo json_encode(array(
            "success" => false,
            "error" => array(
            "code" => 403,
            "message" => "Forbidden. " . $message
        )));
    }


    public static function notFound($message = null) {
        http_response_code(404);
        echo json_encode(array(
            "success" => false,
            "error" => array(
            "code" => 404,
            "message" => "Risorsa non trovata. " . $message
        )));
    }


    public static function internalServerError($message = null) {
        http_response_code(500);
        echo json_encode(array(
            "success" => false,
            "error" => array(
            "code" => 500,
            "message" => "Internal Server Error. " . $message
        )));
    }
}

?>