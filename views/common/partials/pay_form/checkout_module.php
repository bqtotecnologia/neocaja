<script>
    async function ConfirmProceed(){
        var error = ''
        if(selectedProducts.length === 0){
            error = 'Debe seleccinar al menos un producto para proceder'
        }

        // Para validar que el orden de los meses sea correcto, primero crearemos una estructura dentro de studentIntents (intenciones del cajero)
        // Dicha variable contendrá {'periodo': 'months': {'mes1': {paid, debt, partial, remaining}, 'mes2'...}, foc: La cantidad de FOCs que intenta pagar}
        // paid especifica si el cajero está intentando cobrarle el mes al estudiante (Mensualidad)
        // debt especifica si el cajero está intentando cobrarle mora al estudiante (Diferencia mensualidad)
        // partial especifica si el cajero está intentando cobrarle el mes al estudiante luego de que este abonara (Abono mensualidad)
        // remaining especifica si el cajero está intentando cobrarle lo que le falta para pagar el mes (Saldo Mensualidad)

        var studentIntents = {}
        for(let i = 1; i <= selectedProducts; i++){
            const currentProduct =selectedProducts[i]
            var productId = currentProduct.id

            if(currentProduct.simple === 0) // No es un producto relacionado con una mensualidad
                continue

            var month = currentProduct.month
            var monthName = GetMonthNameByNumber(month)
            var period = currentProduct.period

            if(studentIntents[period] === undefined)
                studentIntents[period] = {months: {}, foc: 0}

            if(studentIntents[period].months[monthName] === undefined)
                studentIntents[period].months[monthName] = {paid: 0, debt: 0, partial: 0, remaining: 0}
            
            if(productId === parseInt(productIds['Mensualidad']))
                studentIntents[period].months[monthName].paid = 1
        
            if(productId === parseInt(productIds['Diferencia Mensualidad']))
                studentIntents[period].months[monthName].debt = 1

            if(productId === parseInt(productIds['Abono Mensualidad']))
                studentIntents[period].months[monthName].partial = 1            

            if(productId === parseInt(productIds['Saldo Mensualidad']))
                studentIntents[period].months[monthName].remaining = 1

            if(productId === parseInt(productIds['FOC']))
                studentIntents[period].foc++
        }

        if(Object.keys(studentIntents).length > 0){
            // Si hay información dentro es que se ha recibido algún producto relacionado con mensualidades o FOC
            // Por lo tanto ahora debemos contrastar las intenciones de la compra con el estado de cuenta del estudiante
            // Y así poder comprobar que no esté intentando pagar un mes por adelantado o una diferencia mensualidad donde no la hay

            var youngestReached = false
            var previousFOCWasPaid = true
            for(let i = 0; i < periodList.length; i++){
                var period = periodList[i]

                if(period === youngestPayablePeriod)
                    youngestReached = true

                // Iteramos hasta que encontremos el periodo pagable más antiguo y empezamos desde ahí
                if(!youngestReached)
                    continue

                if(studentIntents[period] === undefined){
                    if(period === youngestPayablePeriod){ // El primer periodo pagable no está entre los productos
                        error = 'Debe empezar pagando los productos del periodo más antiguo: ' + youngestPayablePeriod
                        break
                    }
                    else{                              
                        continue // El periodo no está entre los productos
                    }
                }

                if($previousFOCWasPaid === false){
                    // El estudiante NO pagó FOC el periodo anterior
                    if($cashierIntents[$period]['foc'] > 0){ // Se está intentando cobrar un FOC de un periodo adelantado sin pagar el anterior
                        $error = 'Se intentó cobrar el FOC del periodo ' . $period . ' sin haber cobrado los FOCs anteriores';
                        break;
                    }
                }
        
                $pendingFOCs = 0;
                foreach($focDebt as $signature => $to_pay){
                    if($to_pay > 0){
                        $pendingFOCs++;
                    }                    
                }
                if($pendingFOCs === 0){
                    // El estudiante no tiene FOCs pendientes por pagar
                    if($cashierIntents[$period]['foc'] > 1){ // Se está intentando cobrar uno o más FOCs cuando el estudiante no debe pagar nada
                        $error = 'El estudiante no tiene necesidad de pagar FOC en el periodo ' . $period;
                        break;
                    }
                }
        
                if($pendingFOCs > 0 && $cashierIntents[$period]['foc'] === 0){
                    // El estudiante tiene FOCs pendientes opr pagar y no se le está cobrando en esta transacción
                    // Por lo tanto, no ha pagado el FOC de este periodo
                    $previousFOCWasPaid = false;
                }
                

                var previousMonthWasFullPaid = true
                var manteinMonthSucession = true
                for(let month in accountStates.data[period]){
                    var currentAccountState = accountStates.data[period][month]
                    var msgTemplate = 'el mes ' + month + ' del ' + period

                    if(studentIntents[period].months[month] === undefined){ // El mes no se encuentra entre los conceptos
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
                    
                    var currentIntent = studentIntents[period].months[month]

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

        /*
        

        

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
        */

        var focCount = 0
        if(error === ''){
            // Comprobamos si seleccionó FOC
            for(let i = 0; i < selectedProducts.length; i++){
                var product = selectedProducts[i]
                if(product.name.includes('FOC')){
                    focCount++
                }
            }

            var consecutiveMonths = 0
            // Por cada uno de los periodos, validamos que haya escogido meses consecutivos empezando por el primero
            periodList.forEach((period) => {
                nextMonth = parseInt(youngestPayableMonths[period.name])
                cyclesMade = -1
                while(true){
                    cyclesMade++
                    for(let i = 0; i < selectedProducts.length; i++){
                        var product = selectedProducts[i]
                        if(product.simple === 1)
                            continue;

                        if(parseInt(product.month) === nextMonth){
                            nextMonth++
                            if(nextMonth === 13)
                                nextMonth = 1
                            
                            consecutiveMonths++
                            break
                        }
                    }
        
                    if(cyclesMade > selectedProducts.length)
                        break;
                }               
            })   

            if(selectedProducts.length !== consecutiveMonths + focCount)
                error = 'Debes seleccionar meses consecutivos y empezar por el primero'
        }

        // Validar que haya pagado por completo un periodo anterior para intentar pagar el siguiente
        if(error === ''){
            var selectedProductsCount = {}
            // Contamos los productos seleccionado de cada periodo  
            selectedProducts.forEach((product) => {
                if(selectedProductsCount[product.period] === undefined)
                    selectedProductsCount[product.period] = 0

                selectedProductsCount[product.period]++
            })

            // Los comparamos con el total de productos de cada periodo por orden
            var canPayNextPeriod = true
            for(let i = 0; i < periodList.length; i++){
                var period = periodList[i].name

                if(canPayNextPeriod === false && selectedProductsCount[period] > 0){
                    error = 'Debes pagar por completo un periodo anterior para empezar a pagar el siguiente.'
                    break
                }

                if(periodProductsCount[period] === selectedProductsCount[period])
                    continue
                
                if(selectedProductsCount[period] < periodProductsCount[period]){
                    if(canPayNextPeriod)
                        canPayNextPeriod = false
                    continue
                }
            }
        }


        if(error !== ''){
            Swal.fire({
                title: "Acción inválida",
                icon: 'warning',
                html: error,
                confirmButtonText: "Entendido",
            })
        }
        else{
            var confirm = null
            confirm = await WaitForConfirmation()
            if(confirm)
                ProceedToPay()
        }
    }

    async function WaitForConfirmation(){
        var response = await Swal.fire({
            title: "Confirmación",
            html: "¿Desea proceder con los productos selecionados?",
            showCancelButton: true,
            confirmButtonText: "Proceder",
            denyButtonText: 'Cancelar',
            allowOutsideClick: false,
            allowEscapeKey: false,
            }).then((result) => {
            if (result.isConfirmed) {
                return true
            }
            else{
                return false
            }
        });

        return response
    }

    async function ConfirmRegisterPayment(){
        var message = "¿Los datos ingresados son correctos? <br>"
        message += "Fecha: <strong>" + fixedRateDate + "</strong> <br>"
        message += "Cédula: <strong>" + cedulaInput.value + "</strong> <br>"
        message += "Número de referencia: <strong>" + refInput.value + "</strong> <br>"
        message += "Monto: <strong>" + priceInput.value + "</strong> <br>"
        var response = await Swal.fire({
            title: "Confirmación",
            html: message,
            showCancelButton: true,
            confirmButtonText: "Proceder",
            denyButtonText: 'Cancelar',
            allowOutsideClick: false,
            allowEscapeKey: false,
            }).then((result) => {
            if (result.isConfirmed) {
                return true
            }
            else{
                return false
            }
        });

        return response
    }

    function ProceedToPay(){
        proceedToPay = true
        ShowCheckout()
        FillCheckoutTable()
    }

    async function FillCheckoutTable(){
        var codes = []
        selectedProducts.forEach((product) => {
            codes.push(product.code)
        })

        var response = await GetRealProducts(codes)
        if(response.status === true){
            selectedProducts = response.data
        }

        var usdTotal = 0
        selectedProducts.forEach((product) => {
            var row = BuildProductRow(product)
            checkoutCartTable.appendChild(row)
            usdTotal += product.price
        })

        document.getElementById('checkout-total-usd').innerHTML = usdTotal
        var vesTotal = GetPrettyCiphers((usdTotal * usdValue).toFixed(2))
        document.getElementById('checkout-total-bs').innerHTML = vesTotal
        totalToPay.innerHTML = vesTotal
    }

    function SelectPaymentMethodType(paymentType){
        ResetPaymentMethodDisplay()

        if(paymentType === '' || !['mobile_payment', 'transfer'].includes(paymentType) )
            return

        FillPaymentMethodSelection(paymentType)
        ShowMethodSelection()
    }

    function FillPaymentMethodSelection(paymentType){
        var targetMethods = paymentMethods[paymentType]
        FillSelectWithThisPaymentMethods(targetMethods)
        ShowPaymentData()                
    }

    function SelectPaymentMethod(paymentId, methodType){
        HideInputs()
        HidePaymentData()

        if(paymentId !== ''){
            DisplayPaymentMethodData(paymentId, methodType)        
            ShowInputs()
            ShowPaymentData()
        }
    }

    function ResetPaymentMethodDisplay(){
        methodSelect.innerHTML = ''
        methodDataTable.innerHTML = ''
        methodHeader.innerHTML = ''
        methodSelect.value = ''
        priceInput.value = '0,00'
        refInput.value = ''
        cedulaInput.value = ''

        HidePaymentData()
        HideInputs()
        HideMethodSelection()        
    }

    async function RegisterPayment(){
        var error = ''

        if([cedulaInput.value, refInput.value, priceInput.value, methodSelect.value, methodTypeSelect.value, captureInput.value].includes(''))
            error = 'Se requieren de todos los datos para registrar el pago. (Cédula del emisor, número de referencia y monto)'

        if(!availablePaymentMethods.includes(methodTypeSelect.value))
            error = 'Tipo de método de pago inválido'

        if(error === ''){
            var price = priceInput.value.replaceAll('.', '').replaceAll(',', '.')
            var to_pay = totalToPay.innerHTML.replace('.', '')
            var to_pay = to_pay.replace(',', '.')
            
            if(price !== to_pay)
                error = 'El monto no coindice con el total a pagar'
        }

        if(error === ''){
            if(refInput.value.length < 6)
                error = 'La referencia debe tener un mínimo de 6 caracteres y deben ser los últimos 6 dígitos.'
        }

        if(error === ''){
            const fileSize = captureInput.files[0].size            
            if(fileSize >= maxCaptureSize){
                error = 'La imagen seleccionada supera el límite de tamaño (1Mb).'
            }
        }

        if(error !== ''){
            Swal.fire({
                title: "Acción inválida",
                icon: 'warning',
                html: error,
                confirmButtonText: "Entendido",
            })
        }
        else{
            var confirm = null
            confirm = await ConfirmRegisterPayment()
            if(confirm)
                TryRegisterPayment()
        }
    }

    function TryRegisterPayment(){
        
        var data = {
            'products': selectedProducts,
            'payment_method': methodSelect.value,
            'payment_method_type': methodTypeSelect.value,
        }

        CreateFormInputs(data)
        checkoutInputContainer.submit()
    }
</script>