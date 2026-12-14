<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../../utils/validate_user_type.php';


$edit = isset($_GET['id']);
$form = true;

$error = '';
if($edit){
    include_once '../../utils/Validator.php';
    $id = Validator::ValidateRecievedId();

    if(is_string($id)){
        $error = $id;
    }   
}

if($error === '' && $edit){
    include_once '../../models/mobile_payments_model.php';
    $mobile_payment_model = new MobilePaymentsModel();
    $target_mobile_payment = $mobile_payment_model->GetMobilePayment($id);
    if($target_mobile_payment === false)
        $error = 'Pago móvil no encontrado';
    else
        $deletable = $mobile_payment_model->MobilePaymentIsDeletable($id);
}

if($error !== ''){
    header("Location: $base_url/views/tables/search_mobile_payments.php?error=$error");
    exit;
}

include_once '../../utils/phones_and_letters.php';

$display_phone_prefix = [];
foreach($phone_prefix as $prefix){
    array_push($display_phone_prefix,
    [
        'display' => $prefix,
        'value' => $prefix
    ]);
}

$display_document_letter = [];
foreach($document_letters as $letter){
    array_push($display_document_letter,
    [
        'display' => $letter,
        'value' => $letter
    ]);
}

include_once '../../models/bank_model.php';
$bank_model = new BankModel();
$banks = $bank_model->GetIUJOBanks();

$display_banks = [];
foreach($banks as $bank){
    array_push($display_banks,
    [
        'display' => $bank['name'] . ' (' . $bank['account_number'] . ')',
        'value' => $bank['id']
    ]);
}

include_once '../common/header.php';
include_once '../../fields_config/mobile_payments.php';
include_once '../../utils/FormBuilder.php';


$formBuilder = new FormBuilder(
    '../../controllers/handle_mobile_payment.php',    
    'POST',
    ($edit ? 'Editar' : 'Registrar nuevo') . ' pago móvil recaudador',
    ($edit ? 'Editar' : 'Registrar'),
    '',
    $mobilePaymentFields
);

?>

<div class="row justify-content-center">
    <div class="col-12 row justify-content-center x_panel">
        <?php $btn_url = '../tables/search_mobile_payments.php'; include_once '../layouts/backButton.php'; ?>
    </div>
    
    <div class="col-12 justify-content-center px-5 mt-4">            
        <?php $formBuilder->DrawForm(); ?>
    </div>

    <?php if($edit) { ?>
        <?php if($deletable) { ?>
            <div class="row col-12 m-0 p-0 justify-content-center my-4">
                <form class="confirm-form" method="POST" action="../../controllers/delete_mobile_payment.php">
                    <input type="hidden" name="id" value="<?= $target_mobile_payment['id'] ?>">
                    <button class="btn btn-danger">
                        Borrar pago móvil
                    </button>
                </form>
            </div>
        <?php } ?>
    <?php } ?>
</div>

<?php include_once '../common/footer.php'; ?>