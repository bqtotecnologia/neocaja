<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

$error = '';
$target_mobile_payment = false;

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
    include_once '../models/mobile_payments_model.php';
    $mobile_payment_model = new MobilePaymentsModel();

    if($edit){
        $target_mobile_payment = $mobile_payment_model->GetMobilePayment($id);
        if($target_mobile_payment === false)
            $error = 'Pago móvil no encontrado';
    }
}

if($error === ''){
    include_once '../fields_config/mobile_payments.php';
    $cleanData = Validator::ValidatePOSTFields($mobilePaymentFields);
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
        $updated = $mobile_payment_model->SimpleUpdate('mobile_payments', $cleanData, $cleanData['id']);
        
        if($updated === false)
            $error = 'Hubo un error al intentar actualizar el pago móvil';
    }
    else{
        $created = $mobile_payment_model->CreateMobilePayment($cleanData);
        if($created === false)
            $error = 'Hubo un error al intentar registrar el pago móvil';
    }
}

// Managing feedback message and binnacle
if($error === ''){    
    if($edit){        
        $message = 'Pago móvil actualizado correctamente';

        $bankChanged = $cleanData['bank'] !== $target_mobile_payment['bank'];
        $phoneChanged = ($cleanData['phone'] !== $target_mobile_payment['phone'] || $cleanData['phone_prefix'] !== $target_mobile_payment['phone_prefix']);
        $documentChanged = ($cleanData['document_number'] !== $target_mobile_payment['document_number'] || $cleanData['document_letter'] !== $target_mobile_payment['document_letter']);
        $requireBankChanged = $cleanData['require_bank'] !== intval($target_mobile_payment['require_bank']);
        $requireRefChanged = $cleanData['require_ref'] !== intval($target_mobile_payment['require_ref']);
        $requireDateChanged = $cleanData['require_date'] !== intval($target_mobile_payment['require_date']);
        $requirePriceChanged = $cleanData['require_price'] !== intval($target_mobile_payment['require_price']);
        $activeChanged = $cleanData['active'] !== intval($target_mobile_payment['active']);

        $action = 'Actualizó el pago móvil de id ' . $target_mobile_payment['id'];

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
        $message = 'Pago móvil registrado correctamente';
        $action = 'Creo el pago móvil de teléfono ' . $cleanData['phone_prefix'] . '-' . $cleanData['phone'] . ' con el documento ' . $cleanData['document_letter'] . '-' . $cleanData['document_number'] . ' banco: ' . $target_bank['name'];
    }
    $mobile_payment_model->CreateBinnacle($_SESSION['neocaja_id'], $action);
}

if($error === ''){    
    if($edit)
        header("Location: $base_url/views/forms/mobile_payment_form.php?message=$message&id=" . $cleanData['id']);
    else
        header("Location: $base_url/views/forms/mobile_payment_form.php?message=$message&id=" . $created['id']);
}
else{
    if($edit){
        if($target_mobile_payment === false)
            header("Location: $base_url/views/tables/search_mobile_payments.php?error=$error");
        else
            header("Location: $base_url/views/forms/mobile_payment_form.php?error=$error&id=" . $target_mobile_payment['id']);
    }
    else
        header("Location: $base_url/views/forms/mobile_payment_form.php?error=$error");
}

exit;