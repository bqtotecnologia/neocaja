<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

include_once '../models/bank_model.php';
$bank_model = new BankModel();

$error = '';
$target_bank = false;

$id = Validator::ValidateRecievedId('id', 'POST');
if(is_string($id))
    $error = $id;

if($error === ''){
    $target_bank = $bank_model->GetIUJOBank($id);
    if($target_bank === false)
        $error = 'Banco no encontrado';
}

if($error === ''){
    if($bank_model->BankIsDeletable($id) === false)
        $error = 'El banco que está intentando borrar ya está presente en uno o más pago móviles, puntos de venta o métodos de pago de factura, por lo tanto, no se puede borrar';
}

if($error === ''){
    $deleted = $bank_model->DeleteBank($target_bank['id']);
    if($deleted === false)
        $error = 'Hubo un error al intentar borrar el banco';
}

if($error === ''){
    $action = "Borró el banco recaudador de número de cuenta " . $target_bank['account_number'];
    $bank_model->CreateBinnacle($_SESSION['neocaja_id'], $action);
    header("Location: ../views/tables/search_bank.php?message=Banco borrado exitosamente");
}
else{
    if($target_bank === false)
        header("Location: ../views/tables/search_bank.php?error=$error");
    else
        header("Location: ../views/forms/bank_form.php?error=$error&id=" . $target_bank['id']);
}
exit;