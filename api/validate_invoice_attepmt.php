<?php
$admitted_user_types = ['Estudiante', 'Cajero', 'Super', 'Administrador'];
include_once '../utils/Auth.php';
include_once '../utils/Validator.php';

session_start();

$error = '';
if(Auth::UserLevelIn($admitted_user_types) === false)
    $error = 'Permiso denegado. Cierre sesión e inicie nuevamente';

if($error === ''){
    $inputJSON = file_get_contents('php://input');
    $post = json_decode($inputJSON, TRUE);
    
    if($post === NULL){
        $error = 'POST vacío';
    }
}

if($error === ''){
    $mandatory_fields = [
        'intents',
        'account_id',
    ];

    foreach($mandatory_fields as $field){
        if(!isset($post[$field])){
            $error = 'No se recibió el campo "' . $field . '"';
            break;
        }
    }
}

if($error === ''){
    if(Validator::ValueIsInteger($post['account_id']) === false)
        $error = 'Id de cliente inválido';
}

if($error === ''){
    include_once '../models/account_model.php';
    $account_model = new AccountModel();

    $target_account = $account_model->GetAccount($post['account_id']);
    if($target_account === false)
        $error = 'Cliente no encontrado';
}

if($error === ''){
    include_once '../models/invoice_model.php';
    $invoice_model = new InvoiceModel();

    $result = $invoice_model->ValidateInvoiceAttempt($post['intents'], $target_account);
    if(is_string($result))
        $error = $result;
}

if($error === ''){
    $response = [
        'status' => true
    ];
}
else{
    $response = [
        'status' => false,
        'message' => $error
    ];
}

//$response = ['status' => false, 'message' => 'Kkkkk'];
$json_data = json_encode($response, JSON_UNESCAPED_UNICODE); // Para que acepte las tildes
header('Content-Type: application/json');
echo $json_data;
exit;