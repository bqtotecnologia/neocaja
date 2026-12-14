 <?php
    include_once '../models/api_config_model.php';
    $bank_api = new ApiConfigModel();

    $to_send = [
        'referencia' => '123456789012',
        'fecha' => '02/12/2026',
        'banco' => '0104',
        'telefonoP' => '584163467008',
        'monto' => 15000.23,
    ];


    $jsonData = json_encode($to_send);
    $encryptedJson = $bank_api->EncryptToAES128($jsonData);

    echo 'JSON encriptado <br>';

    $data = [
        'ht' => $bank_api->credentials['vdc_ht'],
        'dt' => $encryptedJson
    ];
    

    $url = 'https://cb.venezolano.com/rs/verifyP2C';
    //$url = 'https://200.35.106.250/rs/verifyP2C';
    echo 'Comenzando envío del JSON<br>';

    $curl = curl_init($url);
    curl_setopt($curl, CURLOPT_HEADER, false);
    curl_setopt($curl, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($curl, CURLOPT_HTTPHEADER, array("Content-type: application/json"));
    curl_setopt($curl, CURLOPT_POST, true);
    curl_setopt($curl, CURLOPT_POSTFIELDS, $data);

    $json_response = curl_exec($curl);

    curl_close($curl);
    $response = json_decode($json_response, true);
    echo 'Respuesta recibida: <br>';
    var_dump($response);

    /*
    {
    }
    dt: {
        "referencia": (Referencia del pago móvil. Máximo de 12 caracteres, por lo que se debe tomar los últimos 12 digitos en caso de tener más. No es necesario rellenar con ceros a la izquierda en caso de ser menor),
        "fecha": (Fecha del pago en formato DD/MM/YYYY),
        “banco”: (Codigo del banco. Ej: 0104),
        “telefonoP”: (Número de teléfono del pagador),
        “monto”: (Monto del pago),
        “processPayment” (opcional): (Indicador que se envía cuando se quiere que el pago sea marcado para que vuelva a ser utilizada la referencia. Se debe enviar el valor “1” cuando se quiera procesar el pago),
        “pagador” (opcional): (Nombre del pagador),
        }
    */
    ?>