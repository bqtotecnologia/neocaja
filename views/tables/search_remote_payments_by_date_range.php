<?php
$admitted_user_types = ['Super', 'Supervisor', 'SENIAT', 'Administrador', 'Cajero'];
include_once '../../utils/validate_user_type.php';

if(!empty($_POST)){
    if(strtotime($_POST['start_date']) > strtotime($_POST['end_date'])){
        $error = 'La fecha final debe ser posterior o igual a la fecha inicial';
        header("Location: $base_url/views/panel.php?error=$error");
        exit;
    }
}

include_once '../common/header.php';
include_once '../../fields_config/date_range.php';
include_once '../../utils/FormBuilder.php';
include_once '../../utils/prettyCiphers.php';

$formBuilder = new FormBuilder(
    '',    
    'POST',
    'Buscar pagos remotos por rango de fechas',
    'Buscar',
    '',
    $dateRangeFields,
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
            
            $payments = $remote_payment_model->GetRemotePaymentsByDateRange($_POST['start_date'], $_POST['end_date']);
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