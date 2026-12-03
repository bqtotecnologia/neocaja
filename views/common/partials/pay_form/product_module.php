<script>
    function ResetProducts(){
        selectedProducts = []
        productList = []
        cartTable.innerHTML = ''
    }

    function CleanSelectedProduct(){
        $('#product-select').val('').trigger('change')
        selectedProductBsContainer.classList.add('d-none')
        selectedProductBs.innerHTML = ''
    }

    function DisplayProductPrice(usdPrice){
        selectedProductBsContainer.classList.remove('d-none')
        selectedProductBs.innerHTML = GetPrettyCiphers(usdPrice * usdValue)
    }

    function ProductSelecting(e){
        if(e.target.value === '')
            return

        var idx = e.target.value
        const selectedProduct = productList[idx]
        console.log(usdValue)
        DisplayProductPrice(selectedProduct.price)   
    }

    function SelectProduct(element){
        if(proceedToPay)
            return

        var code = element.id
        var product = GetProductByCode(code)

        if(ProductInCart(product))
            RemoveProductFromCart(product)
        else
            AddProductToCart(product)

        UpdateTotal()
        
        ToggleProductStyle(element)        
    }

    function AddProductToCart(product){
        selectedProducts.push(product)
        var row = BuildProductRow(product)
        cartTable.appendChild(row)
    }

    function RemoveProductFromCart(productToRemove){
        var newList = []
        selectedProducts.forEach((product) => {
            if(product.code !== productToRemove.code)
                newList.push(product)
        })

        DeleteProductRow(productToRemove)
        selectedProducts = newList
    }

    function UpdateTotal(){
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