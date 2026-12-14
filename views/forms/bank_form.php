<?php
$admitted_user_types = ['Super', 'Cajero', 'Administrador'];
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

if($error === ''){
    include_once '../../models/bank_model.php';
    $bank_model = new BankModel();

    if($edit){
        $target_bank = $bank_model->GetIUJOBank($id);
        if($target_bank === false)
            $error = 'Banco no encontrado';
        else
            $deletable = $bank_model->BankIsDeletable($id);
    }
}

if($error !== ''){
    header("Location: $base_url/views/tables/search_bank.php?error=$error");
    exit;
}

$banks = $bank_model->GetAllbanks();
$display_banks = [];

foreach($banks as $bank){
    $to_add = [
        'value' => $bank['id'],
        'display' => '[' . $bank['code'] . '] ' . $bank['name']
    ];

    array_push($display_banks, $to_add);
}

include_once '../common/header.php';
include_once '../../fields_config/banks.php';
include_once '../../utils/FormBuilder.php';

$formBuilder = new FormBuilder(
    '../../controllers/handle_bank.php',    
    'POST',
    ($edit ? 'Editar' : 'Registrar nuevo') . ' banco recaudador',
    ($edit ? 'Editar' : 'Registrar'),
    '',
    $bankFields
);

?>

<div class="row justify-content-center">
    <div class="col-12 row justify-content-center x_panel">
        <?php $btn_url = '../tables/search_bank.php'; include_once '../layouts/backButton.php'; ?>
    </div>
    
    <div class="col-12 justify-content-center px-5 mt-4">            
        <?php $formBuilder->DrawForm(); ?>
    </div>
    <?php if($edit) { ?>
        <?php if($deletable) { ?>
            <div class="row col-12 m-0 p-0 justify-content-center my-4">
                <form class="confirm-form" method="POST" action="../../controllers/delete_iujo_bank.php">
                    <input type="hidden" name="id" value="<?= $target_bank['id'] ?>">
                    <button class="btn btn-danger">
                        Borrar banco recaudador
                    </button>
                </form>
            </div>
        <?php } ?>
    <?php } ?>
</div>

<?php include_once '../common/footer.php'; ?>