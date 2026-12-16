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
        for(let i = 0; i < selectedProducts.length; i++){
            const currentProduct = selectedProducts[i]
            var productId = currentProduct.id

            if(currentProduct.simple === 1) // No es un producto relacionado con una mensualidad
                continue

            var month = currentProduct.month
            var monthName = GetMonthNameByNumber(month)
            var period = currentProduct.period

            if(studentIntents[period] === undefined)
                studentIntents[period] = {months: {}, foc: 0}

            if(studentIntents[period].months[monthName] === undefined)
                studentIntents[period].months[monthName] = {paid: 0, debt: 0, partial: 0, remaining: 0}
            
            if(currentProduct.real_name === 'Mensualidad')
                studentIntents[period].months[monthName].paid = 1
        
            if(currentProduct.real_name === 'Diferencia Mensualidad')
                studentIntents[period].months[monthName].debt = 1

            if(currentProduct.real_name === 'Abono Mensualidad')
                studentIntents[period].months[monthName].partial = 1            

            if(currentProduct.real_name === 'Saldo Mensualidad')
                studentIntents[period].months[monthName].remaining = 1

            if(currentProduct.real_name === 'FOC')
                studentIntents[period].foc++
        }

        if(Object.keys(studentIntents).length > 0){
            // Si hay información dentro es que se ha recibido algún producto relacionado con mensualidades o FOC
            // Por lo tanto ahora debemos contrastar las intenciones de la compra con el estado de cuenta del estudiante
            // Y así poder comprobar que no esté intentando pagar un mes por adelantado o una diferencia mensualidad donde no la hay

            var youngestReached = false
            var previousFOCWasPaid = true
            var previousPeriodWasPaid = true
            for(let i = 0; i < periodList.length; i++){
                var period = periodList[i]

                if(period.id === youngestPayablePeriod.id)
                    youngestReached = true

                // Iteramos hasta que encontremos el periodo pagable más antiguo y empezamos desde ahí
                if(!youngestReached)
                    continue

                if(studentIntents[period.name] === undefined){
                    // El periodo no está entre los productos
                    if(period.id === youngestPayablePeriod.id){ // El primer periodo pagable no está entre los productos
                        error = 'Debe empezar pagando los productos del periodo más antiguo: ' + youngestPayablePeriod.name
                        break
                    }
                    else{                        
                        continue // El periodo no está entre los productos
                    }
                }
                else{
                    // El periodo está entre los productos
                    if(previousPeriodWasPaid === false){
                        var periodError = ''
                        if(i === 0)
                            periodError = periodList[0].name
                        else
                            periodError = periodList[i - 1].name

                        error = 'Usted debe pagar todos los conceptos del periodo ' + periodError + ' antes de pagar cualquier cosa de un periodo posterior'
                        break
                    }
                }

                if(previousFOCWasPaid === false){
                    // El estudiante NO pagó FOC el periodo anterior
                    if(studentIntents[period.name]['foc'] > 0){ // Se está intentando pagar un FOC de un periodo adelantado sin pagar el anterior
                        error = 'Estás intentando pagar un FOC de un periodo adelantado, debes pagar los FOCs anteriores (' + period.name + ')'
                        break;
                    }
                }
        
                pendingFOCs = 0;
                focDebt[period.name].forEach((foc) => {
                    for(let signature in foc){
                        if(foc[signature] > 0)
                            pendingFOCs++
                    }
                })

                if(pendingFOCs === 0){
                    // El estudiante no tiene FOCs pendientes por pagar
                    if(studentIntents[period.name]['foc'] > 1){ // Está intentando pagar uno o más FOCs cuando el estudiante no debe pagar nada
                        error = 'Usted no requiere pagar FOC en el periodo ' + period.name
                        break
                    }
                }
        
                if(pendingFOCs > 0 && studentIntents[period.name]['foc'] === 0){
                    // El estudiante tiene FOCs pendientes por pagar y no se le está cobrando en esta transacción
                    // Por lo tanto, no ha pagado el FOC de este periodo
                    previousFOCWasPaid = false
                    previousPeriodWasPaid = false
                }

                if(pendingFOCs > studentIntents[period.name]['foc']){
                    // El estudiante tiene más FOCs pendientes por pagar que los FOCs que está pagando
                    // Por ejemplo, tiene inscrito FOC-300 y FOC-400 y solo está pagando FOC-300
                    previousFOCWasPaid = false
                    previousPeriodWasPaid = false
                }
                

                var previousMonthWasFullPaid = true
                var manteinMonthSucession = true
                
                for(let month in accountStates[period.name]){
                    var currentAccountState = accountStates[period.name][month]
                    var msgTemplate = 'el mes ' + month + ' del ' + period.name

                    if(studentIntents[period.name].months[month] === undefined){ // El mes no se encuentra entre los conceptos
                        // El estudiante no ha pagado el primer mes pagable
                        if(currentAccountState.paid === 0){
                            previousMonthWasFullPaid = false
                            manteinMonthSucession = false
                            previousPeriodWasPaid = false
                        }
                        continue
                    }
                    else{
                        if(manteinMonthSucession === false){ // Se está intentando pagar un mes por adelantado
                            error = 'Se está intentando pagar ' + msgTemplate + ' por adelantado sin haber pagado los meses anteriores'
                            break
                        }
                    }
                    
                    var currentIntent = studentIntents[period.name].months[month]

                    if(previousMonthWasFullPaid === false){
                        // El mes anterior no ha sido pagado por completo con una Mensualidad o Saldo Mensualidad
                        if(currentIntent.paid === 1 || currentIntent.debt === 1 || currentIntent.partial === 1 || currentIntent.remaining === 1){
                            // Se intentó pagar una Mensualidad, Saldo Mensualidad, Diferencia Mensualidad o Abono Mensualidad
                            // Sin que los meses anteriores fuesen pagados por completo
                            error = 'Se intentó pagar un concepto de mensualidad para ' + msgTemplate + ' sin haber pagado los meses anteriores'
                            break
                        }
                    }

                    if(currentAccountState.paid === 1){
                        if(currentIntent.paid === 1 || currentIntent.debt === 1 || currentIntent.partial === 1 || currentIntent.remaining === 1){
                            // Intentó pagarle una mensualidad, diferencia mensualidad o abono mensualidad a un mes que ya está pagado
                            error = 'Usted no requiere pagar ' + msgTemplate
                            break
                        }
                    }

                    if(currentAccountState.paid === 0 && currentAccountState.debt === 1){
                        // El estudiante NO ha pagado el mes y está moroso
                        if((currentIntent.paid === 1 || currentIntent.remaining === 1) && currentIntent.debt === 0){ // Intentando pagar el mes sin haber pagado la mora
                            error = 'Antes de pagar una mensualidad, debe pagar la Diferencia Mensualidad de ' + msgTemplate
                            break
                        }

                        if(currentIntent.partial === 1 && currentIntent.debt === 0){ // Intentando abonar sin haber pagado la mora
                            error = 'Antes de abonar a una mensualidad, debe pagar la Diferencia Mensualidad de ' + msgTemplate
                            break
                        }                           
                    }

                    if(currentAccountState.paid === 0 && currentAccountState.debt === 0){
                        // El estudiante NO ha pagado el mes y NO está moroso
                        if(currentIntent.debt === 1){ // Intentando cobrarle la mora sin estar moroso
                            error = 'No puedes pagar la diferencia mensualidad sin estar morodo en ' + msgTemplate
                            break
                        }
                    }

                    if(currentAccountState.partial === 1){
                        // El estudiante ha abonado anteriormente al mes
                        if(currentIntent.paid === 1){ // Intentando cobrarle una Mensualidad cuando en realidad debería ser un Saldo Mensualidad
                            error = 'Usted ha abonado ' + msgTemplate + '. Por lo tanto se debe utilizar el concepto "Saldo Mensualidad" y no "Mensualidad"'
                            break
                        }
                    }

                    if(currentAccountState.partial === 0){
                        // El estudiante NO ha abonado anteriormente al mes
                        if(currentIntent.remaining === 1){ // Intentando cobrarle un Saldo Mensualidad cuando el estudiante no ha abonado nada
                            error = 'Usted no ha abonado ' + msgTemplate + '. Por lo tanto se debe utilizar el concepto "Mensualidad" y no "Saldo Mensualidad"'
                            break
                        }
                    }

                    // Si llega hasta acá es que todas las validaciones de conceptos están bien
                    if(currentIntent.paid === 0 && currentIntent.remaining === 0){
                        // No se terminó de pagar el mes, por lo tanto, no se pueden aceptar pagos de meses futuros
                        previousMonthWasFullPaid = false
                        previousPeriodWasPaid = false
                    }
                }

                if(error !== '')
                    break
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
        var bank = bankSelect.options[bankSelect.selectedIndex].text
        var message = "¿Los datos ingresados son correctos? <br>"
        message += "Fecha: <strong>" + fixedRateDate + "</strong> <br>"
        message += "Banco: <strong>" + bank + "</strong> <br>"
        message += "Cédula: <strong>" + documentNumberInput.value + "</strong> <br>"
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
        DestroyCheckoutTable()
        ShowCheckout()
        FillCheckoutTable()
    }

    async function FillCheckoutTable(){
        var codes = []
        
        selectedProducts.forEach((product) => {
            codes.push(product.code)
        })

        var usdTotal = 0
        selectedProducts.forEach((product) => {
            var row = BuildProductRow(product)
            row.children[0].remove()
            checkoutCartTable.appendChild(row)
            usdTotal += product.price
        })

        document.getElementById('checkout-total-usd').innerHTML = GetPrettyCiphers((usdTotal).toFixed(2))
        var vesTotal = GetPrettyCiphers((usdTotal * usdValue).toFixed(2))
        document.getElementById('checkout-total-bs').innerHTML = vesTotal
        totalToPay.innerHTML = vesTotal
    }

    function DisplayPaymentMethods(paymentType){
        if(paymentMethodSelected !== paymentType && paymentMethodSelected !== '')
            HideAllBankButtons()

        paymentMethodSelected = paymentType
        /*
        const targetContainer = document.getElementById(paymentType + '_banks')
        
        if(targetContainer !== null){
            targetContainer.classList.remove('d-none')
            targetContainer.classList.remove('remove-soft-long')
            targetContainer.classList.add('spawn-soft-slide-down-long')
        }
        */
        ShowBankButtons(paymentType)
    }

    function HideAllBankButtons(){
        const buttons = document.getElementsByClassName('bank_selecting_button')
        Array.from(buttons).forEach((btn) => {
            btn.classList.add('remove-soft-long')
            btn.classList.remove('spawn-soft-slide-down-long')
        })        
    }

    function ShowBankButtons(paymentType){
        const buttons = document.getElementsByClassName(paymentType + '_bank')
        Array.from(buttons).forEach((btn) => {
            btn.classList.remove('remove-soft-long')
            btn.classList.remove('d-none')
            btn.classList.add('spawn-soft-slide-down-long')
        })   
    }

    function ShowMobilePaymentData(mobilePaymentId){
        if(mobilePaymentSelected !== mobilePaymentId && mobilePaymentSelected !== '')
            HideMobilePaymentData()

        mobilePaymentSelected = mobilePaymentId
        const rows = document.getElementsByClassName('mobile-payment-' + mobilePaymentId)
        Array.from(rows).forEach((row) => {
            row.classList.remove('d-none')
            row.classList.remove('remove-soft-long')
            row.classList.add('spawn-soft-slide-down-long')
        })

        mobilePaymentPayDataContainer.classList.remove('d-none')
        mobilePaymentPayDataContainer.classList.add('spawn-soft-slide-down-long')
    }

    function HideMobilePaymentData(){
        const rows = document.getElementsByClassName('mobile-payment-info')
        Array.from(rows).forEach((row) => {
            row.classList.remove('spawn-soft-slide-down-long')
            row.classList.add('remove-soft-long')
        })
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
        documentNumberInput.value = ''

        HidePaymentData()
        HideInputs()
        HideMethodSelection()        
    }

    async function RegisterPayment(){
        if(selectedProducts.length < 1)
            return

        var error = ''

        if([bankSelect.value, documentLetterInput.value, documentNumberInput.value, refInput.value, priceInput.value, captureInput.value].includes(''))
            error = 'Se requieren de todos los datos para registrar el pago. (Banco, cédula del emisor, número de referencia, monto y comprobante de pago)'

        if(!availablePaymentMethods.includes(paymentMethodSelected))
            error = 'Tipo de método de pago inválido'

        if(error === ''){
            if(refInput.value.length < 6)
                error = 'Debe escribir la referencia completa'
        }

        if(error === ''){
            var price = priceInput.value.replaceAll('.', '').replaceAll(',', '.')
            
            if(price !== finalPrice)
                error = 'El monto no coindice con el total a pagar'
        }

        if(error === ''){
            const fileSize = captureInput.files[0].size            
            if(fileSize >= maxCaptureSize){
                error = 'La imagen seleccionada supera el límite de tamaño (1Mb)'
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
            if(confirm){
                var reader = new FileReader();
                var file = captureInput.files[0];
                var base64Image = ''
                reader.readAsDataURL(file);
                reader.onloadend = () => {
                    base64Image = reader.result
                };

                var payData = {
                    'bank': bankSelect.value,
                    'ref': refInput.value,
                    'document_letter': documentLetterInput.value,
                    'document_number': documentNumberInput.value,
                    'price': price,
                    'image': base64Image
                }

                const response = await TryRegisterPayment(payData)
                if(response.status === true){
                    alert('Bien :D')
                }
            }
        }
    }
</script>