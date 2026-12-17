<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

include_once '../models/mobile_payments_model.php';
$mobile_payment_model = new MobilePaymentsModel();

$error = '';
$target_mobile_payment = false;

$id = Validator::ValidateRecievedId('id', 'POST');
if(is_string($id))
    $error = $id;

if($error === ''){
    $target_mobile_payment = $mobile_payment_model->GetMobilePayment($id);
    if($target_mobile_payment === false)
        $error = 'Pago móvil no encontrado';
}

if($error === ''){
    if($mobile_payment_model->MobilePaymentIsDeletable($id) === false)
        $error = 'El pago móvil que está intentando borrar ya está presente en uno o más pagos remotos, por lo tanto, no se puede borrar';
}

if($error === ''){
    $deleted = $mobile_payment_model->DeleteMobilePayment($target_mobile_payment['id']);
    if($deleted === false)
        $error = 'Hubo un error al intentar borrar el pago móvil';
}

if($error === ''){
    $action = "Borró el pago móvil " . $target_mobile_payment['bank'] . ' ';
    $action.= $target_mobile_payment['phone_prefix'] . '-' . $target_mobile_payment['phone'] . ' ';
    $action.= $target_mobile_payment['document_letter'] . '-' . $target_mobile_payment['document_number'];
    $mobile_payment_model->CreateBinnacle($_SESSION['neocaja_id'], $action);
    header("Location: ../views/tables/search_mobile_payments.php?message=Pago móvil borrado exitosamente");
}
else{
    if($target_mobile_payment === false)
        header("Location: ../views/tables/search_mobile_payments.php?error=$error");
    else
        header("Location: ../views/forms/mobile_payment_form.php?error=$error&id=" . $target_mobile_payment['id']);
}
exit;