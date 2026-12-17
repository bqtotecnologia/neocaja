<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

$error = '';
$target_bank = false;

if(empty($_POST)){
    $error = 'POST vacío';
}

$form = false;
$edit = isset($_POST['id']);

if($error === '' && $edit){
    $id = Validator::ValidateRecievedId('id', 'POST');
    if(is_string($id))
        $error = $id;
}

if($error === ''){
    include_once '../models/bank_model.php';
    $bank_model = new BankModel();

    if($edit){
        $target_bank = $bank_model->GetIUJOBank($id);
        if($target_bank === false)
            $error = 'Banco a modificar no encontrado';
    }
}

if($error === ''){
    include_once '../fields_config/banks.php';
    $cleanData = Validator::ValidatePOSTFields($bankFields);
    if(is_string($cleanData))
        $error = $cleanData;
}

if($error === ''){
    $bank = $bank_model->GetBankById($cleanData['bank']);
    if($bank === false)
        $error = 'Banco seleccionado no encontrado';
}

if($error === ''){
    $exists = $bank_model->GetIUJOBankByAccountNumber($cleanData['account_number']);
    if($exists !== false){
        if($edit){
            if(intval($exists['id']) !== intval($target_bank['id']))
                $error = 'El número de cuenta ingresado ya está registrado';
        }
        else
            $error = 'El número de cuenta ingresado ya está registrado';
    }
}  

// Creating / updating the bank
if($error === ''){    
    $cleanData['active'] = isset($_POST['active']) ? 1 : 0;

    if($edit){
        $updated = $bank_model->UpdateIUJOBank($cleanData['id'], $cleanData);
        if($updated === false)
            $error = 'Hubo un error al intentar actualizar el banco';
    }
    else{
        $created = $bank_model->CreateIUJOBank($cleanData);
        if($created === false)
            $error = 'Hubo un error al intentar registrar el banco';
    }
}

// Managing feedback message and binnacle
if($error === ''){
    if($edit){        
        $message = 'Banco actualizado correctamente';

        $accountNumberChanged = $cleanData['account_number'] !== $target_bank['account_number'];
        $bankChanged = intval($cleanData['bank']) !== intval($target_bank['bank_id']);
        $activeChanged = $cleanData['active'] !== $target_bank['active'];

        $action = 'Actualizó el banco ' . $target_bank['name'];

        if($accountNumberChanged)
            $action .= '. Al número de cuenta ' . $cleanData['account_number'];

        if($bankChanged)
            $action .= '. Al banco ' . $bank['name'];

        if($activeChanged)
            $action .= '. Al estado activo ' . (intval($cleanData['active']) === 1 ? 'Si' : 'No');
    }
    else{
        $target_bank = $bank_model->GetIUJOBankByAccountNumber($cleanData['account_number']);
        $message = 'Banco registrado correctamente';
        $action = 'Creo el banco de número de cuenta' . $cleanData['account_number'];
    }
    $bank_model->CreateBinnacle($_SESSION['neocaja_id'], $action);
}

if($error === ''){    
    if($edit)
        header("Location: $base_url/views/forms/bank_form.php?message=$message&id=" . $cleanData['id']);
    else
        header("Location: $base_url/views/forms/bank_form.php?message=$message&id=" . $target_bank['id']);
}
else{
    if($edit){
        if($target_bank === false)
            header("Location: $base_url/views/tables/search_bank.php?error=$error");
        else
            header("Location: $base_url/views/forms/bank_form.php?error=$error&id=" . $target_bank['id']);
    }
    else
        header("Location: $base_url/views/forms/bank_form.php?error=$error");
}

exit;