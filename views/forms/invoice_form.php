<?php
$admitted_user_types = ['Super', 'Cajero', 'Administrador'];
include_once '../../utils/validate_user_type.php';
include_once '../../utils/Auth.php';

include_once '../../models/coin_model.php';
$coin_model = new CoinModel();

$latest = $coin_model->GetCoinByName('Dólar');
$lastRateDate = new DateTime($latest['price_created_at'], new DateTimeZone('America/Caracas'));
$today = new DateTime('now', new DateTimeZone('America/Caracas'));
if($lastRateDate->format('Y-m-d') !== $today->format('Y-m-d')){
    $error = 'Antes de nada, se requiere que la tasa del dólar esté actualizada al día de hoy';
    header("Location: $base_url/views/forms/update_coin_price.php?error=$error&usd=1");
    exit;
}

include_once '../common/header.php';

include_once '../../models/account_model.php';
include_once '../../models/bank_model.php';
include_once '../../models/sale_point_model.php';
include_once '../../models/payment_method_model.php';
include_once '../../models/product_model.php';
include_once '../../models/siacad_model.php';
include_once '../../models/invoice_model.php';
include_once '../../models/global_vars_model.php';
include_once '../../models/remote_payments_model.php';

$account_model = new AccountModel();
$bank_model = new BankModel();
$sale_point_model = new SalePointModel();
$payment_method_model = new PaymentMethodModel();
$remote_payments_model = new RemotePaymentsModel();
$product_model = new ProductModel();
$siacad = new SiacadModel();
$invoice_model = new InvoiceModel();
$global_vars_model = new GlobalVarsModel();

$accounts = $account_model->GetAccounts();
$banks = $bank_model->GetActivebanks();
$sale_points = $sale_point_model->GetSalePoints();
$payment_methods = $payment_method_model->GetAllPaymentMethodTypes();
$payment_blocked_fields = $payment_method_model->GetBlockedFields($payment_methods);
$coins = $coin_model->GetActiveCoins();
$coinHistories = $coin_model->GetOrderedCoinHistories();
$products = $product_model->GetActiveProducts();
$global_vars = $global_vars_model->GetGlobalVars(true);
$periods = $siacad->GetPeriods();

$currentPeriod = $siacad->GetCurrentPeriodo();
$periodId = $currentPeriod['idperiodo'];
$payments = $remote_payments_model->GetAccountPaymentsWihtoutInvoice($currentPeriod['fechainicio'], $currentPeriod['fechafin']);

$latest = $invoice_model->GetLatestInvoiceNumbers();

?>

<form 
    action="../../controllers/handle_invoice.php" 
    method="POST"
    class="row justify-content-center"
    id="invoice_form"
    onkeydown="return event.key != 'Enter';"
    >
    <div class="col-12 row justify-content-center x_panel">
        <?php $btn_url = '../tables/search_invoices_of_today.php'; include_once '../layouts/backButton.php'; ?>
    </div>

    <div class="col-12 justify-content-center px-5 mt-4">
        <div class="d-flex justify-content-around align-items-center x_panel flex-wrap">
            <div class="col-12 text-center">
                <h3 class="h1 text-black">Seleccionar fecha de la tasa</h3>
            </div>
            <div class="col-12 text-center">
                <input id="rate-date" class="form-control mx-auto col-3 fs-1" type="date" name="rate-date" value="<?= date('Y-m-d') ?>">
            </div>

            <div class="col-12 text-center">
                <h3 class="h5 text-black">
                    Click en la moneda para ver las 7 tasas más recientes
                </h3>                
            </div>

            <?php foreach($coins as $coin) { if($coin['name'] === 'Bolívar') continue; ?>
                <table class="table table-bordered col-3">
                    <tr class="text-center align-middle h4">
                        <td id="<?= $coin['name'] ?>" class="bg-theme text-white fw-bold" style="cursor:pointer" onclick="DisplayCoinHistory(this.id)">
                            <?= $coin['name'] ?>
                        </td>
                        <td id="<?= $coin['name'] ?>-rate"><?= $coin['price'] ?></td>
                    </tr>
                </table>
            <?php } ?>
        </div>
    </div>

    <div class="col-12 justify-content-center px-5 mt-4">
        <div class="d-flex justify-content-center align-items-center flex-column">
            <div class="col-12 text-center">
                <h1 class="h1 text-black">Registrar nueva factura</h1>
            </div>

            <div class="x_panel row col-12 m-0 p-0 justify-content-center align-items-center my-2">
                <div class="row col-12 my-2 justify-content-start my-3">
                    <div class="row col-4">
                        <div class="row m-0 p-0 align-items-center justify-content-center justify-content-md-end col-12 col-md-4">
                            <label class="h6 m-0 fw-bold px-2" for="invoice_number">Nº Factura</label>
                        </div>
                        <div class="row col-12 col-md-8 m-0 p-0 justify-content-center justify-content-md-start">
                            <input 
                            id="invoice_number" 
                            name="invoice_number" 
                            class=" form-control col-10 col-md-8" 
                            placeholder="Número de factura" 
                            required 
                            disabled
                            value="<?= $latest['invoice_number'] ?>" 
                            type="text" 
                            onkeypress="return (event.charCode >= 48 && event.charCode <= 57)"
                            >
                        </div>
                    </div>

                    <div class="row col-4">
                        <div class="row m-0 p-0 align-items-center justify-content-center justify-content-md-end col-12 col-md-4">
                            <label class="h6 m-0 fw-bold px-2" for="control_number">Nº Control</label>
                        </div>
                        <div class="row col-12 col-md-8 m-0 p-0 justify-content-center justify-content-md-start">
                            <input 
                            id="control_number" 
                            name="control_number" 
                            class=" form-control col-10 col-md-8" 
                            placeholder="Número de control" 
                            required 
                            disabled
                            value="<?= $latest['control_number'] ?>" 
                            type="text" 
                            onkeypress="return (event.charCode >= 48 && event.charCode <= 57)"
                            >
                        </div>
                    </div>

                    <div class="row col-4">
                        <div class="row m-0 p-0 align-items-center justify-content-center justify-content-md-end col-12 col-md-4">
                            <label class="h6 m-0 fw-bold px-2">Periodo</label>
                        </div>
                       <div class="row col-12 col-md-8 m-0 p-0 justify-content-center justify-content-md-start">
                            <input readonly id="invoice-period" name="invoice-period" class=" form-control col-10 col-md-8"  value="<?= $currentPeriod['nombreperiodo'] ?>" type="text" >
                        </div>
                    </div>
                    
                </div>
            </div>

            <div class="x_panel row col-12 m-0 p-0 justify-content-center align-items-center pt-2">              
                <div class="row col-12 my-2 justify-content-start">
                    <div class="row m-0 p-0 col-6 justify-content-center align-items-center">
                        <div class="row col-12 justify-content-center align-items-center">
                            <div class="row m-0 h-100 p-0 align-items-center justify-content-center justify-content-md-end col-12 col-md-3">
                                <label class="h6 m-0 fw-bold px-2 my-auto" for="cedula">Cliente</label>
                            </div>

                            <div class="row m-0 p-0 col-12 col-md-8">
                                <select class="form-control col-4 col-lg-2" name="cedula_letter" id="cedula_letter">
                                    <option value="V" selected>V</option>
                                    <option value="E">E</option>
                                </select>

                                <input id="cedula" name="cedula" type="text" class="col-8 col-lg-6 form-control " placeholder="Cédula" autocomplete="off">
                            </div>

                        </div>
                        <div class=" row col-12 col-md-9 m-0 p-0 justify-content-center justify-content-md-start ">                           
                            <div class="row m-0 p-0 col-12 justify-content-center my-2">
                                <a class="d-none" href="<?= $base_url . '/views/detailers/client_details.php?id=' ?>" target="_blank" id="account-link">
                                    <button class="btn btn-info" type="button">
                                        Ver cliente
                                    </button>
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="row m-0 p-0 col-6 justify-content-center align-items-start">
                        <div class="row col-12 justify-content-center align-items-center">
                            <div class="row m-0 h-100 p-0 align-items-center justify-content-center justify-content-md-end col-12 col-md-3">
                                <label class="h6 m-0 fw-bold px-2 my-auto" for="known-incomes">Pagos remotos</label>
                            </div>

                            <div class="row m-0 p-0 col-12 col-md-9">
                                <div class="row m-0 p-0 col-12 col-md-10">
                                    <select id="known-incomes" name="known-income" class="form-control col-10 col-md-8 select2" onchange="PaymentSelecting(this)">
                                        <option value="">&nbsp;</option>
                                        <?php foreach($payments as $payment) { ?>
                                            <option value="<?= $payment['id'] ?>">
                                                <?= '(' . $payment['cedula'] . ') ' . $payment['fullname'] . ' Bs. ' . $payment['price'] ?>
                                            </option>
                                        <?php } ?>
                                    </select>
                                </div>
                            </div>

                            <div class=" row col-12 col-md-9 m-0 p-0 justify-content-center justify-content-md-start ">                           
                                <div class="row m-0 p-0 col-12 justify-content-center my-2">
                                    <a class="d-none" target="_blank" id="remote-payment-link">
                                        <button class="btn btn-info" type="button">
                                            Ver pago remoto
                                        </button>
                                    </a>
                                </div>
                            </div>
                        </div>                        
                    </div>
                </div>

                <div class="row col-12 m-0 p-0">
                    <?php include_once '../common/partials/loading_icon.php' ?>
                </div>

                <div class="row col-12 m-0 p-0 justify-content-center" id="period-buttons-container">
                </div>

                <div class="row col-12 my-2 justify-content-start align-items-start">
                    <div class="row col-12 col-md-6 my-2 justify-content-start">                    
                        <div class="row m-0 p-0 col-12 justify-content-center my-2 d-none" id="debt-container">
                            <table class="col-10 table table-bordered border border-black text-center h4">
                                <thead>
                                    <tr class="bg-theme text-white fw-bold">
                                        <th>Producto</th>
                                        <th>Bolívares</th>
                                        <th>Dólares</th>
                                    </tr>
                                </thead>
                                <tbody class="h5" id="debt-table">
                                </tbody>
                            </table>
                        </div>
                    </div>
    
                    <div class="row col-12 col-md-6 my-2 justify-content-start">
                        <div class="row col-12 m-0 p-2 justify-content-center d-none" id="invoices">
                            <table class="table table-bordered border border-black">
                                <thead class="text-center bg-theme text-white">
                                    <tr class="h4 m-0">
                                        <th class="border border-black" colspan="6">Estado de cuenta en este periodo</th>
                                    </tr>
                                    <tr class="h5 m-0">
                                        <th class="border border-black">Mes</th>
                                        <th class="border border-black">Pagado</th>
                                        <th class="border border-black">Moroso</th>
                                        <th class="border border-black">Abonado</th>
                                        <th class="border border-black">Absuelto</th>
                                        <th class="border border-black">Ver</th>
                                    </tr>
                                </thead>
                                <tbody id="invoice-table">                        
                                </tbody>
                            </table>
                        </div>
    
                        <div class="row col-12 m-0 p-2 justify-content-center d-none text-success h3" id="scholarship">
                        </div>

                        <div class="row col-12 m-0 p-2 justify-content-center d-none text-info h3" id="company">
                        </div>
                    </div>
                </div>

            </div>

            <div class="x_panel row col-12 m-0 p-0 justify-content-center align-items-start pt-2 my-2 border-top">
                <div class="col-12 d-flex align-items-center">
                    <div class="row col-6 m-0 p-0 align-items-center">
                        <h2 class="h2">
                            Productos
                        </h2>
                        <button class="btn btn-info p-2 m-0 d-flex align-items-center" type="button" onclick="AddProduct()" style="margin-left:10px !important;" title="Añadir producto">
                            <i class="fa fa-plus" style="font-size:20px"></i>
                        </button>
                    </div>

                    <div class="row col-6 m-0 p-0 justify-content-end px-3">
                        <button class="btn btn-danger p-2 m-0 d-flex align-items-center" type="button" onclick="DeleteAllProducts()" style="margin-left:10px !important;" title="Borrar todos los productos">
                            <i class="fa fa-trash" style="font-size:20px"></i>
                        </button>
                    </div>
                </div>
                <div class="col-12">
                    <table class="col-12 table table-bordered">
                        <thead class="text-center">
                            <tr class="bg-theme text-white">
                                <th class="p-1 col-4 align-middle">Producto</th>
                                <th class="p-1 col-2 align-middle">Mes</th>
                                <th class="col-2 align-middle">Periodo</th>
                                <th class="p-1 align-middle">Monto base ($)</th>
                                <th class="p-1 align-middle">Total (Bs)</th>
                                <th class="p-1 align-middle">Borrar</th>
                            </tr>
                        </thead>
                        <tbody id="product-table">
                        </tbody>
                        <tr>
                            <td class="text-right align-middle h5 fw-bold p-1 bg-theme text-white" colspan="2">Total</td>
                            <td class="text-center fw-bold h4 p-1" id="products-total"></td>
                            <td class="text-center fw-bold h4 p-1" id="products-total-bs"></td>
                    </table>
                </div>
            </div>


            <div class="x_panel row col-12 m-0 p-0 justify-content-center align-items-start pt-2 my-2 border-top">
                <div class="col-12 d-flex align-items-center">
                    <h2 class="h2">
                        Métodos de pago
                    </h2>
                    <button class="btn btn-info p-2 m-0 d-flex align-items-center" type="button" onclick="AddPayment()" style="margin-left:10px !important;" title="Añadir método de pago">
                        <i class="fa fa-plus" style="font-size:20px"></i>
                    </button>
                </div>
                <div class="col-12">
                    <table class="col-12 table table-bordered">
                        <thead class="text-center">
                            <tr class="bg-theme text-white">
                                <th class="p-1 align-middle" style="width:11%">Método</th>
                                <th class="p-1 align-middle px-5" style="width:10%">Moneda</th>
                                <th class="p-1 align-middle" style="width:17%">Banco</th>
                                <th class="p-1 align-middle px-5" style="width:13%">Pto de venta</th>
                                <th class="p-1 align-middle px-5" style="width:13%">Nº Doc.</th>
                                <th class="p-1 align-middle" style="width:12%">Monto</th>
                                <th class="p-1 align-middle" style="width:12%">Total</th>
                                <th class="p-1 align-middle" style="width:15%">Borrar</th>
                            </tr>
                        </thead>
                        <tbody id="payment-table">
                        </tbody>
                        <tr>
                            <td class="text-right h5 fw-bold p-1" colspan="6">Total</td>
                            <td class="text-center fw-bold h4 p-1" id="payment-total"></td>
                        </tr>
                        <tr>
                            <td class="bg-theme text-white text-right h5 fw-bold p-1" colspan="6">Diferencia</td>
                            <td class="text-center fw-bold h4 p-1" id="payment-diff"></td>
                            <td class="text-center fw-bold h4 p-1" id="payment-diff-usd"></td>
                        </tr>
                    </table>
                </div>
            </div>

            <div class="x_panel row col-12 m-0 p-0 justify-content-center align-items-start pt-2 my-2 border-top d-none" id="igtf-table">
                <div class="col-12 d-flex align-items-center">
                    <h2 class="h2 col-6">
                        IGTF
                    </h2>
                    <h4 class="h4 col-6 text-right text-black fw-bold" id="igtf-total-label">
                    </h4>
                </div>
                <div class="col-12">
                    <table class="col-12 table table-bordered">
                        <thead class="text-center">
                            <tr class="bg-theme text-white">
                                <th class="p-1 align-middle" style="width:11%">Método</th>
                                <th class="p-1 align-middle px-5" style="width:10%">Moneda</th>
                                <th class="p-1 align-middle" style="width:17%">Banco</th>
                                <th class="p-1 align-middle px-5" style="width:13%">Pto de venta</th>
                                <th class="p-1 align-middle px-5" style="width:13%">Nº Doc.</th>
                                <th class="p-1 align-middle" style="width:12%">Monto</th>
                                <th class="p-1 align-middle" style="width:12%">Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>
                                    <div class="d-flex justify-content-center m-0">
                                        <select class="form-control" name="igtf-method" id="igtf-method" disabled>
                                            <option value=""></option>
                                            <?php foreach($payment_methods as $payment_method) { ?>
                                                <option value="<?= $payment_method['id'] ?>"><?= $payment_method['name'] ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                </td>
                                <td>
                                    <div class="d-flex justify-content-center m-0">
                                        <select class="form-control" name="igtf-coin" id="igtf-coin" disabled>
                                            <option value=""></option>
                                            <?php foreach($coins as $coin) { ?>
                                                <option value="<?= $coin['id'] ?>"><?= $coin['name'] ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                </td>                                                               
                                 <td>
                                    <div class="d-flex justify-content-center m-0">
                                        <select class="select2" name="igtf-bank" id="igtf-bank" disabled>
                                            <option value=""></option>
                                            <?php foreach($banks as $bank) { ?>
                                                <option value="<?= $bank['id'] ?>"><?= $bank['name'] ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                </td>
                                <td>
                                    <div class="d-flex justify-content-center m-0">
                                        <select class="form-control" name="igtf-salepoint" id="igtf-salepoint" disabled onchange="IGTFSalePointSelecting(this.value)">
                                            <option value=""></option>
                                            <?php foreach($sale_points as $sale_point) { ?>
                                                <option value="<?= $sale_point['id'] ?>"><?= $sale_point['code'] ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                </td>

                                <td>
                                    <input class="col-12 form-control" type="text" name="igtf-document" id="igtf-document" disabled autocomplete="off" placeholder="Referencia completa">
                                </td>

                                <td>
                                    <input class="col-12 form-control" type="text" name="igtf-price" id="igtf-price" onkeypress="return ((event.charCode >= 48 && event.charCode <= 57) || event.charCode === 46)"  disabled autocomplete="off">
                                </td>

                                <td>
                                    <input class="col-12 form-control" type="text" id="igtf-total" disabled>
                                </td>
                            </tr>

                        </tbody>
                    </table>
                </div>
            </div>


            <div class="row col-12 m-0 p-0 justify-content-around align-items-start pt-4 border-top">
                <div class="row col-6 m-0 p-3">
                    <label class="h6 m-0 fw-bold px-2" for="observation">Observación</label>
                    <textarea 
                    class="col-12 form-control" 
                    rows="3" 
                    maxlength="255" 
                    name="observation" 
                    id="observation"
                    ></textarea>
                </div>
            </div>


            <div class="row col-12 m-0 p-0 justify-content-center my-5">
                <button type="submit" class="btn btn-success fw-bold">Registrar</button>
            </div>
        </div>
    </div>
</form>

<script>
    const myForm = document.getElementById('invoice_form')
    myForm.addEventListener('submit', ValidateForm)

    function ValidateForm(e){
        e.preventDefault()
        var error = ''
        var productTotal = parseFloat(document.getElementById('products-total-bs').innerHTML.replaceAll('Bs. ', ''))
        var paymentTotal = parseFloat(document.getElementById('payment-total').innerHTML.replaceAll('Bs. ', ''))

        /*
        Validación comentada para testear más cómodamente, al final hay que descomentar esto
        var invalidValues = [0, undefined]
        if(
            productTotal  in invalidValues || 
            paymentTotal in invalidValues ||
            isNaN(productTotal) || isNaN(paymentTotal)
        ){
            error = 'Para facturar se necesita al menos un producto y un método de pago'
        }
        
        if(error === ''){
            if(paymentTotal > productTotal)
                error = 'No se puede facturar un monto inferior al total de los métodos de pago'
        }

        */
        
        // Lista de los ids de los productos que requieren ser validados
        var admittedIds = [
            parseInt(productIds['Mensualidad']),
            parseInt(productIds['Diferencia Mensualidad']),
            parseInt(productIds['Saldo Mensualidad']),
            parseInt(productIds['Abono Mensualidad']),
            parseInt(productIds['FOC'])
        ]

        // Para validar que el orden de los meses sea correcto, primero crearemos una estructura dentro de cashierIntents (intenciones del cajero)
        // Dicha variable contendrá {'periodo': 'months': {'mes1': {paid, debt, partial, remaining}, 'mes2'...}, foc: La cantidad de FOCs que se le intentan cobrar}
        // paid especifica si el cajero está intentando cobrarle el mes al estudiante (Mensualidad)
        // debt especifica si el cajero está intentando cobrarle mora al estudiante (Diferencia mensualidad)
        // partial especifica si el cajero está intentando cobrarle el mes al estudiante luego de que este abonara (Abono mensualidad)
        // remaining especifica si el cajero está intentando cobrarle lo que le falta para pagar el mes (Saldo Mensualidad)

        var cashierIntents = {}
        for(let i = 1; i <= nextProduct; i++){
            if(document.getElementById('product-id-' + i) === null)
                continue

            var productId = parseInt(document.getElementById('product-id-' + i).value)
            if(!admittedIds.includes(productId)) // No es un producto relacionado con una mensualidad
                continue

            var month = document.getElementById('product-month-' + i).value
            var monthName = GetMonthNameByNumber(month)
            var period = document.getElementById('product-period-' + i).value

            if(cashierIntents[period] === undefined)
                cashierIntents[period] = {months: {}, foc: 0}

            if(cashierIntents[period].months[monthName] === undefined)
                cashierIntents[period].months[monthName] = {paid: 0, debt: 0, partial: 0, remaining: 0}
            
            if(productId === parseInt(productIds['Mensualidad']))
                cashierIntents[period].months[monthName].paid = 1
        
            if(productId === parseInt(productIds['Diferencia Mensualidad']))
                cashierIntents[period].months[monthName].debt = 1

            if(productId === parseInt(productIds['Abono Mensualidad']))
                cashierIntents[period].months[monthName].partial = 1            

            if(productId === parseInt(productIds['Saldo Mensualidad']))
                cashierIntents[period].months[monthName].remaining = 1

            if(productId === parseInt(productIds['FOC']))
                cashierIntents[period].foc++
        }

        // TODO: Acomodar los FOCs, ya que puede pagar más de uno
        if(Object.keys(cashierIntents).length > 0){
            // Si hay información dentro es que se ha recibido algún producto relacionado con mensualidades o FOC
            // Por lo tanto ahora debemos contrastar las intenciones del cajero con el estado de cuenta del estudiante
            // Y así poder comprobar que no esté intentando cobrarle un mes por adelantado o una diferencia mensualidad donde no la hay

            var myPeriods = availablePeriods.slice().reverse() // Los periodos ordenados del más antiguo al más reciente
            var youngestReached = false
            var previousFOCWasPaid = true
            for(let i = 0; i < myPeriods.length; i++){
                var period = myPeriods[i]

                if(period === youngestPayablePeriod)
                    youngestReached = true

                // Iteramos hasta que encontremos el periodo pagable más antiguo y empezamos desde ahí
                if(!youngestReached)
                    continue

                if(cashierIntents[period] === undefined){
                    if(period === youngestPayablePeriod){ // El primer periodo pagable no está entre los productos
                        error = 'El primer periodo que debería ser facturado es ' + youngestPayablePeriod
                        break
                    }
                    else{                              
                        continue // El periodo no está entre los productos
                    }
                }

                if(previousFOCWasPaid === false){
                    // El estudiante NO pagó FOC el periodo anterior
                     if(cashierIntents[period].foc === 1){ // Se está intentando cobrar un FOC de un periodo adelantado sin pagar el anterior
                        error = 'Se intentó cobrar el FOC del periodo ' + period + ' sin haber cobrado los FOCs anteriores'
                        break
                    }
                }

                if(debtData.data[period].foc === 0){
                    // El estudiante ya pagó el FOC del periodo
                    if(cashierIntents[period].foc === 1){ // Se está intentando cobrar un FOC cuando el estudiante ya lo pagó
                        error = 'El estudiante ya pagó FOC en el periodo ' + period
                        break
                    }
                }

                if(debtData.data[period].foc > 0 && cashierIntents[period].foc === 0){
                    // El estudiante debe FOC y no se le va a cobrar en esta transacción, por lo tanto, no ha pagado el FOC de este periodo
                    previousFOCWasPaid = false
                }

                var previousMonthWasFullPaid = true
                var manteinMonthSucession = true
                for(let month in accountStates.data[period]){
                    var currentAccountState = accountStates.data[period][month]
                    var msgTemplate = 'el mes ' + month + ' del ' + period

                    if(cashierIntents[period].months[month] === undefined){ // El mes no se encuentra entre los conceptos
                        var monthNumber = GetMonthNumberByName(month)
                        if(parseInt(monthNumber) === parseInt(youngestPayableMonth[period])){ // Es el primer mes pagable y no hay ninguna intención de cobrarlo
                            error = 'El primer mes pagable es ' + msgTemplate + '. Pero ese mes no se encuentra entre los conceptos'
                            break
                        }

                        // El estudiante no ha pagado el primer mes pagable
                        if(currentAccountState.paid === 0){
                            previousMonthWasFullPaid = false
                            manteinMonthSucession = false
                        }
                        continue
                    }
                    else{
                        if(manteinMonthSucession === false){ // Se está intentando pagar un mes por adelantado
                            error = 'Se está intentando cobrar ' + msgTemplate + ' por adelantado sin haber pagado los meses anteriores'
                        }
                    }
                    
                    var currentIntent = cashierIntents[period].months[month]

                    if(previousMonthWasFullPaid === false){
                        // El mes anterior no ha sido pagado por completo con una Mensualidad o Saldo Mensualidad
                        if(currentIntent.paid === 1 || currentIntent.debt === 1 || currentIntent.partial === 1 || currentIntent.remaining === 1){
                            // Se intentó cobrar una Mensualidad, Saldo Mensualidad, Diferencia Mensualidad, Abono Mensualidad
                            // Sin que los meses anteriores fuesen pagados por completo
                            error = 'Se intentó cobrar un concepto de mensualidad para ' + msgTemplate + ' sin haber pagado los meses anteriores'
                            break
                        }
                    }

                    if(currentAccountState.paid === 1){
                        if(currentIntent.paid === 1 || currentIntent.debt === 1 || currentIntent.partial === 1 || currentIntent.remaining === 1){
                            // Se intentó cobrarle una mensualidad, diferencia mensualidad o abono mensualidad a un mes que ya está pagado
                            error = 'El estudiante ya está solvente en ' + msgTemplate
                            break
                        }
                    }

                    if(currentAccountState.paid === 0 && currentAccountState.debt === 1){
                        // El estudiante NO ha pagado el mes y está moroso
                        if((currentIntent.paid === 1 || currentIntent.remaining === 1) && currentIntent.debt === 0){ // Intentando pagar el mes sin haber pagado la mora
                            error = 'El estudiante debe pagar la mora antes de poder pagar ' + msgTemplate
                            break
                        }

                        if(currentIntent.partial === 1 && currentIntent.debt === 0){ // Intentando abonar sin haber pagado la mora
                            error = 'El estudiante debe pagar la mora antes de poder abonar ' + msgTemplate
                            break
                        }                           
                    }

                    if(currentAccountState.paid === 0 && currentAccountState.debt === 0){
                        // El estudiante NO ha pagado el mes y NO está moroso
                        if(currentIntent.debt === 1){ // Intentando cobrarle la mora sin estar moroso
                            error = 'No puedes cobrarle la mora a un estudiante que no está moroso en ' + msgTemplate
                            break
                        }
                    }

                    if(currentAccountState.partial === 1){
                        // El estudiante ha abonado anteriormente al mes
                        if(currentIntent.paid === 1){ // Intentando cobrarle una Mensualidad cuando en realidad debería ser un Saldo Mensualidad
                            error = 'El estudiante ha abonado ' + msgTemplate + '. Por lo tanto se debe utilizar el concepto "Saldo Mensualidad" y no "Mensualidad"'
                            break
                        }
                    }

                    if(currentAccountState.partial === 0){
                        // El estudiante NO ha abonado anteriormente al mes
                        if(currentIntent.remaining === 1){ // Intentando cobrarle un Saldo Mensualidad cuando el estudiante no ha abonado nada
                            error = 'El estudiante ha abonado ' + msgTemplate + '. Por lo tanto se debe utilizar el concepto "Saldo Mensualidad" y no "Mensualidad"'
                            break
                        }
                    }

                    // Si llega hasta acá es que todas las validaciones de conceptos están bien
                    if(currentIntent.paid === 0 && currentIntent.remaining === 0){
                        // No se terminó de pagar el mes, por lo tanto, no se pueden aceptar pagos de meses futuros
                        previousMonthWasFullPaid = false
                    }
                }

                if(error !== '')
                    break
            }
        }

        if(error === ''){
            Swal.fire({
            title: "Confirmación",
            html: "¿Desea crear la factura?",
            showCancelButton: true,
            confirmButtonText: "Proceder",
            denyButtonText: 'Cancelar',
            allowOutsideClick: false,
            allowEscapeKey: false,
            }).then((result) => {
                if (result.isConfirmed) {
                    myForm.submit()
                }
            });
        }
        else{
            Swal.fire({
                title: "Error",
                icon:'error',
                html: error,
            })            
        }
    }
</script>

<?php include_once '../common/footer.php'; ?>

<?php include_once '../common/partials/invoice_form/initializations.php'; ?>
<?php include_once '../common/partials/invoice_form/fetchs.php'; ?>
<?php include_once '../common/partials/invoice_form/element_builder.php'; ?>

<?php include_once '../common/partials/invoice_form/account_module.php'; ?>
<?php include_once '../common/partials/invoice_form/coin_module.php'; ?>
<?php include_once '../common/partials/invoice_form/igtf_module.php'; ?>
<?php include_once '../common/partials/invoice_form/invoice_module.php'; ?>
<?php include_once '../common/partials/invoice_form/payment_methods_module.php'; ?>
<?php include_once '../common/partials/invoice_form/products_module.php'; ?>
<?php include_once '../common/partials/invoice_form/utils_functions.php'; ?>
