<script>
    $('#igtf-coin').on('select2:select', async function (e) {
        RefreshIGTF()
    });

    $('#igtf-bank').on('select2:select', async function (e) {
        IGTFBankSelecting(e.target.value)
    });

    igtf_price.addEventListener('keyup', function(e) {RefreshIGTF()})

    function RefreshIGTF(){
        var rate = 0
        var coinName = null

        
        for(let i = 0; i < igtf_coin.childNodes.length; i++){
            var node = igtf_coin.childNodes[i]
            if(node.selected){
                coinName = node.innerHTML.replaceAll(' ', '')
            }
        }

        if(coinName !== '&nbsp;')
            rate = coinValues[coinName]

        var price = 0
        
        if(igtf_price.value !== '')            
            price = parseFloat(igtf_price.value)

        var total = parseFloat(price * rate).toFixed(2)
        
        
        igtf_total.value = total
    }

    function IGTFPaymentMethodSelecting(e){       
        // Desbloqueamos los inputs
        payment_method_blockable_fields.forEach((field) => {
            var fieldId = 'igtf-' + field
            var to_unblock = document.getElementById(fieldId)
            to_unblock.disabled = false

            if(document.getElementById('select2-' + fieldId + '-container') !== null){
                $('#' + fieldId).select2({disabled: false})
            }
        })

        // Buscamos el tipo de método de pago seleccionado
        var methodSelected = null
        for(let i = 0; i < e.target.childNodes.length; i++){
            var node = e.target.childNodes[i]
            if(node.selected){
                methodSelected = node.innerHTML
                break
            }
        }

        selectedIGTFPaymentMethod = methodSelected
        // Bloqueamos los inputs correspondientes
        if(Object.keys(payment_method_field_block).includes(methodSelected)){
            var to_block = payment_method_field_block[methodSelected]
            to_block.forEach((block) => {
                fieldId = 'igtf-' + block
                const input = document.getElementById(fieldId)
                input.disabled = true
                input.value = ''
                if(document.getElementById('select2-' + fieldId + '-container') !== null){
                    $('#' + fieldId).select2({disabled: true})
                    $('#' + fieldId).select2("val", -1)
                }
            })
        }        
    }

    function IGTFSalePointSelecting(salePointId){
        var targetSalePoint = null

        if(Object.keys(payment_method_field_block).includes(selectedIGTFPaymentMethod)){
            if(payment_method_field_block[selectedIGTFPaymentMethod].includes('bank') === false){
                for(let i = 0; i < sale_points.length; i++){
                    if(parseInt(sale_points[i].id) === parseInt(igtf_salepoint.value)){
                        targetSalePoint = sale_points[i]
                        break
                    }
                }
            }
        }

        if(targetSalePoint !== null)
            $('#igtf-bank').val(targetSalePoint.bank).trigger('change')
        else
            $('#igtf-bank').val('').trigger('change')

    }

    function IGTFBankSelecting(bankId){
        var targetBank = null

        for(let i = 0; i < banks.length; i++){
            if(parseInt(banks[i].id) === parseInt(bankId)){
                targetBank = banks[i]
                break
            }
        }               

        var salePointFinalIdx = 0

        if(Object.keys(payment_method_field_block).includes(selectedIGTFPaymentMethod)){
            if(payment_method_field_block[selectedIGTFPaymentMethod].includes('salepoint') === false){
                var to_block = payment_method_field_block[selectedIGTFPaymentMethod]
                
                if(targetBank !== null){
                    for (let i = 0; i < igtf_salepoint.options.length; i++) {
                        if (parseInt(igtf_salepoint.options[i].value) == parseInt(targetBank.salepoint)) {
                            salePointFinalIdx = i;
                            break;
                        }
                    }
                }
            }
        }

        igtf_salepoint.selectedIndex = salePointFinalIdx
    }

    function DisableIGTF(){
        if(igtfVisible === true){
            igtf_table.classList.add('d-none')
            HandleIGTF(true)
            igtfVisible = false

            igtf_price.value = null
            igtf_coin.value = null
            igtf_method.value = null
            igtf_bank.value = null
            $('#igtf-bank').select2('val', -1)
            igtf_salepoint.value = null
            igtf_document.value = null
        }
    }

    function EnableIGTF(){   
        if(igtfVisible === false)     {
            igtf_table.classList.remove('d-none')
            HandleIGTF(false)
            igtfVisible = true
        }
        
    }

    function UpdateIGTF(total){
        var igtf = (total * igtf_rate).toFixed(2)
        var igtfUSD = (igtf / coinValues['Dólar']).toFixed(2)
        igtf_total_bs.innerHTML = 'Bs. ' + GetPrettyCiphers(igtf)
        igtf_total_usd.innerHTML = GetPrettyCiphers(igtfUSD) + '$'
    }

    function HandleIGTF(disabling){    
        igtf_price.disabled = disabling
        igtf_coin.disabled = disabling
        igtf_method.disabled = disabling
        igtf_bank.disabled = disabling
        igtf_salepoint.disabled = disabling
        igtf_document.disabled = disabling
    }
</script>