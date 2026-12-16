<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

$error = '';
$target_transfer = false;

if(empty($_POST)){
    $error = 'POST vacío';
}

$edit = isset($_POST['id']);
$form = false;
if($error === '' && $edit){
    $id = Validator::ValidateRecievedId('id', 'POST');
    if(is_string($id))
        $error = $id;
}

if($error === ''){
    include_once '../models/transfers_model.php';
    $transfer_model = new TransfersModel();

    if($edit){
        $target_transfer = $transfer_model->GetTransfer($id);
        if($target_transfer === false)
            $error = 'Pago móvil no encontrado';
    }
}

if($error === ''){
    include_once '../fields_config/transfers.php';
    $cleanData = Validator::ValidatePOSTFields($transferFields);
    if(is_string($cleanData))
        $error = $cleanData;
}

if($error === ''){
    include_once '../models/bank_model.php';
    $bank_model = new BankModel();

    $target_bank = $bank_model->GetIUJOBank($cleanData['bank']);
    if($target_bank === false)
        $error = 'Banco no encontrado';
}

if($error === ''){
    include_once '../utils/phones_and_letters.php';
    if(!in_array($cleanData['phone_prefix'], $phone_prefix))
        $error = 'El prefijo de teléfono "' . $cleanData['phone_prefix'] . '" es inválido';
}

if($error === ''){
    if(!in_array($cleanData['document_letter'], $document_letters))
        $error = 'La letra de documento "' . $cleanData['document_letter'] . '" es inválida';
}

// Creating / updating the mobile_payment
if($error === ''){
    $cleanData['require_bank'] = intval(isset($_POST['require_bank']));
    $cleanData['require_ref'] = intval(isset($_POST['require_ref']));
    $cleanData['require_date'] = intval(isset($_POST['require_date']));
    $cleanData['require_price'] = intval(isset($_POST['require_price']));
    $cleanData['active'] = intval(isset($_POST['active']));  
    
    if($edit){
        $updated = $transfer_model->SimpleUpdate('transfers', $cleanData, $cleanData['id']);
        
        if($updated === false)
            $error = 'Hubo un error al intentar actualizar la cuenta para transferencias';
    }
    else{
        $created = $transfer_model->CreateTransfer($cleanData);
        if($created === false)
            $error = 'Hubo un error al intentar registrar la cuenta para transferencias';
    }
}

// Managing feedback message and binnacle
if($error === ''){    
    if($edit){        
        $message = 'Centa para transferencias actualizada correctamente';

        $bankChanged = $cleanData['bank'] !== $target_transfer['bank'];
        $phoneChanged = ($cleanData['phone'] !== $target_transfer['phone'] || $cleanData['phone_prefix'] !== $target_transfer['phone_prefix']);
        $documentChanged = ($cleanData['document_number'] !== $target_transfer['document_number'] || $cleanData['document_letter'] !== $target_transfer['document_letter']);
        $requireBankChanged = $cleanData['require_bank'] !== intval($target_transfer['require_bank']);
        $requireRefChanged = $cleanData['require_ref'] !== intval($target_transfer['require_ref']);
        $requireDateChanged = $cleanData['require_date'] !== intval($target_transfer['require_date']);
        $requirePriceChanged = $cleanData['require_price'] !== intval($target_transfer['require_price']);
        $activeChanged = $cleanData['active'] !== intval($target_transfer['active']);

        $action = 'Actualizó la cuenta de transferencias de id ' . $target_transfer['id'];

        if($bankChanged)
            $action .= '. Al banco ' . $target_bank['name'];

        if($phoneChanged)
            $action .= '. Al teléono ' . $cleanData['phone_prefix'] . '-' . $cleanData['phone'];

        if($documentChanged)
            $action .= '. Al teléono ' . $cleanData['document_letter'] . '-' . $cleanData['document_number'];

        if($requireBankChanged)
            $action .= '. Al requiere banco ' . (intval($cleanData['require_bank']) === 1 ? 'Sí' : 'No');

        if($requireRefChanged)
            $action .= '. Al requiere referencia ' . (intval($cleanData['require_ref']) === 1 ? 'Sí' : 'No');

        if($requireDateChanged)
            $action .= '. Al requiere fecha ' . (intval($cleanData['require_date']) === 1 ? 'Sí' : 'No');

        if($requirePriceChanged)
            $action .= '. Al requiere monto ' . (intval($cleanData['require_price']) === 1 ? 'Sí' : 'No');
        
        if($activeChanged)
            $action .= '. Al estado activo ' . ($cleanData['active'] === 1 ? 'Sí' : 'No');
    }
    else{
        $message = 'Cuenta para transferencias registrado correctamente';
        $action = 'Creo la cuenta para transferencias de teléfono ' . $cleanData['phone_prefix'] . '-' . $cleanData['phone'] . ' con el documento ' . $cleanData['document_letter'] . '-' . $cleanData['document_number'] . ' banco: ' . $target_bank['name'];
    }
    $transfer_model->CreateBinnacle($_SESSION['neocaja_id'], $action);
}

if($error === ''){    
    if($edit)
        header("Location: $base_url/views/forms/transfer_form.php?message=$message&id=" . $cleanData['id']);
    else
        header("Location: $base_url/views/forms/transfer_form.php?message=$message&id=" . $created['id']);
}
else{
    if($edit){
        if($target_transfer === false)
            header("Location: $base_url/views/tables/search_transfers.php?error=$error");
        else
            header("Location: $base_url/views/forms/transfer_form.php?error=$error&id=" . $target_transfer['id']);
    }
    else
        header("Location: $base_url/views/forms/transfer_form.php?error=$error");
}

exit;