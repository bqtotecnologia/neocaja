<script>
    function ToggleProductStyle(element){
        if(element.classList.contains('product-selected'))
            element.classList.remove('product-selected')
        else
            element.classList.add('product-selected')
    }


    function BuildProductRow(product){
        var productRow = document.createElement('tr')
        productRow.id = 'cart-' + product.code

        var nameCol = BuildProductNameColumn(product.name)
        var priceCol = BuildProductPriceColumn(GetPrettyCiphers(product.price))
        var total = (product.price * usdValue).toFixed(2)
        var totalCol = BuildProductTotalColumn(total)

        productRow.appendChild(nameCol)
        productRow.appendChild(priceCol)
        productRow.appendChild(totalCol)

        return productRow
    }

    function DeleteProductRow(product){
        const productToDelete = document.getElementById('cart-' + product.code)
        productToDelete.remove()
    }

    function BuildProductNameColumn(name){
        var nameCol = document.createElement('td')
        AddStyleToProductTD(nameCol)
        nameCol.classList.add('text-center')
        nameCol.innerHTML = name
        return nameCol
    }

    function BuildProductPriceColumn(price){
        var priceCol = document.createElement('td')
        AddStyleToProductTD(priceCol)
        priceCol.classList.add('text-right')
        priceCol.innerHTML = price
        return priceCol
    }

    function BuildProductTotalColumn(total){
        var totalCol = document.createElement('td')
        AddStyleToProductTD(totalCol)
        totalCol.innerHTML = GetPrettyCiphers(total)
        return totalCol
    }


    function FillSelectWithThisPaymentMethods(methods){
        methodSelect.innerHTML = ''
        var emptyOption = document.createElement('option')
        emptyOption.innerHTML = 'Escoja una opción'
        methodSelect.appendChild(emptyOption)

        methods.forEach((m) => {
            var option = document.createElement('option')
            option.innerHTML = m.bank
            option.value = m.id
            methodSelect.appendChild(option)
        })
    }

    function DisplayPaymentMethodData(paymentId, methodType){        
        var targetPayment = null
        paymentMethods[methodType].forEach((pm) => {
            if(pm.id === paymentId){
                targetPayment = pm
            }
        })

        const fieldTranslate = {
            'mobile_payment': 'l Pago móvil',
            'transfer': ' la Transferencia'
        }

        methodHeader.innerHTML = 'Datos de' + fieldTranslate[methodType]
        BuildPaymentMethodSelected(targetPayment)                
    }

    function BuildPaymentMethodSelected(payment){
        methodDataTable.innerHTML = ''
        const fieldTranslate = {
            'bank': 'Banco',
            'phone': 'Teléfono',
            'document': 'Cédula/Rif',
            'account_number': 'Número de cuenta'
        }

        for(let field in payment){
            if(!Object.keys(fieldTranslate).includes(field))
                continue

            var row = document.createElement('tr')
            var tdHeader = document.createElement('td')
            var tdValue = document.createElement('td')
            tdHeader.classList.add('fw-bold', 'bg-theme', 'text-white')
            tdValue.classList.add('border', 'border-black')
            tdHeader.innerHTML = fieldTranslate[field]
            tdValue.innerHTML = payment[field]
            row.appendChild(tdHeader)
            row.appendChild(tdValue)
            methodDataTable.appendChild(row)
        }
    }

    function CreateFormInputs(data){
        for(let key in data){            
            if(key === 'products'){
                data['products'].forEach((product) => {
                    var checkbox = document.createElement('input')
                    checkbox.type = 'checkbox'
                    checkbox.name = 'codes[]'
                    checkbox.checked = true
                    checkbox.value = product.code
                    checkbox.classList.add('d-none')
                    checkoutInputContainer.appendChild(checkbox)
                })
            }
            else{
                const input = CreateHiddenInput(key, data[key])
                checkoutInputContainer.appendChild(input)
            }
        }
    }

    function CreateHiddenInput(name, value){
        const input = document.createElement('input')
        input.type = 'text'
        input.name = name
        input.value = value
        input.classList.add('d-none')
        return input
    }

    function DisplayLoadedImage(){
        captureDisplayer.classList.add('d-none')
        captureDisplayer.src = ''

        const [file] = captureInput.files        
        if(file){
            const fileSize = captureInput.files[0].size
            if(fileSize >= maxCaptureSize){
                captureInput.value = ''
                var compressHelp = '<a class="fw-bold" target="_blank" href="https://tinypng.com/">¿Cómo comprimo mi imagen?</a>'
                Swal.fire({
                    title: "La imagen supera el límite de tamaño (1Mb). Intente recortarla o comprimirla",
                    icon: 'warning',
                    confirmButtonText: "Entendido",
                    html: compressHelp
                })
            }
            else{
                captureDisplayer.classList.remove('d-none')
                captureDisplayer.src = URL.createObjectURL(file)
            }
        }

    }

    function ShowMethodSelection(){
        methodSelectContainer.classList.remove('d-none')
    }

    function HideMethodSelection(){
        methodSelectContainer.classList.add('d-none')
    }

    function ShowPaymentData(){
        methodHeader.classList.remove('d-none')
        methodDataContainer.classList.remove('d-none')
    }

    function HidePaymentData(){
        methodHeader.classList.add('d-none')
        methodDataContainer.classList.add('d-none')
    }

    function ShowInputs(){
        checkoutInputContainer.classList.remove('d-none')
    }

    function HideInputs(){
        checkoutInputContainer.classList.add('d-none')
    }

    function AddStyleToProductTD(td){
        td.classList.add('text-right', 'p-1')
    }

    function ScrollToBegin(){
        pageBody.scrollIntoView(true, { behavior: "instant", block:'center'});
    }

    function ShowProductSelecting(){
        ScrollToBegin()
        //dateContainer.classList.add('disappear')

        productSelectingContainer.classList.remove('d-none')
        productSelectingContainer.classList.add('spawn-soft-slide-down-long')
        
        /*
        cartContainer.classList.add('spawn-soft-slide-down-long')
        cartContainer.classList.remove('d-none')
        proceedContainer.classList.add('spawn-soft-slide-down-long')
        proceedContainer.classList.remove('d-none')
        */
    }

    function ShowCheckout(){
        ScrollToBegin()
        productContainer.classList.add('disappear')
        cartContainer.classList.add('disappear')
        proceedContainer.classList.add('disappear')
        checkoutContainer.classList.remove('my-hidden')
        checkoutContainer.classList.add('appear')
    }

</script>