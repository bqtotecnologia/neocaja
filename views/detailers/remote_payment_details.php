<?php 
$admitted_user_types = ['Cajero', 'Super', 'Estudiante', 'SENIAT', 'Administrador'];
include_once '../../utils/validate_user_type.php';
include_once '../../utils/months_data.php';
include_once '../../utils/Validator.php';
include_once '../../utils/prettyCiphers.php';

$id = Validator::ValidateRecievedId();
$error = '';

if(is_string($id)){
    $error = $id;    
}

if($error === ''){
    include_once '../../models/remote_payments_model.php';
    $payment_model = new RemotePaymentsModel();
    
    $target_payment = $payment_model->GetAccountPayment($id);
    if($target_payment === false)
        $error = 'Pago no encontrado';
}

if($error === ''){
    if($_SESSION['neocaja_rol'] === 'Estudiante'){
        if(
            $target_payment['account_cedula'] !== $_SESSION['neocaja_cedula']
            ||
            $target_payment['account_cedula_letter'] !== $_SESSION['neocaja_cedula_letter']
            ){
                $error = 'Pago remoto no correspondido';
        }
    }
}

if($error !== ''){
    if($_SESSION['neocaja_rol'] !== 'Estudiante')
        header('Location: ' . $base_url . '/views/tables/my_payments.php?error='. $error);
    else
        header('Location: ' . $base_url . '/views/panel.php?error='. $error);
    exit;
}

include_once '../../models/account_model.php';
include_once '../../models/product_model.php';
include_once '../../models/coin_model.php';
include_once '../../models/invoice_model.php';
include_once '../../models/siacad_model.php';

$account_model = new AccountModel();
$siacad = new SiacadModel();
$coin_model = new CoinModel();
$invoice_model = new InvoiceModel();

$target_account = $account_model->GetAccount($target_payment['account_id']);
$target_period = $siacad->GetPeriodoById($target_payment['period']);
$products = $invoice_model->GetConceptsOfInvoice($target_payment['invoice_id']);
$coinValues = $coin_model->GetCoinValuesOfDate($target_payment['rate_date']);
$periodDict = $siacad->GetperiodsAsDict(false);

include '../../views/common/header.php';

?>

<div class="row justify-content-center">
    
    <div class="col-12 row justify-content-center">
        <?php 
        if($_SESSION['neocaja_rol'] === 'Estudiante')
            $btn_url = $base_url . '/views/tables/my_payments.php'; 
        else
            $btn_url = $base_url . '/views/tables/search_remote_payments.php?state=' . $target_payment['invoice_state']; 
        include_once '../layouts/backButton.php'; 
        ?>
    </div>

    <div class="col-12 text-center mt-4">
        <h1 class="h1 text-black">Pago remoto</h1>
    </div>    

    <div class="col-12 row justify-content-center px-4">
        <section class="col-12 col-xl-8 col-lg-7  row justify-content-center h6 bg-white py-2 px-0" style="border: 1px solid #d6d6d6ff !important">
            <div class="row col-12 col-xl-6 justify-content-center align-self-start h5">
                <div class="row col-12 py-1 justify-content-start align-items-start">
                    <label class="fw-bold m-0 mx-2">
                        Cliente:
                    </label>
                    <span class="cursor-pointer" onclick="CopyToClipboard(this)" title="Click para copiar en el portapapeles">
                        <?= $target_account['names'] . ' ' . $target_account['surnames'] ?>
                    </span>
                </div>

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Cédula:
                    </label>
                    <span class="cursor-pointer" onclick="CopyToClipboard(this)" title="Click para copiar en el portapapeles">
                        <?= $target_account['cedula_letter'] . '-' . $target_account['cedula'] ?>
                    </span>
                </div>    

                <div class="row col-12 py-1 justify-content-start align-items-middle border border-black p-1 m-1">
                    <label class="fw-bold m-0 mx-2">
                        Método de pago:
                    </label>
                    <span class="col-12">
                        <?php
                            $display = '';
                            if($target_payment['payment_method_type'] === 'mobile_payment'){
                                include_once '../../models/mobile_payments_model.php';
                                $mobile_payment_model = new MobilePaymentsModel();
                                $target_mobile_payment = $mobile_payment_model->GetMobilePayment($target_payment['payment_method']);

                                $display .= 'Pago móvil';
                                $display .= '<br>' . $target_payment['bank_name'];
                                $display .= '<br>' . $target_mobile_payment['phone_prefix'] . '-' . $target_mobile_payment['phone'];
                                $display .= '<br>' . $target_mobile_payment['document_letter'] . '-' . $target_mobile_payment['document_number'];
                            }
                            else if($target_payment['payment_method_type'] === 'transfer'){
                                include_once '../../models/transfers_model.php';
                                $transfer_model = new TransfersModel();
                                $target_transfer = $transfer_model->GetTransfer($target_payment['payment_method']);

                                $display .= 'Transferencia';
                                $display .= '<br>' . $target_payment['bank_name'];
                                $display .= '<br>' . $target_transfer['account_number'];
                                $display .= '<br>' . $target_transfer['phone_prefix'] . '-' . $target_transfer['phone'];
                                $display .= '<br>' . $target_transfer['document_letter'] . '-' . $target_transfer['document_number'];
                            }

                            echo $display;
                        ?>
                    </span>
                </div>     
                
                <div class="row col-12 py-1 mt-3 justify-content-center align-items-middle">
                    <table class="w-auto table table-bordered border border-black text-center h6">
                        <thead>
                            <tr class="bg-theme text-white fw-bold">
                                <th class="border border-black h5 fw-bold p-1 px-5" colspan="2">Tasas</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach($coinValues as $name => $value) { ?>
                                <tr class="">
                                    <td class="bg-theme text-white fw-bold p-1 px-3 border"><?= $name ?></td>
                                    <td class="p-1 border border-black px-3"><?= GetPrettyCiphers($value) ?></td>
                                </tr>
                            <?php } ?>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="row col-12 col-xl-6 mt-3 mt-xl-0 justify-content-center align-self-start h5">               

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Referencia:
                    </label>
                    <span class="cursor-pointer" onclick="CopyToClipboard(this)" title="Click para copiar en el portapapeles">
                        <?= $target_payment['ref'] ?>
                    </span>
                </div>
                
                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Monto:
                    </label>
                    <span class="" id="price">    
                        <?= GetPrettyCiphers($target_payment['bs_price']) ?>
                    </span>
                </div>

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Cédula/Rif:
                    </label>
                    <span class="cursor-pointer" onclick="CopyToClipboard(this)" title="Click para copiar en el portapapeles">
                        <?= $target_payment['remote_payment_document_letter'] . '-' . $target_payment['remote_payment_document_number'] ?>
                    </span>
                </div>

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Fecha:
                    </label>
                    <span class="">
                        <?= date('d/m/Y', strtotime($target_payment['rate_date'])) ?>
                    </span>
                </div>

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Fecha de registro:
                    </label>
                    <span class="">
                        <?= date('d/m/Y H:i:s', strtotime($target_payment['created_at'])) ?>
                    </span>
                </div>

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2">
                        Estado:
                    </label>
                    <span class="fw-bold text-<?= $target_payment['invoice_state'] === 'Activa' ? 'success' : 'danger' ?>">
                        <?= $target_payment['invoice_state'] ?>
                    </span>
                </div>

                <div class="row col-12 py-1 justify-content-start align-items-middle">
                    <label class="fw-bold m-0 mx-2 align-content-center">
                        Factura:
                    </label>
                    <span class="fw-bold">
                        <a class="p-2" href="<?= $base_url ?>/views/detailers/invoice_details.php?id=<?= $target_payment['invoice_id'] ?>">
                            <button class="m-0 btn btn-info">
                                Ver factura
                            </button>   
                        </a>
                    </span>
                </div>

            </div>
        </section>

        <section class="col-11 col-xl-4 col-lg-5 row justify-content-center h6 bg-white py-2" style="border: 1px solid #d6d6d6ff !important">
            <?php if(file_exists('../../images/payment_captures/' . $target_payment['capture'])) { ?>
                <img class="p-0 col-12 cursor-pointer" src="<?= $base_url ?>/images/payment_captures/<?= $target_payment['capture'] ?>" alt="Comprobante de pago" onclick="ZoomInImage(this)">
            <?php } else { ?>
                <h3>Imagen <strong><?= $target_payment['capture'] ?></strong> no encontrada</h3>
            <?php } ?>
        </section>

        <section class="col-12 row justify-content-center h6 bg-white py-2" style="border: 1px solid #d6d6d6ff !important">
            <h2 class="col-12 h2">
                Productos
            </h2>

            <div class="row col-12">
                <div class="table-responsive">
                    <table class="table table-striped col-12">
                        <thead class="bg-theme text-white fw-bold h6">
                            <tr class="text-center">
                                <th>Producto</th>
                                <th>Monto ($)</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $products_total = 0; ?>
                            <?php foreach($products as $product) { ?>
                                <?php 
                                    $total = round(floatval($product['price']) * floatval($coinValues['Dólar']), 2); 
                                    $products_total += $total; 
                                ?>
                                <tr class="text-center">
                                    <td>
                                        <?= $product['period'] !== null ? ($periodDict[$product['period']]['nombreperiodo'] . ':') : '' ?>
                                        <?= $product['product'] ?>
                                        <?= $product['month'] === null ? '' : $month_translate[strval($product['month'])] ?>
                                    </td>
                                    <td class="text-right"><?= GetPrettyCiphers($product['price']) ?></td>
                                    <td class="text-right" id="<?= $product['product'] ?>">Bs. <?= GetPrettyCiphers($total) ?> </td>
                                </tr>
                            <?php } ?>
                            <tr class="fw-bold text-right">
                                <td colspan="2">Total:</td>
                                <td>Bs. <?= GetPrettyCiphers($products_total) ?></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </section>        
    </div>
</div>
<?php include '../common/footer.php'; ?>