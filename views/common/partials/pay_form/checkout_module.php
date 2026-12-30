<script>
    async function ConfirmProceed(){
        var error = ''
        if(selectedProducts.length === 0){
            error = 'Debe seleccinar al menos un producto para proceder'
        }

        // Para validar que el orden de los meses sea correcto, primero crearemos una estructura dentro de studentIntents (intenciones del estudiante)
        // Dicha variable contendrá {'periodo': 'months': {'mes1': {paid, debt, partial, remaining}, 'mes2'...}, foc: La cantidad de FOCs que intenta pagar}
        // paid especifica si el estudiante está intentando pagar un mes (Mensualidad)
        // debt especifica si el estudiante está intentando pagar una mora (Diferencia mensualidad)
        // partial especifica si el estudiante está intentando pagar un abono (Abono mensualidad)
        // remaining especifica si el estudiante está intentando pagar lo que le falta para pagar el mes (Saldo Mensualidad)

        var studentIntents = {}
        for(let i = 0; i < selectedProducts.length; i++){
            const currentProduct = selectedProducts[i]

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

        proceedButton.disabled = true
        if(Object.keys(studentIntents).length > 0){
           var result = await ValidateInvoiceAttempt(studentIntents, '<?= $target_account['id'] ?>')
           
            if(typeof result === 'string')
                error = result
        }

        if(error !== ''){
            proceedButton.disabled = false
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

    async function ConfirmRegisterPayment(data){
        var bank = data.bank.options[data.bank.selectedIndex].text
        var message = "¿Los datos ingresados son correctos? <br>"
        message += "Fecha: <strong>" + fixedRateDate + "</strong> <br>"
        message += "Banco: <strong>" + bank + "</strong> <br>"
        message += "Cédula: <strong>" + data.document_letter.value + '-' + data.document_number.value + "</strong> <br>"
        message += "Número de referencia: <strong>" + data.ref.value + "</strong> <br>"
        message += "Monto: <strong>" + GetPrettyCiphers(data.price.value.replaceAll('.', '').replaceAll(',', '.')) + "</strong> <br>"
        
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

    // Cuando se hace click en un botón de "Pago móvil" o "Transferencia"
    function DisplayPaymentMethods(paymentType){     
        HidePayInfoTables()
        HideConfirmPaymentButton()

        if(paymentMethodSelected !== paymentType && paymentMethodSelected !== '')
            HideAllBankButtons()

        paymentMethodSelected = paymentType
        ShowBankButtons(paymentType)
    }

    function HideAllBankButtons(){
        const buttons = document.getElementsByClassName('bank_selecting_button')
        Array.from(buttons).forEach((btn) => {
            btn.classList.add('d-none')
            btn.classList.remove('spawn-soft-slide-down-long')
        })        
    }

    function ShowBankButtons(paymentType){
        const buttons = document.getElementsByClassName(paymentType + '_bank')
        Array.from(buttons).forEach((btn) => {
            btn.classList.remove('d-none')
            btn.classList.add('spawn-soft-slide-down-long')
        })   
    }

    function MobilePaymentSelecting(mobilePaymentId){
        if(mobilePaymentSelected !== mobilePaymentId && mobilePaymentSelected !== '')
            HidePayInfoTables()

        mobilePaymentSelected = mobilePaymentId
        const targetTable = document.getElementById('mobile-payment-table-' + mobilePaymentId)
        DisplayPayInfoTable(targetTable)
        DisplayConfirmPaymentButton()

        mobilePaymentPayDataContainer.classList.remove('d-none')
        mobilePaymentPayDataContainer.classList.remove('remove-soft-long')
        mobilePaymentPayDataContainer.classList.add('spawn-soft-slide-down-long')
    }

    function TransferSelecting(transferId){
        if(transferSelected !== transferId && transferSelected !== '')
            HidePayInfoTables()

        transferSelected = transferId
        const targetTable = document.getElementById('transfer-table-' + transferId)        
        DisplayPayInfoTable(targetTable)
        DisplayConfirmPaymentButton()

        transferPayDataContainer.classList.remove('d-none')
        transferPayDataContainer.classList.remove('remove-soft-long')
        transferPayDataContainer.classList.add('spawn-soft-slide-down-long')
    }

    function DisplayPayInfoTable(targetTable){
        targetTable.classList.remove('d-none')
        targetTable.classList.remove('remove-soft-long')
        targetTable.classList.add('spawn-soft-slide-down-long')
    }

    function DisplayConfirmPaymentButton(){        
        registerPaymentContainer.classList.remove('d-none')
        registerPaymentContainer.classList.remove('remove-soft-long')
        registerPaymentContainer.classList.add('spawn-soft-slide-down-long')
    }

    function HideConfirmPaymentButton(){        
        registerPaymentContainer.classList.add('remove-soft-long')
        registerPaymentContainer.classList.remove('spawn-soft-slide-down-long')
    }

    function HidePayInfoTables(){
        const tables = document.getElementsByClassName('pay-info-table')
        const containers = document.getElementsByClassName('pay-collect-container')

        Array.from(tables).forEach((table) => {
            table.classList.remove('spawn-soft-slide-down-long')
            table.classList.add('remove-soft-long')
        })

        Array.from(containers).forEach((container) => {
            container.classList.remove('spawn-soft-slide-down-long')
            container.classList.add('remove-soft-long')
        })
    }
    
    async function RegisterPayment(){
        if(selectedProducts.length < 1)
            return

        var error = ''
        var data = {}

        if(!availablePaymentMethods.includes(paymentMethodSelected))
            error = 'Tipo de método de pago inválido'

        if(error === ''){
            if(paymentMethodSelected === 'mobile_payment'){
                data = {
                    'bank': document.getElementById('mobile-payment-bank'),
                    'ref': document.getElementById('mobile-payment-ref'),
                    'document_letter': document.getElementById('mobile-payment-document-letter'),
                    'document_number': document.getElementById('mobile-payment-document-number'),
                    'price': document.getElementById('mobile-payment-price'),
                    'capture': document.getElementById('mobile-payment-capture'),
                }
            }
            else if(paymentMethodSelected === 'transfer'){
                data = {
                    'bank': document.getElementById('transfer-bank'),
                    'ref': document.getElementById('transfer-ref'),
                    'document_letter': document.getElementById('transfer-document-letter'),
                    'document_number': document.getElementById('transfer-document-number'),
                    'price': document.getElementById('transfer-price'),
                    'capture': document.getElementById('transfer-capture'),
                }
            }
        }

        if(error === ''){
            if([data.bank.value, data.ref.value, data.document_letter.value, data.document_number.value, data.capture.value].includes(''))
                error = 'Se requieren de todos los datos para registrar el pago. (Banco, cédula del emisor, número de referencia, monto y comprobante de pago)'
        }


        if(error === ''){
            if(data.ref.value.length < 6)
                error = 'Debe escribir la referencia completa'
        }

        if(error === ''){
            var price = data.price.value.replaceAll('.', '').replaceAll(',', '.')
            
            if(price !== finalPrice)
                error = 'El monto no coindice con el total a pagar'
        }

        if(error === ''){
            const fileSize = data.capture.files[0].size            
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
            confirm = await ConfirmRegisterPayment(data)
            if(confirm){
                ToggleLoadingIcon()
                let reader = new FileReader();
                let file = data.capture.files[0];

                reader.readAsDataURL(file);
                reader.onloadend = async () => {                    
                    var payData = {
                        'bank': data.bank.value,
                        'date': rateDate,
                        'ref': data.ref.value,
                        'document_letter': data.document_letter.value,
                        'document_number': data.document_number.value,
                        'price': price,
                        'image': String(reader.result)
                    }
                    
                    const response = await TryRegisterPayment(payData)                    
                    if(response.status === true)
                        document.location.href = '<?= $base_url ?>/views/panel.php?message=' + response.data.message
                    else
                        ToggleLoadingIcon()
                };

            }
        }
    }
</script>