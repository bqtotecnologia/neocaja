<script>
    function RebuildProductOptions(){
        const selectOptions = Array.from(productSelect.children)
        const firstOption = selectOptions[0].cloneNode() // La primera opción es la que dice "Seleccione un producto"
        
        selectOptions.forEach((op) => { op.remove() })

        firstOption.innerHTML = 'Seleccione un producto'
        productSelect.appendChild(firstOption)

        productList.forEach((product) => {
            if(selectedIdx.includes(product.idx) && product.simple === 0 &&  product.real_name !== 'FOC')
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

        var row = BuildProductRow(targetProduct)
        selectedProducts.push(targetProduct)
        selectedIdx.push(targetProduct.idx)
        cartTable.appendChild(row)
        
        CalculateCartTotal()
        CleanProductDetails()
        RebuildProductOptions()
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
            usdTotal += product.price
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