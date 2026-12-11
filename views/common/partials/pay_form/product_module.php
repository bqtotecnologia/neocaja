<script>
    function RebuildProductOptions(){
        const selectOptions = Array.from(productSelect.children)
        const firstOption = selectOptions[0].cloneNode() // La primera opción es la que dice "Seleccione un producto"
        
        selectOptions.forEach((op) => { op.remove() })

        firstOption.innerHTML = 'Seleccione un producto'
        productSelect.appendChild(firstOption)

        productList.forEach((product) => {
            if(selectedIdx.includes(product.idx) && product.simple === 0)
                return

            var option = document.createElement('option')
            option.value = product.idx
            option.innerHTML = product.name

            productSelect.appendChild(option)
        })
    }

    function CleanSelectedProduct(){
        $('#product-select').val('').trigger('change')
        selectedProductBsContainer.classList.add('d-none')
        selectedProductBs.innerHTML = ''
    }

    function DisplayProductDetails(targetProduct){
        selectedProductBsContainer.classList.remove('d-none')
        selectedProductBsContainer.classList.remove('spawn-soft-slide-down-hide')
        selectedProductBsContainer.classList.add('spawn-soft-slide-down-long')
        addProductBtn.disabled = false
        selectedProductBs.innerHTML = GetPrettyCiphers(targetProduct.price * usdValue)
        selectedProductDescription.innerHTML = targetProduct.help
    }

    function CleanProductDetails(){
        selectedProductBsContainer.classList.add('spawn-soft-slide-down-hide')
        addProductBtn.disabled = true
    }

    function ProductSelecting(e){
        if(e.target.value === ''){
            CleanProductDetails();
            return
        }            

        var idx = e.target.value
        const selectedProduct = productList[idx]
        DisplayProductDetails(selectedProduct)   
    }

    function AddProductToCart(){
        if(productSelect.value === '')
            return

        const targetProduct = productList[productSelect.value]

        if(selectedProducts.length === 0)
            DisplayProceedButton()

        if(targetProduct.real_name === 'Mensualidad'){
            HandleMonthlyProductLogic(targetProduct)
        }
        DisplayNewProductInCart(targetProduct)
        
        CalculateCartTotal()
        CleanProductDetails()
        RebuildProductOptions()
    }

    function HandleMonthlyProductLogic(monthly){
        // Remueve todos los productos de abono de mensualidad del mes recibido
        var newList = []
        var newIdxs = []
        var idx = 0
        selectedProducts.forEach((product) => {            
            if(product.month === monthly.month && product.period === monthly.period && product.real_name === 'Abono Mensualidad'){
                DeleteSpecificProductFromCart(idx)                
            }
            else{
                newList.push(product)
                newIdxs.push(product.idx)
            }
            idx++
        })

        selectedProducts = newList
        selectedIdx = newIdxs

        if(selectedProducts.length === 0)
            HideProceedButton()
    }

    function DisplayNewProductInCart(product, partial = false){
        var row = BuildProductRow(product, partial)
        selectedProducts.push(product)
        selectedIdx.push(product.idx)
        cartTable.appendChild(row)
    }

    function AddSpecificPay(){
        if(partialPaymentInput.value === '0,00'){
            partialPaymentInput.classList.add('im-here')
            return
        }

        partialPaymentInput.classList.remove('im-here')
        RemovePartialProductsFromCart()
        var remaining = parseFloat(partialPaymentInput.value.replaceAll('.', '').replaceAll(',', '.'))
        var paidProducts = []
        var canContinue = true

        for(let i = 0; i < periodList.length; i++){
            var period = periodList[i]

            for(let j = 0; j < productList.length; j++){
                var product = productList[j]
                
                // Iteramos ignorando los productos seleccionados, los FOCs, los productos de periodo distinto y los productos de no-mensualidad
                if(selectedIdx.includes(product.idx) || product.real_name === 'FOC' || product.period !== period.name || product.simple === 1)
                    continue

                var price = (product.price * usdValue).toFixed(2)
                if(remaining < price){
                    if(product.real_name === 'Mensualidad'){
                        var partialUSD = (remaining / usdValue)

                        var partialProduct = {
                            'id': parseInt('<?= $partialMonthly['id'] ?>'),
                            'price': partialUSD,
                            'period': product.period,
                            'month': product.month,
                            'name': product.period + ': Abono Mensualidad ' + GetMonthNameByNumber(product.month),
                            'real_name': '<?= $partialMonthly['name'] ?>',
                            'help': '<?= $partialMonthly['help'] ?>',
                            'simple': 0,
                            'partial': 1,
                            'idx': null
                        }

                        paidProducts.push(partialProduct)
                        remaining = 0
                    }

                    canContinue = false
                    break
                }else{
                    product.partial = 1
                    paidProducts.push(product)
                    remaining -= price
                }
            }
            
            for(let j = 0; j < productList.length; j++){
                var product = productList[j]
                // Volvemos a iterar pero tomando en cuenta los FOCs
                if(selectedIdx.includes(product.id) || product.real_name !== 'FOC' || product.period !== period.name || product.simple === 1)
                    continue

                var price = (product.price * usdValue).toFixed(2)
                if(remaining < price){
                    canContinue = false
                    break
                }

                product.partial = 1
                paidProducts.push(product)
                remaining -= price

            }

            if(canContinue === false)
                break
        }

        if(paidProducts.length === 0){
            Swal.fire({
                title: "Monto insuficiente",
                icon: 'warning',
                html: 'El monto seleccionado no es suficiente para cubrir un solo concepto',
                confirmButtonText: "Entendido",
            })
        }
        else{
            if(remaining > 0){
                Swal.fire({
                    title: "Monto sobrante",
                    icon: 'warning',
                    html: 'El monto seleccionado alcanzó para pagar algunos conceptos, sin embargo quedó un sobrante de Bs.' + GetPrettyCiphers(remaining),
                    confirmButtonText: "Entendido",
                })  
            }

            paidProducts.forEach((product) => {
                DisplayNewProductInCart(product, true)
                CalculateCartTotal()
                RebuildProductOptions()
                CleanProductDetails()
            })
            DisplayProceedButton()
        }

        partialPaymentInput.value = '0,00'
    }

    function RemovePartialProductsFromCart(){
        // Remueve todos los productos añadidos al carrito por el campo de abonar monto específico
        var newList = []
        var newIdxs = []
        selectedProducts.forEach((product) => {            
            if(product.partial === undefined){
                newList.push(product)
                newIdxs.push(product.idx)
            }
        })

        DeletePartialProductRows()
        selectedProducts = newList
        selectedIdx = newIdxs
        CalculateCartTotal()
        RebuildProductOptions()
        CleanProductDetails()

        if(selectedProducts.length === 0)
            HideProceedButton()
    }

    function RemoveProductFromCart(idx){
        var newList = []
        var newIdxs = []
        selectedProducts.forEach((product) => {
            if(product.idx !== idx){
                newList.push(product)
                newIdxs.push(product.idx)
            }
        })

        DeleteProductRow(idx)
        selectedProducts = newList
        selectedIdx = newIdxs
        CalculateCartTotal()
        RebuildProductOptions()
        CleanProductDetails()

        if(selectedProducts.length === 0)
            HideProceedButton()
    }

    function CalculateCartTotal(){
        var usdTotal = 0

        selectedProducts.forEach((product) => {
            usdTotal += parseFloat(product.price)
        })

        var vesTotal = (usdTotal * usdValue).toFixed(2)

        totalUSDLabel.innerHTML = GetPrettyCiphers(usdTotal)
        totalVESLabel.innerHTML = GetPrettyCiphers(vesTotal)
    }

    async function CheckUSDRateOfDay(){
        date = dateInput.value
        usdRateContainer.classList.add('d-none')
        error = ''
        
        if(date === '')
            return

        var splits = date.split('-')
        var today = new Date();
        var selectedDate = splits[1] + '-' + splits[2] + '-' + splits[0]
        selectedDate = new Date(selectedDate)
        if(selectedDate > today)
            error = 'La fecha seleccionada debe ser igual o anterior a la fecha actual'

        if(error !== ''){
            Swal.fire({
                title: error,
                icon: 'warning',
                confirmButtonText: "Entendido",
            })

            return
        }

        var fetchResult = await FetchUSDValueOfDay(date)

        if(typeof fetchResult !== "string"){
            fixedRateDate = splits[2] + '/' + splits[1] + '/' + splits[0]
            rateDate = date                    
            usdValue = parseFloat(fetchResult['data'])
            checkoutInputContainer.appendChild(CreateHiddenInput('date', rateDate))
            ShowProductSelecting()
            usdRateLabel.innerHTML = usdValue
            usdRateContainer.classList.remove('d-none')
            usdRateContainer.classList.add('spawn-soft-slide-down-long')
            productSelectingContainer.classList.remove('d-none')
        }
    }
</script>