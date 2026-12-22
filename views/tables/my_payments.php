<?php 
$admitted_user_types = ['Estudiante', 'Super', 'Administrador'];
include_once '../../utils/validate_user_type.php';

include_once '../../utils/prettyCiphers.php';

include '../../views/common/header.php';

include_once '../../models/remote_payments_model.php';
include_once '../../models/siacad_model.php';

$payment_model = new RemotePaymentsModel();
$siacad = new SiacadModel();

$payments = $payment_model->GetRemotePaymentsOfAccount($_SESSION['neocaja_cedula'], $_SESSION['neocaja_cedula_letter']);
$periodDict = $siacad->GetperiodsAsDict(false);

?>

<div class="row justify-content-center">
    <div class="col-12 text-center">
        <h1 class="h1 text-black">Histórico de pagos realizados</h1>
    </div>

    <div class="col-12 row justify-content-center px-4">
        <div class="col-12 row justify-content-center x_panel">            
            <?php $btn_url = $base_url . '/views/panel.php'; include_once '../layouts/backButton.php'; ?>
            <div class="table-responsive">
                <?php include '../common/tables/remote_payments_table.php';  ?>
            </div>
        </div>
    </div>
</div>

<?php include '../common/footer.php'; ?>