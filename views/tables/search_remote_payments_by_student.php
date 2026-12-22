<?php
$admitted_user_types = ['Super', 'Supervisor', 'SENIAT', 'Administrador', 'Cajero'];
include_once '../../utils/validate_user_type.php';
include_once '../../models/account_model.php';
$account_model = new AccountModel();

if(!empty($_POST)){
    $error = '';
    include_once '../../utils/Validator.php';
    $id = Validator::ValidateRecievedId('student', 'POST');
    if(is_string($id))
        $error = $id;

    if($error === ''){        
        $target_account = $account_model->GetAccount($id);
        if($target_account === false)
            $error = 'Estudiante no encontrado';
    }

    if($error !== ''){
        header("Location: $base_url/views/panel.php?error=$error");
        exit;
    }
}

include_once '../common/header.php';
include_once '../../utils/FormBuilder.php';
include_once '../../utils/prettyCiphers.php';

$students = $account_model->GetStudents();
$display_students = [];
foreach($students as $student){
    $to_add = [
        'value' => $student['id'],
        'display' => '[' . $student['cedula_letter'] . '-' . $student['cedula'] . '] ' . $student['names'] . ' ' . $student['surnames']
    ];

    array_push($display_students, $to_add);
}

$fields = [
    [
        'name' => 'student',
        'id' => 'student',
        'display' => 'Estudiante',
        'type' => 'select',
        'placeholder' => '',
        'size' => 12,
        'required' => true,
        'value' => empty($_POST) ? '' : $target_account['id'],
        'elements' => $display_students
    ],
];

$formBuilder = new FormBuilder(
    '',    
    'POST',
    'Buscar pagos remotos por estudiante',
    'Buscar',
    '',
    $fields,
    false
);

?>

<div class="row justify-content-center">
    <div class="col-12 row justify-content-center x_panel">
        <?php $btn_url = '../panel.php'; include_once '../layouts/backButton.php'; ?>
    </div>
    
    <div class="col-12 justify-content-center px-5 mt-4">            
        <?php $formBuilder->DrawForm(); ?>
    </div>


    <?php if(!empty($_POST)) { ?>
        <?php 
            include_once '../../models/remote_payments_model.php';
            include_once '../../models/siacad_model.php';

            $remote_payment_model = new RemotePaymentsModel();
            $siacad = new SiacadModel();
            
            $payments = $remote_payment_model->GetRemotePaymentsOfAccount($target_account['cedula'], $target_account['cedula_letter']);
            $periodDict = $siacad->GetperiodsAsDict(false);
        ?>
        <div class="col-12 row justify-content-center px-4">
            <div class="col-12 row justify-content-center x_panel">
                <div class="table-responsive">
                    <?php include '../common/tables/remote_payments_table.php'; ?>
                </div>
            </div>
        </div>
    <?php } ?>
</div>

<?php include_once '../common/footer.php'; ?>