<?php
$admitted_user_types = ['Estudiante'];
include_once '../utils/Auth.php';
include_once '../utils/Validator.php';

session_start();

$error = '';
if(Auth::UserLevelIn($admitted_user_types) === false)
    $error = 'Permiso denegado. Cierre sesión e inicie nuevamente';

if($error === ''){
    $inputJSON = file_get_contents('php://input');
    $post = json_decode($inputJSON, TRUE);
    
    if($post === NULL){
        $error = 'POST vacío';
    }
}

if($error === ''){
    $mandatory_fields = [
        'payData',
        'payment_method_type',
        'products'
    ];

    foreach($mandatory_fields as $field){
        if(!isset($post[$field])){
            $error = 'No se recibió el campo "' . $field . '"';
            break;
        }
    }
}

if($error === ''){
    include_once '../models/siacad_model.php';
    $siacad = new SiacadModel();

    $target_student = $siacad->GetEstudianteByCedula($_SESSION['neocaja_cedula']);
    if($target_student === false)
        $error = 'Usted no está registrado como estudiante en el SIGEA';
}

if($error === ''){
    include_once '../models/account_model.php';
    $account_model = new AccountModel();

    $target_account = $account_model->GetAccountByCedula($_SESSION['neocaja_cedula'], $_SESSION['neocaja_cedula_letter']);
    if($target_account === false)
        $error = 'Usted no está registrado en el sistema de caja';
}

if($error === ''){
    $payData = $post['payData'];
    if(
        $target_account['cedula'] !== $_SESSION['neocaja_cedula']
        ||
        $target_account['cedula_letter'] !== $_SESSION['neocaja_cedula_letter']
    )
        $error = 'Solo se pueden reportar pagos remotos desde su cuenta para su propia cuenta';
}

if($error === ''){
    try{
        $rateDate = new DateTime($payData['date']);
    }
    catch(Exception $e){
        $error = 'Fecha de la tasa inválida inválida';
    }
}

if($error === ''){
    include_once '../models/coin_model.php';
    $coin_model = new CoinModel();
    $usd = $coin_model->GetCoinPriceOfDateByName('Dólar', $rateDate->format('Y-m-d'));
    if($usd === false)
        $error = 'No existe la tasa del dólar para el día ' . $rateDate->format('d/m/Y');
}

if($error === ''){
    // Aquí comienza la validación de los productos
    if(count($post['products']) === 0){
        $error = 'No se seleccionaron productos';
    }
}

if($error === ''){
    include_once '../models/product_model.php';
    include_once '../models/invoice_model.php';

    $product_model = new ProductModel();
    $invoice_model = new InvoiceModel();

    $periodList = array_reverse($siacad->GetPeriodsOfStudent($target_account['cedula']));

    $availableProducts = $product_model->GetPayableProductsOfStudent($target_account, $periodList);
    $partialMonthly = $product_model->GetProductByName('Abono Mensualidad');
    $focProduct = $product_model->GetProductByName('FOC');
    $usdValue = floatval($usd['price']);

    $productsFinalPrice = 0;
    $productsOk = 0;

    // Chequeamos que los productos recibidos estén correctos
    foreach($post['products'] as $studentProduct){
        $productsFinalPrice += $studentProduct['price'];
        
        if($studentProduct['id'] === intval($partialMonthly['history_id'])){                    
            // Es un abono mensualidad
            $debt = $invoice_model->GetSpecificDebtOfStudent($target_account['id'], $studentProduct['period'], $studentProduct['month']);
            if($studentProduct['price'] >= $debt){
                $error = 'Se intentó abonar un monto mayor (' . $studentProduct['price'] . '$) al restante por pagar en la mensualidad ' . $this->month_translate[strval($studentProduct['month'])] . ' ' . $studentProduct['period'];
                $error .= '. Deuda: ' . $debt . '$';
                break;
            }

            $productsOk++;
            continue;
        }

        if($studentProduct['id'] === intval($focProduct['history_id'])){
            // Es un FOC                    
            if(round(floatval($focProduct['price']), 2) !== round($studentProduct['price'], 2)){
                $studentBsValue = $studentProduct['price'] * $usdValue;
                $realBsValue = ($focProduct['price']) * $usdValue;
                $error = 'Se ha recibido un monto alterado para el producto ' . $studentProduct['name'] . ' (' . $studentBsValue. ') cuando en realidad debería ser: ' . $realBsValue;
                break;
            }

            $productsOk++;
            continue;
        }

        
        foreach($availableProducts as $realProduct){
            if($studentProduct['id'] === intval($realProduct['id'])){
                if(intval($studentProduct['simple']) === 1){
                    // Un producto que no es mensualidad
                    $targetPrice = round(floatval($realProduct['price']), 2);
                }
                else{
                    // Es una mensualidad
                    if(
                        $studentProduct['period'] === $realProduct['period']
                        &&
                        $product_model->month_translate[strval($studentProduct['month'])] === $realProduct['month']
                    ){
                        $targetPrice = round(floatval($realProduct['price']), 2);                        
                    }
                }

                if($targetPrice !== round($studentProduct['price'], 2)){
                    $studentBsValue = $studentProduct['price'] * $usdValue;
                    $realBsValue = ($realProduct['price']) * $usdValue;
                    $error = 'Se ha recibido un monto alterado para el producto ' . $studentProduct['name'] . ' (' . $studentBsValue. ') cuando en realidad debería ser: ' . $realBsValue;
                    break;
                }
            }            
        }        
    
        if($error !== '')
            break;

        $productsOk++;
    }
}
            
if($error === ''){
    if($productsOk !== count($post['products']))
        $error = 'Se ha detectago alguna inconsistencia entre los productos seleccionados y los productos reales';
}

if($error === ''){       
    $bsFinalPrice = round($productsFinalPrice * $usdValue, 2);
    $bsStudentPrice = round(floatval($payData['price']), 2);

    if(
        (
        ($bsFinalPrice - 0.01) <= $bsStudentPrice
        &&
        ($bsFinalPrice + 0.01) >= $bsStudentPrice
        ) === false
    )
        $error = 'El monto del pago (' . $payData['price'] . ') y el monto de los productos (' . $bsFinalPrice . ') no coinciden';
}

if($error === ''){
    include_once '../utils/months_data.php';
    // Para validar que el orden de los meses sea correcto, primero crearemos una estructura dentro de studentIntents (intenciones del cajero)
    // Dicha variable contendrá {'periodo' => 'months' => {'mes1' => {paid, debt, partial, remaining}, 'mes2'...}, 'foc' => La cantidad de FOCs que intenta pagar}
    // paid especifica si el cajero está intentando cobrarle el mes al estudiante (Mensualidad)
    // debt especifica si el cajero está intentando cobrarle mora al estudiante (Diferencia mensualidad)
    // partial especifica si el cajero está intentando cobrarle el mes al estudiante luego de que este abonara (Abono mensualidad)
    // remaining especifica si el cajero está intentando cobrarle lo que le falta para pagar el mes (Saldo Mensualidad)

    $studentIntents = [];    

    foreach($post['products'] as $product){
        $productId = $product['id'];

        if($product['simple'] === 1) // No es un producto relacionado con una mensualidad
            continue;

        $period = $product['period'];

        if(!isset($studentIntents[$period]))
            $studentIntents[$period] = ['months' => [], 'foc' => 0];

        if($product['real_name'] === 'FOC'){
            $studentIntents[$period]['foc']++;
            continue;
        }

        $month = $product['month'];
        $monthName = $month_translate[strval($month)];

        if(!isset($studentIntents[$period]['months'][$monthName]))
            $studentIntents[$period]['months'][$monthName] = ['paid' => 0, 'debt' => 0, 'partial' => 0, 'remaining' => 0];
        
        if($product['real_name'] === 'Mensualidad')
            $studentIntents[$period]['months'][$monthName]['paid'] = 1;
    
        if($product['real_name'] === 'Diferencia Mensualidad')
            $studentIntents[$period]['months'][$monthName]['debt'] = 1;

        if($product['real_name'] === 'Abono Mensualidad')
            $studentIntents[$period]['months'][$monthName]['partial'] = 1;

        if($product['real_name'] === 'Saldo Mensualidad')
            $studentIntents[$period]['months'][$monthName]['remaining'] = 1;

    }
}

if($error === ''){
    if(count($studentIntents) > 0){
        // Si hay información dentro es que se ha recibido algún producto relacionado con mensualidades o FOC
        // Por lo tanto ahora debemos contrastar las intenciones de la compra con el estado de cuenta del estudiante
        // Y así poder comprobar que no esté intentando pagar un mes por adelantado o una diferencia mensualidad donde no la hay
        include_once '../models/account_model.php';
        include_once '../models/absolution_model.php';
        $account_model = new AccountModel();
        $absolution_model = new AbsolutionModel();
        
        $accountStates = [];
        $youngestPayablePeriod = null;
        $youngestPayableMonths = [];

        foreach($periodList as $period){
            $accountStates[$period['nombreperiodo']] = $invoice_model->GetAccountState($target_account['id'], $period['idperiodo']);
            $acquittedMonths = $absolution_model->GetAcquittedMonthsOfStudent($target_account['id'], $period['idperiodo']);
            $focDebt[$period['nombreperiodo']] = $invoice_model->GetFOCDebt($target_account, $period['idperiodo'], $acquittedMonths, 1);

            foreach($accountStates[$period['nombreperiodo']] as $monthName => $accountState){
                $youngestPayableMonths[$period['nombreperiodo']] = intval($account_model->GetMonthNumberByName($monthName));
                break;
            }            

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

        $youngestReached = false;
        $previousFOCWasPaid = true;
        $previousPeriodWasPaid = true;

        foreach($periodList as $period){
            if($period['idperiodo'] === $youngestPayablePeriod['idperiodo'])
                $youngestReached = true;

            // Iteramos hasta que encontremos el periodo pagable más antiguo y empezamos desde ahí
            if(!$youngestReached)
                continue;

            if(!isset($studentIntents[$period['nombreperiodo']])){
                // El periodo no está entre los productos
                if($period['idperiodo'] === $youngestPayablePeriod['idperiodo']){ // El primer periodo pagable no está entre los productos
                    $error = 'Debe empezar pagando los productos del periodo más antiguo: ' . $youngestPayablePeriod['nombreperiodo'];
                    break;
                }
                else{                        
                    continue; // El periodo no está entre los productos
                }
            }
            else{
                // El periodo está entre los productos
                if($previousPeriodWasPaid === false){
                    $periodError = '';

                    $periodError = $period['nombreperiodo'];
                    $error = 'Para pagar conceptos del periodo ' . $periodError . ' debe haber pagado todas las deudas de los periodos anteriores';
                    break;
                }
            }

            if($previousFOCWasPaid === false){
                // El estudiante NO pagó FOC el periodo anterior
                if($studentIntents[$period['nombreperiodo']]['foc'] > 0){ // Se está intentando pagar un FOC de un periodo adelantado sin pagar el anterior
                    $error = 'Estás intentando pagar un FOC de un periodo adelantado, debes pagar los FOCs anteriores';
                    break;
                }
            }
    
            $pendingFOCs = 0;
            foreach($focDebt[$period['nombreperiodo']] as $signature => $value){
                if($value > 0)
                    $pendingFOCs++;
            }

            if($pendingFOCs === 0){
                // El estudiante no tiene FOCs pendientes por pagar
                if($studentIntents[$period['nombreperiodo']]['foc'] > 1){ // Está intentando pagar uno o más FOCs cuando el estudiante no debe pagar nada
                    $error = 'Usted no requiere pagar FOC en el periodo ' . $period['nombreperiodo'];
                    break;
                }
            }
    
            if($pendingFOCs > 0 && $studentIntents[$period['nombreperiodo']]['foc'] === 0){
                // El estudiante tiene FOCs pendientes por pagar y no se le está cobrando en esta transacción
                // Por lo tanto, no ha pagado el FOC de este periodo
                $previousFOCWasPaid = false;
                $previousPeriodWasPaid = false;
            }

            if($pendingFOCs > $studentIntents[$period['nombreperiodo']]['foc']){
                // El estudiante tiene más FOCs pendientes por pagar que los FOCs que está pagando
                // Por ejemplo, tiene inscrito FOC-300 y FOC-400 y solo está pagando FOC-300
                $previousFOCWasPaid = false;
                $previousPeriodWasPaid = false;
            }            

            $previousMonthWasFullPaid = true;
            $manteinMonthSucession = true;

            foreach($accountStates[$period['nombreperiodo']] as $month => $currentAccountState){
                $currentAccountState = $accountStates[$period['nombreperiodo']][$month];
                $msgTemplate = 'el mes ' . $month . ' del ' . $period['nombreperiodo'];

                if(!isset($studentIntents[$period['nombreperiodo']]['months'][$month])){ // El mes no se encuentra entre los conceptos
                    // El estudiante no ha pagado el primer mes pagable
                    if($currentAccountState['paid'] === 0 && $currentAccountState['acquitted'] === 0){
                        $previousMonthWasFullPaid = false;
                        $manteinMonthSucession = false;
                        $previousPeriodWasPaid = false;
                    }
                    continue;
                }
                else{
                    if($manteinMonthSucession === false){ // Se está intentando pagar un mes por adelantado
                        $error = 'Se está intentando pagar ' . $msgTemplate . ' por adelantado sin haber pagado los meses anteriores';
                        break;
                    }
                }

                $currentIntent = $studentIntents[$period['nombreperiodo']]['months'][$month];

                if($previousMonthWasFullPaid === false){
                    // El mes anterior no ha sido pagado por completo con una Mensualidad o Saldo Mensualidad
                    if($currentIntent['paid'] === 1 || $currentIntent['debt'] === 1 || $currentIntent['partial'] === 1 || $currentIntent['remaining'] === 1){
                        // Se intentó pagar una Mensualidad, Saldo Mensualidad, Diferencia Mensualidad o Abono Mensualidad
                        // Sin que los meses anteriores fuesen pagados por completo
                        $error = 'Se intentó pagar un concepto de mensualidad para ' . $msgTemplate . ' sin haber pagado los meses anteriores';
                        break;
                    }
                }
               

                if($currentAccountState['paid'] === 1 || $currentAccountState['acquitted'] === 1){
                    if($currentIntent['paid'] === 1 || $currentIntent['debt'] === 1 || $currentIntent['partial'] === 1 || $currentIntent['remaining'] === 1){
                        // Intentó pagarle una mensualidad, diferencia mensualidad o abono mensualidad a un mes que ya está pagado o no debería pagar
                        $error = 'Usted no requiere pagar ' . $msgTemplate;
                        break;
                    }
                }

                if($currentAccountState['paid'] === 0 && $currentAccountState['acquitted'] === 0 && $currentAccountState['debt_paid'] === 0 && $currentAccountState['debt'] === 1){
                    // El estudiante NO ha pagado el mes y está moroso
                    if(($currentIntent['paid'] === 1 || $currentIntent['remaining'] === 1) && $currentIntent['debt'] === 0){ // Intentando pagar el mes sin haber pagado la mora
                        $error = 'Antes de pagar una mensualidad, debe pagar la Diferencia Mensualidad de ' . $msgTemplate;
                        break;
                    }

                    if($currentIntent['partial'] === 1 && $currentIntent['debt'] === 0){ // Intentando abonar sin haber pagado la mora
                        $error = 'Antes de abonar a una mensualidad, debe pagar la Diferencia Mensualidad de ' . $msgTemplate;
                        break;
                    }                           
                }

                if($currentAccountState['paid'] === 0 && $currentAccountState['acquitted'] === 0 && $currentAccountState['debt'] === 0){
                    // El estudiante NO ha pagado el mes y NO está moroso
                    if($currentIntent['debt'] === 1){ // Intentando cobrarle la mora sin estar moroso
                        $error = 'No puedes pagar la diferencia mensualidad sin estar moroso en ' . $msgTemplate;
                        break;
                    }
                }

                if($currentAccountState['partial'] === 1){
                    // El estudiante ha abonado anteriormente al mes
                    if($currentIntent['paid'] === 1){ // Intentando cobrarle una Mensualidad cuando en realidad debería ser un Saldo Mensualidad
                        $error = 'Usted ha abonado ' . $msgTemplate . '. Por lo tanto se debe utilizar el concepto "Saldo Mensualidad" y no "Mensualidad"';
                        break;
                    }
                }

                if($currentAccountState['partial'] === 0){
                    // El estudiante NO ha abonado anteriormente al mes
                    if($currentIntent['remaining'] === 1){ // Intentando cobrarle un Saldo Mensualidad cuando el estudiante no ha abonado nada
                        $error = 'Usted no ha abonado ' . $msgTemplate . '. Por lo tanto se debe utilizar el concepto "Mensualidad" y no "Saldo Mensualidad"';
                        break;
                    }
                }

                // Si llega hasta acá es que todas las validaciones de conceptos están bien
                if($currentIntent['paid'] === 0 && $currentIntent['remaining'] === 0){
                    // No se terminó de pagar el mes, por lo tanto, no se pueden aceptar pagos de meses futuros
                    $previousMonthWasFullPaid = false;
                    $previousPeriodWasPaid = false;
                }
                
            }

            if($error !== '')
                break;
        }
    }
}

// Los conceptos que está intentando pagar son correctos
// Los productos están bien, son correctos y pagables. Ahora vamos a hacer las validaciones correspondientes del banco
if($error === ''){
    if(Validator::ValueIsInteger($payData['bank']) === false)
        $error = 'El banco emisor seleccionado es inválido';
}

if($error === ''){
    include_once '../models/bank_model.php';
    $bank_model = new BankModel();

    $target_bank = $bank_model->GetBankById($payData['bank']);
    if($target_bank === false)
        $error = 'Banco emisor seleccionado no encontrado';
}

if($error === ''){
    include_once '../utils/phones_and_letters.php';
    if(!in_array($payData['document_letter'], $document_letters))
        $error = 'La letra del documento de la cuenta emisora es inválida';
}

if($error === ''){
    if(Validator::ValueIsInteger($payData['document_number']) === false)
        $error = 'El número del documento de la cuenta emisora es inválido';
}

if($error === ''){
    if(Validator::ValueIsInteger($payData['ref']) === false)
        $error = 'La referencia escrita es inválida';
}

if($error === ''){
    if(strlen($payData['ref']) < 6)
        $error = 'Debe escribir la referencia completa';
}

if($error === ''){
    $base_image_max_size = 1024 * 1024; // 1Mb
    // Las imágenes en base64 aumentan su peso en 33.37%, pero vamos a aumentarlo a 35% para tener mayor margen
    $image_max_size_margin = 1.35;
    $image_max_size = $base_image_max_size * $image_max_size_margin;

    if(strlen($payData['image']) > $image_max_size)
        $error = 'La imagen del capture supera 1Mb de tamaño';
}

if($error === ''){    
    if($post['payment_method_type'] === 'mobile_payment'){
        include_once '../models/mobile_payments_model.php';
        $mobile_payment_model = new MobilePaymentsModel();
        $paymentMethodSpanish = 'Pago móvil';
        $target_payment_method = $mobile_payment_model->GetMobilePayment($post['payment_method']);
    }
    else if($post['payment_method_type'] === 'transfer'){
        include_once '../models/transfers_model.php';
        $transfer_model = new TransfersModel();

        $paymentMethodSpanish = 'Transferencia';
        $target_payment_method = $transfer_model->GetTransfer($post['payment_method']);
    }   

    if($target_payment_method === false)
        $error = 'Método de pago seleccionado inválido';
}

if($error === ''){    
    $baseAPIData = [];

    if(intval($target_payment_method['require_bank']) === 1) 
        $baseAPIData['bank'] = $target_bank['code'];

    if(intval($target_payment_method['require_ref']) === 1) 
        $baseAPIData['ref'] = $payData['ref'];

    if(intval($target_payment_method['require_date']) === 1) 
        $baseAPIData['date'] = $rateDate;

    if(intval($target_payment_method['require_price']) === 1) 
        $baseAPIData['price'] = $payData['price'];
}

if($error === ''){
    include_once '../models/bank_api_model.php';
    $bank_api_model = new BankAPIModel();
    $bankResponse = null;
        
    if($target_payment_method['bank_code'] === '0104'){ // Venezolano de crédito
        if($post['payment_method_type'] === 'mobile_payment'){
            $bankResponse = $bank_api_model->MobilePaymentExistsOnVenezolanoDeCredito($baseAPIData);
        }
        else if($post['payment_method_type'] === 'transfer'){
            $bankResponse = $bank_api_model->TransferExistsOnVenezolanoDeCredito($baseAPIData);
        }          
    }
    else if ($target_payment_method['bank_code'] === '0105'){ // Mercantil
        if($post['payment_method_type'] === 'mobile_payment'){
            $bankResponse = $bank_api_model->MobilePaymentExistsOnMercantil($baseAPIData);
        }
        else if($post['payment_method_type'] === 'transfer'){
            $bankResponse = $bank_api_model->TransferExistsOnMercantil($baseAPIData);
        } 
    }

    if($bankResponse['status'] === false){
        $error = $bankResponse['error'];
    }
}

if($error === ''){
    include_once '../models/remote_payments_model.php';
    $remote_payment_model = new RemotePaymentsModel();

    $exists = $remote_payment_model->GetRemotePaymentByTransactionId($bankResponse['bank_transaction_id'], $target_payment_method['iujo_bank']);

    if($exists !== false)
        $error = 'Esta transacción ya fue registrada en nuestro sistema';   
}

if($error === ''){
    // Todo en orden, se procede a facturar
    $latestNumbers = $invoice_model->GetLatestInvoiceNumbers();
    $invoice_number = $latestNumbers['invoice_number'];
    $control_number = $latestNumbers['control_number'];

    $invoice_data = [
        'invoice_number' => $invoice_number,
        'control_number' => $control_number,
        'rate-date' => $rateDate,
        'account' => $target_account['account_history_id'],
        'observation' => 'NULL',
    ];

    $current_period = $siacad->GetCurrentPeriodo();
    
    $target_invoice = $invoice_model->CreateInvoice($invoice_data, $current_period['idperiodo']);
    if($target_invoice === false)
        $error = 'Hubo un error al crear la factura';
}

if($error === ''){
    // Agregamos los conceptos de la factura
    $periodsDict = $siacad->GetperiodsAsDict();
    $concepts = [];

    foreach($post['products'] as $product){
        $to_add = [
            'history_id' => $product['id'],
            'price' => round(floatval($product['price']), 4),
            'month' => 'NULL',
            'period' => 'NULL'
        ];       

        if(isset($product['month']))
            $to_add['month'] = $product['month'];

        if(isset($product['period']))
            $to_add['period'] = $periodsDict[$product['period']]['idperiodo'];

        array_push($concepts, $to_add);
    }

    $created = $invoice_model->AddConceptToInvoice($concepts, strval($target_invoice['id']));
    if($created === false)
        $error = 'Ocurrió un error al intentar agregar los conceptos a la factura';
}

if($error === ''){
    include_once '../models/payment_method_model.php';
    $payment_method_model = new PaymentMethodModel();

    $invoice_payment_method = $payment_method_model->GetPaymentMethodTypeByName($paymentMethodSpanish);    
    $bolivar = $coin_model->GetCoinByName('Bolívar');

    $payment_methods = [
        [
            'method' => $invoice_payment_method['id'],
            'coin' => $bolivar['history_id'],
            'salepoint' => 'NULL',
            'document_number' => $payData['ref'],
            'bank' => $target_payment_method['iujo_bank'],
            'price' => "'" . $payData['price'] . "'",
            'igtf' => '0',
        ]
    ];

    // Agregamos el método de pago de la factura
    $created = $invoice_model->AddPaymentMethodToInvoice($payment_methods, strval($target_invoice['id']));
    
    if($created === false)
        $error = 'Ocurrió un error al intentar agregar los métodos de pago a la factura';
}

if($error === ''){
    if (preg_match('/^data:image\/(\w+);base64,/', $payData['image'], $imageFormat)) {
        $imageData = substr($payData['image'], strpos($payData['image'], ',') + 1);
        $imageFormat = strtolower($imageFormat[1]); // jpg, png, jpeg

        if (!in_array($imageFormat, [ 'jpg', 'jpeg', 'png' ])) {
            $error = 'Formato de imagen no permitido. Solo se admiten formatos jpg, png o jpeg';
        }
        $imageData = str_replace( ' ', '+', $imageData );
        $imageData = base64_decode($imageData);

        if ($imageData === false) {
            $error = 'Ocurrió un error al desencriptar la imagen en formato base64';
        }
    } else {
        $error = 'La imagen recibida no cumple con un formato base64 correcto';
    }
}

if($error === ''){
    $timezone = new DateTimeZone('America/Caracas');
    $now = new DateTime('now', $timezone);
    $uploaddir = realpath('../images/payment_captures');

    $newImageName = date_timestamp_get($now) . '.' . $imageFormat;
    $uploadPath = $uploaddir . '/' . $newImageName;

    $uploaded = file_put_contents($uploadPath, $imageData);
    if($uploaddir === false)
        $error = 'Hubo un error al intentar subir el capture del pago';
}

if($error === ''){
    // Ya con la factura, registramos el pago remoto
    $data = [
        'invoice' => $target_invoice['id'],
        'payment_method_type' => $post['payment_method_type'],
        'payment_method' => $target_payment_method['id'],
        'capture' => $newImageName,
        'ref' => $payData['ref'],
        'document_letter' => $payData['document_letter'],
        'document_number' => $payData['document_number'],
        'bank_transaction_id' => $bankResponse['bank_transaction_id'],
    ];

    $created = $remote_payment_model->CreateRemotePayment($data);
    if($created === false)
        $error = 'Ocurrió un error al crear el pago remoto';
}



if($error === ''){
    $invoice_model->UpdateInvoiceNumbers();
    $action = 'El estudiante ' . $target_account['names'] . ' ' . $target_account['surnames'];
    $action .= ' de cédula ' . $target_account['cedula_letter'] . '-' . $target_account['cedula'] . ' registró un pago remoto. Número de factura: ' . $target_invoice['id'];
    $invoice_model->CreateBinnacle('NULL', $action);
    $response = [
        'status' => true,
        'data' => ['message' => 'Pago remoto registrado exitosamente']
    ];
}else{
    $response = [
        'status' => false,
        'message' => $error
    ];
}

//$response = ['status' => false, 'message' => 'Kkkkk'];
$json_data = json_encode($response, JSON_UNESCAPED_UNICODE); // Para que acepte las tildes
header('Content-Type: application/json');
echo $json_data;
exit;