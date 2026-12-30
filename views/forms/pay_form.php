<?php
$admitted_user_types = ['Estudiante'];
include_once '../../utils/validate_user_type.php';
include_once '../../utils/phones_and_letters.php';

$error = '';
include_once '../../models/siacad_model.php';
$siacad = new SiacadModel();

$is_active = $siacad->StudentIsActive($_SESSION['neocaja_cedula']);
if(!$siacad){
    $error = 'Usted no es un estudiante activo en este periodo.';
}

if($error !== ''){
    header("Location: $base_url/views/panel.php?error=$error");
    exit;
}

include_once '../common/header.php';

include_once '../../models/global_vars_model.php';
include_once '../../models/transfers_model.php';
include_once '../../models/mobile_payments_model.php';
include_once '../../models/coin_model.php';
include_once '../../models/product_model.php';
include_once '../../models/account_model.php';
include_once '../../models/invoice_model.php';
include_once '../../models/absolution_model.php';
include_once '../../models/bank_model.php';

$global_vars_model = new GlobalVarsModel();
$transfers_model = new TransfersModel();
$mobile_payments_model = new MobilePaymentsModel();
$coin_model = new CoinModel();
$product_model = new ProductModel();
$account_model = new AccountModel();
$invoice_model = new InvoiceModel();
$absolution_model = new AbsolutionModel();
$bank_model = new BankModel();

$target_account = $account_model->GetAccountByCedula($_SESSION['neocaja_cedula'], $_SESSION['neocaja_cedula_letter']);
$periods = $siacad->GetPeriodsOfStudent($target_account['cedula']);
$reversed_periods = array_reverse($periods);

$youngestPayablePeriod = null;

$payableProducts = $product_model->GetPayableProductsOfStudent($target_account, $periods);
$partialMonthly = $product_model->GetProductByName('Abono Mensualidad');

$accountStates = [];
$focDebt = [];
foreach($reversed_periods as $period){
    $accountStates[$period['nombreperiodo']] = $invoice_model->GetAccountState($target_account['id'], $period['idperiodo']);

    $acquittedMonths = $absolution_model->GetAcquittedMonthsOfStudent($target_account['id'], $period['idperiodo']);
    $focDebt[$period['nombreperiodo']] = $invoice_model->GetFOCDebt($target_account, $period['idperiodo'], $acquittedMonths, 1);

    // Verificamos que sea el primer periodo pagable
    if($youngestPayablePeriod === null){
        $allPaid = true;

        foreach($focDebt[$period['nombreperiodo']] as $signature => $focValue){
            if($focValue > 0){ // No ha pagado algún FOC
                $allPaid = false;
                break;
            }
        }

        if($allPaid === true){
            foreach($accountStates[$period['nombreperiodo']] as $monthName => $accountState){
                if(
                    $accountState['paid'] === 0
                    &&
                    $accountState['acquitted'] === 0
                ){ // No ha pagado algún mes
                    $allPaid = false;
                    break;
                }
            }
        }

        if($allPaid === false)
            $youngestPayablePeriod = $period;
    }
}


$global_vars = $global_vars_model->GetGlobalVars(true);
$banks = $bank_model->GetAllbanks();

$transfers = $transfers_model->GetActiveTransfers();
$mobile_payments = $mobile_payments_model->GetActiveMobilePayments();

?>

<main class="row col-12 m-0 p-0 justify-content-center align-items-start">

    <section class="row m-0 p-0 col-12 text-center mb-5">
        <div class="col-12 m-0 p-2" >
            <h1 class="h1 text-black">Registrar pago remoto</h1>
        </div>
    </section>

    <div class="x_panel row col-12 m-0 p-2 align-items-center mb-5 h-auto" style="height: 100vh; margin-bottom:200px !important">
        <section class="row col-12 m-0 p-2 align-items-center" id="date-container">
            <div class="row col-12 col-lg-7 m-0 p-0 p-2 h5 align-items-center">
                <label class="col-12 col-lg-6 text-center text-lg-right m-0 align-middle" for="pay-date">Fecha del pago</label>
                <input class="col-12 col-lg-4 form-control h-auto" id="pay-date" name="pay-date" type="date" max="<?= date('Y-m-d') ?>" onchange="CheckUSDRateOfDay()">
            </div>

            <div class="row col-12 col-lg-5 m-0 p-0 p-2 h5 align-items-center justify-content-center justify-content-lg-start">
                <table class="table animated d-none w-auto m-0 shadowed" id="usd-rate-container">
                    <tr>
                        <td class="bg-theme text-white text-center fw-bold" style="border: 1px black solid;">Tasa:</td>
                        <td class="px-3" style="border: 1px black solid;" id="usd-rate-label"></td>
                    </tr>
                </table>
            </div>
        </section>

        <section class="row col-12 m-0 p-2 align-items-start animated d-none" id="product-selecting-container">
            <div class="row col-12 col-lg-6 col-xl-7 m-0 p-1 justify-content-center align-items-start">
                <div class="col-12 border border-black m-0 shadowed bg-light px-0 mb-5">
                    <div class="col-12 text-center p-0">
                        <h2 class="col-12 bg-theme text-white text-center fw-bold m-0 p-0 h2 py-2">
                            Seleccione y agregue los conceptos que desea pagar
                        </h2>
                    </div>
                    <div class="row col-12 m-0 p-0 justify-content-start py-3">
                        <div class="col-12 px-1 px-lg-2">
                            <select class="select2 col-12" id="product-select">
                                <option style="opacity:0.4" value="">Seleccione un producto</option>
                                <?php for($i = 0; $i < count($payableProducts); $i++) { $product = $payableProducts[$i]; ?>
                                    <option id="product-<?= $i ?>" value="<?= $i ?>">
                                        <strong>
                                            <?= $product['period'] === '' ? '' : ($product['period'] . ':') ?>
                                        </strong>
                                        <?= $product['name'] . ' ' . $product['month'] ?>
                                        (<?= $product['price']?>$)
                                    </option>
                                <?php } ?>
                            </select>                        
                        </div>
                    </div>
                    <div class="row m-0 p-0 col-12 col-lg 8 justify-content-start align-items-center">
                        <div class="row col-12 m-0 p-0 justify-content-around align-items-center h2 p-2 py-3 px-3 d-none animated" id="selected-product-bs-container" style="border-top: 3px solid #d9dbde!important">
                            <span class="col-12 text-start h6 pb-3" id="selected-product-description" style="border-bottom: 2px solid #d9dbde!important">
                            </span>
                            <span class="col text-start fw-bold">
                                Total Bs.
                                <span id="selected-product-bs">
                                    
                                </span>
                            </span>
                            <div class="m-0 p-0 w-auto px-1">
                                <button class="btn btn-info m-0 cliff fw-bold" id="add-product-btn" title="Agregar" type="button" disabled onclick="AddProductToCart()">
                                    Agregar
                                </button>
                            </div>
                        </div>
                    </div>
                </div>  
                
                
                <div class="col-12 border border-black m-0 shadowed bg-light px-0 my-2">
                    <div class="col-12 text-center p-0">
                        <h2 class="col-12 bg-theme text-white text-center fw-bold m-0 p-0 h2 py-2">
                            Abonar un monto específico (Bs.)
                        </h2>
                    </div>
                    <div class="row col-12 m-0 p-0 justify-content-start py-2 py-lg-3">
                        <div class="col-12 col-lg-9">
                            <input class="amount-input text-right form-control" type="text" name="partial-payment" id="partial-payment">
                        </div>
                        <div class="col-12 col-lg-3 text-center py-2 p-lg-0">
                            <button class="btn btn-info m-0 cliff fw-bold" id="add-product-btn" title="Agregar" type="button" onclick="AddSpecificPay()">
                                Agregar
                            </button>
                        </div>
                    </div>
                </div>  
            </div>

            <div class="row col-12 col-lg-6 col-xl-5 m-0 mt-4 mt-lg-0 p-1 justify-content-center align-items-start">
                <div class="row col-12 p-0 justify-content-center align-items-start">
                    <div class="table-responsive">
                        <table class="w-100 h6 text-black shadowed ">
                            <thead>
                                <tr class="bg-theme text-white text-center fw-bold h5">
                                    <th class="p-1 py-2">Quitar</th>
                                    <th class="p-1 py-2">Producto</th>
                                    <th class="p-1 py-2">Precio ($)</th>
                                    <th class="p-1 py-2">Total Bs.</th>
                                </tr>
                            </thead>
                            <tbody id="cart-table">
                            </tbody>
                            <tfoot>                        
                                <tr class="fw-bold text-right bg-theme text-white h5">
                                    <td class="p-1" colspan="2">Total:</td>
                                    <td class="p-1" id="total-usd">0</td>
                                    <td class="p-1" id="total-bs">0</td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>

            <div class="row col-12 m-0 mt-4 justify-content-center align-items-center animated d-none" id ="proceed-button-container">
                <button class="btn btn-success m-0 fw-bold mt-5" id="proceed-button" onclick="ConfirmProceed()" type="button">
                    Proceder
                </button>
            </div>
        </section>

        <section class="row col-12 m-0 p-1 justify-content-center align-items-start mb-5 d-none" id="checkout-container">
            <div class="row col-12 m-0 p-0">
                <button class="btn btn-app" type="button" onclick="ReshowProductSelecting()">
                    <i class="fa fa-arrow-left" style="color:green"></i> Regresar
                </button>
            </div>

            <div class="row col-12 m-0 p-1 justify-content-center align-items-start mb-5">
                <div class="col-12 text-center">
                    <h1 class="col-12 h1">Resumen de transacción</h1>
                </div>
    
                <div class="row col-12 m-0 p-0 justify-content-center">
                    <table class="col-12 col-lg-6 h6 text-black">
                        <thead>
                            <tr class="bg-theme text-white text-center fw-bold h5">
                                <th class="p-1 py-2">Producto</th>
                                <th class="p-1 py-2">Precio ($)</th>
                                <th class="p-1 py-2">Total Bs.</th>
                            </tr>
                        </thead>
                        <tbody id="checkout-cart-table">
                        </tbody>
                        <tfoot>                        
                            <tr class="fw-bold text-right bg-theme text-white h5">
                                <td class="p-1">Total:</td>
                                <td class="p-1" id="checkout-total-usd"></td>
                                <td class="p-1" id="checkout-total-bs"></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
    
                <div class="row m-0 p-0 col-12 text-center justify-content-center mt-5">
                    <table class="col-10 col-lg-6">
                        <tr>
                            <td class="bg-theme fw-bold p-1 text-white h2">TOTAL A PAGAR</td>
                            <td class="p-1 h2 fw-bold text-black" id="total-to-pay"></td>
                        </tr>
                    </table>
                </div>
    
                <div class="row m-0 p-0 col-12 text-center justify-content-center align-items-start mt-3">
                    <div class="col-12 text-center mt-3">
                        <h2 class="col-12 h2">Escoger método de pago</h2>
                    </div>

                    <div class="row m-0 p-0 col-12 col-lg-8 text-center mt-3 justify-content-center">
                        <div class="row m-0 p-0 col justify-content-center">
                            <button class="h2 remote-payment-method-button" onclick="DisplayPaymentMethods('mobile_payment')">
                                Pago móvil
                            </button>
                        </div>

                        <div class="row m-0 p-0 col justify-content-center">
                            <button class="h2 remote-payment-method-button" onclick="DisplayPaymentMethods('transfer')">
                                Transferencia
                            </button>
                        </div>
                    </div>

                    <div class="row m-0 p-0 col-12 col-lg-8 text-center mt-3 justify-content-center bank_selecting_container" id="mobile_payment_banks">
                        <?php foreach($mobile_payments as $mobile_payment) { ?>
                            <div class="row col m-0 o-0 justify-content-center">
                                <img 
                                    onclick="MobilePaymentSelecting('<?= $mobile_payment['id'] ?>')"
                                    class="m-0 p-2 d-none cursor-pointer bank_selecting_button mobile_payment_bank"
                                    src="<?= $base_url ?>/images/banks/<?= $mobile_payment['image'] ?>" 
                                    alt="<?= $mobile_payment['bank'] ?>"                                    
                                    width="250" 
                                >
                            </div>
                        <?php } ?>
                    </div>

                    <div class="row m-0 p-0 col-8 text-center mt-3 justify-content-center bank_selecting_container" id="transfer_banks">
                        <?php foreach($transfers as $transfer) { ?>
                            <div class="row col m-0 p-0 justify-content-center">
                                <img 
                                    onclick="TransferSelecting('<?= $transfer['id'] ?>')"
                                    class="m-0 p-2 d-none cursor-pointer bank_selecting_button transfer_bank"
                                    src="<?= $base_url ?>/images/banks/<?= $transfer['image'] ?>" 
                                    alt="<?= $transfer['bank'] ?>"                                    
                                    width="250" 
                                >
                            </div>
                        <?php } ?>
                    </div>

                    <div class="row m-0 p-0 col-12 text-center mt-3 justify-content-center align-items-center flex-column">
                        <?php foreach($mobile_payments as $mobile_payment) { ?>
                            <div class="row col-12 m-0 p-0 justify-content-center pay-info-table d-none" id="mobile-payment-table-<?= $mobile_payment['id'] ?>">
                                <table class="col-12 col-lg-6 table text-center h5">
                                    <tr class="mobile-payment-<?= $mobile_payment['id'] ?>">
                                        <td class="align-middle fw-bold bg-theme text-white">Documento</td>
                                        <td class="border border-black"><?= $mobile_payment['document_letter'] . '-' . $mobile_payment['document_number'] ?></td>
                                    </tr>
                                    <tr class="mobile-payment-<?= $mobile_payment['id'] ?>">
                                        <td class="align-middle fw-bold bg-theme text-white">Teléfono</td>
                                        <td class="border border-black"><?= $mobile_payment['phone_prefix'] . '-' . $mobile_payment['phone'] ?></td>
                                    </tr>
                                    <tr class="mobile-payment-<?= $mobile_payment['id'] ?>">
                                        <td class="align-middle fw-bold bg-theme text-white">Banco</td>
                                        <td class="border border-black"><?= $mobile_payment['bank'] ?></td>
                                    </tr>
                                </table>
                            </div>
                        <?php } ?>

                        <?php foreach($transfers as $transfer) { ?>
                            <div class="row col-12 m-0 p-0 justify-content-center pay-info-table d-none" id="transfer-table-<?= $transfer['id'] ?>">
                                <table class="col-12 col-lg-6 table text-center h5">
                                    <tr class="transfer-<?= $transfer['id'] ?>">
                                        <td class="align-middle fw-bold bg-theme text-white">Documento</td>
                                        <td class="border border-black"><?= $transfer['document_letter'] . '-' . $transfer['document_number'] ?></td>
                                    </tr>
                                    <tr class="transfer-<?= $transfer['id'] ?>">
                                        <td class="align-middle fw-bold bg-theme text-white">Teléfono</td>
                                        <td class="border border-black"><?= $transfer['phone_prefix'] . '-' . $transfer['phone'] ?></td>
                                    </tr>
                                    <tr class="transfer-<?= $transfer['id'] ?>">
                                        <td class="align-middle fw-bold bg-theme text-white">Banco</td>
                                        <td class="border border-black"><?= $transfer['bank'] ?></td>
                                    </tr>
                                </table>
                            </div>
                        <?php } ?>
                        
                    </div>
    
    
                    <div class="row m-0 p-0 col-12 col-lg-7 my-3 justify-content-center align-items-center flex-column" id="pay-data-container">
                        <!-- Mobile payment -->
                        <div class="row m-0 p-0 col-12 my-3 pay-collect-container d-none" id="mobile-payment-pay-data-container">
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <h3 class="col-12 text-center h3">Tras realizar el pago móvil registre los siguientes datos</h3>
                            </div>
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="mobile-payment-bank">Banco del emisor</label>
                                <div class="col-12 col-lg-7 p-0">
                                    <select class="select2" id="mobile-payment-bank">
                                        <option value="">&nbsp;</option>
                                        <?php foreach($banks as $bank) { ?>
                                            <option value="<?= $bank['id'] ?>"><?= $bank['name'] ?></option>
                                        <?php } ?>
                                    </select>
                                </div>
                            </div>
    
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="ref">Referencia de la transacción</label>
                                <input value="123456" class="col-12 col-lg-7 form-control" autocomplete="off" id="mobile-payment-ref" type="text" maxlength="11" minlength="6" placeholder="Referencia completa" onkeypress="return (event.charCode >= 48 && event.charCode <= 57)" required>
                            </div>
    
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="mobile-payment-document-number">Cédula del emisor</label>
                                <select class="col-lg-2 form-control" id="mobile-payment-document-letter">
                                    <option value="">&nbsp;</option>
                                    <?php foreach($document_letters as $letter) { ?>
                                        <option value="<?= $letter ?>" <?= $letter === 'V' ? 'selected' : '' ?> ><?= $letter ?></option>
                                    <?php } ?>
                                </select>
                                <input value="2134925" class="col-11 col-lg-5 form-control" autocomplete="off" id="mobile-payment-document-number" placeholder="Cédula de quien pagó" type="text" onkeypress="return (event.charCode >= 48 && event.charCode <= 57)" required>
                            </div>  
        
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="mobile-payment-price">Monto de la transacción</label>
                                <input value="5.000,00" class="col-12 col-lg-7 form-control text-right amount-input" autocomplete="off" id="mobile-payment-price" type="text" required>
                            </div>
        
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="mobile-payment-capture">Capture o comprobante de pago <br> (Máximo 1Mb)</label>
                                <input class="col-12 col-lg-7 text-right h6 m-0" required id="mobile-payment-capture" type="file" accept="image/png, image/jpg, image/jpeg" required>
                            </div>
                            <div class="row col-12 m-0 p-0 align-items-center justify-content-center my-1">
                                <figure class="col-12 col-lg-8 h6">
                                    <img 
                                    class="col-12"
                                    src=""
                                    alt="" 
                                    id="mobile-payment-capture-displayer"
                                    onclick="ZoomInImage(this.src)"
                                    >
                                </figure>
                            </div>
                        </div>

                        <!-- Transfer -->
                        <div class="row m-0 p-0 col-12 my-3 pay-collect-container d-none" id="transfer-pay-data-container">
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <h3 class="col-12 text-center h3">Tras realizar la transferencia registre los siguientes datos</h3>
                            </div>
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="transfer-bank">Banco del emisor</label>
                                <div class="col-12 col-lg-7 p-0">
                                    <select class="select2" id="transfer-bank">
                                        <option value="">&nbsp;</option>
                                        <?php foreach($banks as $bank) { ?>
                                            <option value="<?= $bank['id'] ?>"><?= $bank['name'] ?></option>
                                        <?php } ?>
                                    </select>
                                </div>
                            </div>
    
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="transfer-ref">Referencia de la transacción</label>
                                <input value="123456" class="col-12 col-lg-7 form-control" autocomplete="off" id="transfer-ref" type="text" maxlength="11" minlength="6" placeholder="Referencia completa" onkeypress="return (event.charCode >= 48 && event.charCode <= 57)" required>
                            </div>
    
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="transfer-document-number">Cédula del emisor</label>
                                <select class="col-lg-2 form-control" id="transfer-document-letter">
                                    <option value="">&nbsp;</option>
                                    <?php foreach($document_letters as $letter) { ?>
                                        <option value="<?= $letter ?>" <?= $letter === 'V' ? 'selected' : '' ?> ><?= $letter ?></option>
                                    <?php } ?>
                                </select>
                                <input value="2134925" class="col-11 col-lg-5 form-control" autocomplete="off" id="transfer-document-number" placeholder="Cédula de quien pagó" type="text" onkeypress="return (event.charCode >= 48 && event.charCode <= 57)" required>
                            </div>  
        
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="transfer-price">Monto de la transacción</label>
                                <input value="5.000,00" class="col-12 col-lg-7 form-control text-right amount-input" autocomplete="off" id="transfer-price" type="text" required>
                            </div>
        
                            <div class="row col-12 m-0 p-0 align-items-center my-1">
                                <label class="col-12 col-lg-5 text-right align-middle m-0 h6" for="transfer-capture">Capture o comprobante de pago <br> (Máximo 1Mb)</label>
                                <input class="col-12 col-lg-7 text-right h6 m-0" required id="transfer-capture" type="file" accept="image/png, image/jpg, image/jpeg" required>
                            </div>
                            <div class="row col-12 m-0 p-0 align-items-center justify-content-center my-1">
                                <figure class="col-12 col-lg-8 h6">
                                    <img 
                                    class="col-12"
                                    src=""
                                    alt="" 
                                    id="transfer-capture-displayer"
                                    onclick="ZoomInImage(this.src)"
                                    >
                                </figure>
                            </div>       
                        </div>
                    </div>

                    <div class="row col-12 m-0 p-0 align-items-center mt-5 d-none" id="register-payment-container">
                        <?php include_once '../common/partials/loading_icon.php' ?>
                        <button type="button" class="btn btn-success m-0 mx-auto" onclick="RegisterPayment()">
                            Confirmar
                        </button>
                    </div>
                </div>
            </div>
        </section>

    </div>
</main>

<?php include_once '../common/footer.php'; ?>

<?php include_once '../common/partials/pay_form/fetchs.php'; ?>
<?php include_once '../common/partials/pay_form/initializations.php'; ?>
<?php include_once '../common/partials/pay_form/utils_functions.php'; ?>

<?php include_once '../common/partials/pay_form/element_builder.php'; ?>
<?php include_once '../common/partials/pay_form/product_module.php'; ?>
<?php include_once '../common/partials/pay_form/checkout_module.php'; ?>

<script src="<?= $base_url ?>/vendors/theme/js/amount_input.js"></script>

