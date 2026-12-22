<?php
$admitted_user_types = ['Super', 'Supervisor', 'SENIAT', 'Administrador', 'Cajero'];
include_once '../../utils/validate_user_type.php';
include_once '../../models/siacad_model.php';
$siacad = new SiacadModel();

if(!empty($_POST)){
    $error = '';
    include_once '../../utils/Validator.php';
    $id = Validator::ValidateRecievedId('period', 'POST');
    if(is_string($id))
        $error = $id;

    if($error === ''){        
        $target_period = $siacad->GetPeriodoById($id);
        if($target_period === false)
            $error = 'Periodo no encontrado';
    }

    if($error !== ''){
        header("Location: $base_url/views/panel.php?error=$error");
        exit;
    }
}

include_once '../common/header.php';
include_once '../../utils/FormBuilder.php';
include_once '../../utils/prettyCiphers.php';

$periodDict = $siacad->GetperiodsAsDict(false);
$display_periods = [];
foreach($periodDict as $period){
    $to_add = [
        'value' => $period['idperiodo'],
        'display' => $period['nombreperiodo']
    ];

    array_push($display_periods, $to_add);
}

$fields = [
    [
        'name' => 'period',
        'id' => 'period',
        'display' => 'Periodo',
        'type' => 'select',
        'placeholder' => '',
        'size' => 7,
        'required' => true,
        'value' => empty($_POST) ? '' : $target_period['idperiodo'],
        'elements' => $display_periods
    ],
];

$formBuilder = new FormBuilder(
    '',    
    'POST',
    'Buscar pagos remotos por periodo',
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
            $remote_payment_model = new RemotePaymentsModel();
            
            $payments = $remote_payment_model->GetRemotePaymentsByPeriod($target_period['idperiodo']);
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