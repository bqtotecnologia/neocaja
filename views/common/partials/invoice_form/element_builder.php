<script>     
    ////////////////////////// ACCOUNTS //////////////////////////
    function ShowScholarship(){
        if(scholarshipped){
            scholarshipContainer.classList.remove('d-none')
            scholarshipContainer.innerHTML = 'Beca ' + targetAccount['scholarship'] + ' ' + targetAccount['scholarship_coverage'] + '%'
        }
    }

    function ShowCompany(){
        if(targetAccount['company'] !== null){
            companyContainer.classList.remove('d-none')
            companyContainer.innerHTML = ' A nombre de ' + targetAccount['company'] + ' ' + targetAccount['rif_letter'] + '-' + targetAccount['rif_number']
        }
    }

    function DisplayPeriods(periods){
        periodButtonsContainer.innerHTML = ''

        periods.forEach((period) => {
            last_period = period
            var btn = GetNewPeriodButton(period)
            periodButtonsContainer.prepend(btn)
        })

        document.getElementById('btn-' + periods[0]).classList.add('btn-success')
    }
    
    ////////////////////////// INVOICE //////////////////////////

    function DisplayCoinHistory(coin){
        var text = `
        <table class="table table-striped col-12 datatable-date-2">
            <thead class="bg-theme text-white fw-bold h6">
                <tr>
                    <th>Fecha</th>
                    <th>Tasa</th>
                </tr>
            </thead>
            <tbody>`

        coinHistories[coin].forEach((history) => {
            text += 
                `<tr>
                    <td>` + history['date'] + `</td>
                    <td>` + history['value'] + `</td>
                </tr>`
        })

        text += `</tbody></table>`

        Swal.fire({
            title: '7 tasas más recientes del ' + coin,
            html:text
        })
    } 

    function AddInvoice(month, invoice){
        if(invoice.paid === 0 && monthReached === false){
            monthReached = true
            
            lastMonth = GetMonthNumberByName(month)
        }

        var numberDisplay = GetMonthNumberByName(month)
        if(numberDisplay.length === 1)
            numberDisplay = '0' + numberDisplay

        var invoiceMonthCol = document.createElement('td')
        AddBorderToTD(invoiceMonthCol)
        AddInvoiceClassToTD(invoiceMonthCol)
        invoiceMonthCol.innerHTML = numberDisplay + ' ' + month

        // Paid column
        var invoicePaidCol = document.createElement('td')
        AddBorderToTD(invoicePaidCol)
        AddInvoiceClassToTD(invoicePaidCol)
        var paidSymbol = document.createElement('i')
        paidSymbol.classList.add('fa')

        if(invoice.paid === 1){
            paidSymbol.classList.add('fa-check')
            paidSymbol.classList.add('text-success')
        }
        else{
            paidSymbol.classList.add('fa-close')
            paidSymbol.classList.add('text-danger')
        }
        invoicePaidCol.appendChild(paidSymbol)

        // Debt column
        var invoiceDebtCol = document.createElement('td')
        AddBorderToTD(invoiceDebtCol)
        AddInvoiceClassToTD(invoiceDebtCol)
        var debtSymbol = document.createElement('i')
        debtSymbol.classList.add('fa')

        if(invoice.debt === 1){
            debtSymbol.classList.add('fa-check')
            debtSymbol.classList.add('text-success')
        }
        else{
            debtSymbol.classList.add('fa-close')
            debtSymbol.classList.add('text-danger')
        }
        invoiceDebtCol.appendChild(debtSymbol)

        // Debt paid column
        var invoiceDebtPaidCol = document.createElement('td')
        AddBorderToTD(invoiceDebtPaidCol)
        AddInvoiceClassToTD(invoiceDebtPaidCol)
        var debtPaidSymbol = document.createElement('i')
        debtPaidSymbol.classList.add('fa')

        if(invoice.debt_paid === 1){
            debtPaidSymbol.classList.add('fa-check')
            debtPaidSymbol.classList.add('text-success')
        }
        else{
            debtPaidSymbol.classList.add('fa-close')
            debtPaidSymbol.classList.add('text-danger')
        }
        invoiceDebtPaidCol.appendChild(debtPaidSymbol)

        // Partial column
        var invoicePartialCol = document.createElement('td')
        AddBorderToTD(invoicePartialCol)
        AddInvoiceClassToTD(invoicePartialCol)
        var partialSymbol = document.createElement('i')
        partialSymbol.classList.add('fa')

        if(invoice.partial === 1){
            partialMonths.push(month)
            partialSymbol.classList.add('fa-check')
            partialSymbol.classList.add('text-success')
        }
        else{
            partialSymbol.classList.add('fa-close')
            partialSymbol.classList.add('text-danger')
        }
        invoicePartialCol.appendChild(partialSymbol)

        // Acquitted column
        var invoiceAcquittedCol = document.createElement('td')
        AddBorderToTD(invoiceAcquittedCol)
        AddInvoiceClassToTD(invoiceAcquittedCol)
        var acquittedSymbol = document.createElement('i')
        acquittedSymbol.classList.add('fa')
        
        if(invoice.acquitted === 1){
            acquittedSymbol.classList.add('fa-check')
            acquittedSymbol.classList.add('text-success')
        }
        else{
            acquittedSymbol.classList.add('fa-close')
            acquittedSymbol.classList.add('text-danger')
        }
        invoiceAcquittedCol.appendChild(acquittedSymbol)


        // See invoice column
        var invoiceCol = document.createElement('td')
        invoiceCol = document.createElement('td')
        AddBorderToTD(invoiceCol)
        AddInvoiceClassToTD(invoiceCol)

        if(invoice.invoice !== undefined){
            var seeLink = document.createElement('a')
            seeLink.classList.add('h6')
            seeLink.href = '<?= $base_url ?>/views/detailers/invoice_details.php?id=' + invoice.invoice
            seeLink.target = '_blank'
            seeLink.innerHTML = 'Ver'
            seeLink.classList.add('fw-bold')
            invoiceCol.appendChild(seeLink)        
        }

        var row = document.createElement('tr')
        row.classList.add('text-center')
        row.classList.add('fs-5')
        row.classList.add('text-black')
        row.appendChild(invoiceMonthCol)
        row.appendChild(invoicePaidCol)
        row.appendChild(invoiceDebtCol)
        row.appendChild(invoiceDebtPaidCol)
        row.appendChild(invoicePartialCol)
        row.appendChild(invoiceAcquittedCol)
        row.appendChild(invoiceCol)
        
        invoiceTable.appendChild(row)
    }

    ////////////////////////// PRODUCTS //////////////////////////

    function BuildProductRow(){
        var productId = String(nextProduct)

        var productCol = GetNewProductColumn(productId)        
        var monthCol = GetNewMonthColumn(productId)
        var periodCol = GetNewPeriodColumn(productId)
        var basePriceCol = GetNewBasePriceColumn(productId)
        var totalCol = GetNewTotalColumn(productId)
        var eraseCol = GetNewEraseButtonColumn(productId)      

        var row = document.createElement('tr')
        row.classList.add('text-center', 'fs-5')
        row.id = "product-row-" + productId
        row.appendChild(productCol)
        row.appendChild(monthCol)
        row.appendChild(periodCol)
        row.appendChild(basePriceCol)
        row.appendChild(totalCol)
        row.appendChild(eraseCol)

        productTable.appendChild(row)
    }

    function GetNewProductColumn(productId){
        var productCol = document.createElement('td')
        var productSelect = document.createElement('select')
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        productSelect.appendChild(option)
        AddSelect2Style(productSelect)        
        var buffer = "product-id-" + productId
        productSelect.id = buffer
        productSelect.name = buffer
        products.forEach((product) => {
            var option = document.createElement('option')
            option.value = product['id']
            option.innerHTML = product['name']
            productSelect.appendChild(option)
        })
        productCol.appendChild(productSelect)
        return productCol
    }

    function GetNewMonthColumn(productId){
        var monthCol = document.createElement('td')
        var div = document.createElement('div')
        div.classList.add('d-flex', 'justify-content-center', 'm-0')
        monthCol.appendChild(div)
        var monthSelect = document.createElement('select')
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        monthSelect.appendChild(option)
        monthSelect.addEventListener('click', function() { UpdateProductsPrice() })
        monthSelect.classList.add('form-control', 'col-12', 'col-md-8')
        buffer = "product-month-" + productId
        monthSelect.id = buffer
        monthSelect.name = buffer
        
        allMonths.forEach((month) => {
            var option = document.createElement('option')
            option.value = GetMonthNumberByName(month)
            option.innerHTML = month

            monthSelect.appendChild(option)
        })

        div.appendChild(monthSelect)
        return monthCol
    }

    function GetNewPeriodColumn(productId){
        var periodCol = document.createElement('td')
        var div = document.createElement('div')
        div.classList.add('d-flex', 'justify-content-center', 'm-0')
        periodCol.appendChild(div)
        var periodSelect = document.createElement('select')
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        periodSelect.appendChild(option)
        periodSelect.classList.add('form-control', 'col-12', 'col-md-8', 'select2')
        buffer = "product-period-" + productId
        periodSelect.id = buffer
        periodSelect.name = buffer
        
        for(let period in debtData.data){
            var option = document.createElement('option')
            option.value = period
            option.innerHTML = period
            if(period === currentPeriod)
                option.selected = true

            periodSelect.appendChild(option)
        }

        div.appendChild(periodSelect)
        return periodCol
    }

    function GetNewBasePriceColumn(productId){
        var basePriceCol = document.createElement('td')
        var basePriceInput = document.createElement('input')
        var name = "product-baseprice-" + productId
        basePriceInput.name = name
        basePriceInput.id = name
        basePriceInput.type = 'text'
        basePriceInput.autocomplete = 'off'
        basePriceInput.classList.add('form-control')
        basePriceCol.appendChild(basePriceInput)
        basePriceInput.addEventListener('keyup', function(e){ UpdateProductsPrice() })
        return basePriceCol
    }

    function GetNewTotalColumn(productId){
        var totalCol = document.createElement('td')
        var totalInput = document.createElement('input')
        totalInput.type = 'text'
        totalInput.disabled = true
        totalInput.id = "product-total-" + productId
        totalInput.classList.add('form-control')
        totalCol.appendChild(totalInput)
        return totalCol
    }

    function GetNewEraseButtonColumn(productId){
        var eraseCol = document.createElement('td')
        eraseCol.classList.add('text-center')
        var eraseBtn = document.createElement('button')
        eraseBtn.classList.add('btn', 'btn-danger')
        eraseBtn.title = 'Eliminar fila'
        eraseBtn.type = 'button'
        eraseBtn.addEventListener('click', function(){ DeleteProductRow(productId)})
        var eraseIcon = document.createElement('i')
        eraseIcon.classList.add('fa', 'fa-trash')
        eraseBtn.appendChild(eraseIcon)
        eraseCol.appendChild(eraseBtn)
        return eraseCol
    }

    ////////////////////////// DEBT TABLE //////////////////////////

    function BuildDebtTable(debtData){
        debtContainer.classList.remove('d-none')
        debtTable.innerHTML = ''

        if(debtData === false)
            return

        var monthlyRow = BuildDebtMonthlyRow('Mensualidad', debtData.months)
        var retardRow = BuildDebtMonthlyRow('Mora', debtData.retard)
        var focRow = BuildDebtFOCRow(debtData.foc)

        var focTotal = 0
        for(let signature in debtData.foc){
            focTotal += debtData.foc[signature]
        }
        var total = debtData.months.total + debtData.retard.total + focTotal

        var totalRow = BuildDebtTotalRow(total)

        debtTable.appendChild(monthlyRow)
        debtTable.appendChild(retardRow)
        debtTable.appendChild(focRow)
        debtTable.appendChild(totalRow)
    }

    function BuildDebtMonthlyRow(title, monnthlyDebt){
        var monthlyRow = document.createElement('tr')
        var monthlyCol = document.createElement('td')
        var monthlyVES = document.createElement('td')
        var monthlyUSD = document.createElement('td')
        var vesContainer = document.createElement('div')
        var usdContainer = document.createElement('div')

        monthlyCol.innerHTML = title

        AddBorderToTD(monthlyCol)
        AddDebtHeaderStyle(monthlyCol)
        AddBorderToTD(monthlyVES)
        AddBorderToTD(monthlyUSD)
        monthlyVES.classList.add('align-middle')
        monthlyUSD.classList.add('align-middle')
        monthlyVES.appendChild(vesContainer)
        monthlyUSD.appendChild(usdContainer)
        AddStylesToDebtSpanContainer(vesContainer)
        AddStylesToDebtSpanContainer(usdContainer)

        if(monnthlyDebt.total > 0){            
            monthlyVES.classList.add('text-danger')  
            monthlyUSD.classList.add('text-danger')  
            
            for(let key in monnthlyDebt.detail){
                var debt = monnthlyDebt.detail[key]

                var monthVesSpan = GetDebtSpan()
                var priceVesSpan = GetDebtSpan()
                var monthUsdSpan = GetDebtSpan()
                var priceUsdSpan = GetDebtSpan()

                monthVesSpan.innerHTML = key
                priceVesSpan.innerHTML = 'Bs.' + String(GetPrettyCiphers(debt * coinValues['Dólar']))
                vesContainer.appendChild(monthVesSpan)
                vesContainer.appendChild(priceVesSpan)

                monthUsdSpan.innerHTML = key
                priceUsdSpan.innerHTML = String(GetPrettyCiphers(debt)) + '$'
                usdContainer.appendChild(monthUsdSpan)
                usdContainer.appendChild(priceUsdSpan)
            }            
        }
        else{
            monthlyVES.classList.add('text-success')  
            monthlyUSD.classList.add('text-success')  
            monthlyVES.innerHTML = 'SIN DEUDA'
            monthlyUSD.innerHTML = 'SIN DEUDA'
        }
        monthlyRow.appendChild(monthlyCol)
        monthlyRow.appendChild(monthlyVES)
        monthlyRow.appendChild(monthlyUSD)

        return monthlyRow
    }

    function BuildDebtFOCRow(focDebt){
        var focRow = document.createElement('tr')            
        var focCol = document.createElement('td')
        var focVES = document.createElement('td')
        var focUSD = document.createElement('td')

        var vesContainer = document.createElement('div')
        var usdContainer = document.createElement('div')

        AddBorderToTD(focCol)
        AddDebtHeaderStyle(focCol)
        focVES.classList.add('align-middle')
        focUSD.classList.add('align-middle')
        focVES.appendChild(vesContainer)
        focUSD.appendChild(usdContainer)
        AddBorderToTD(focVES)
        AddBorderToTD(focUSD)
        AddStylesToDebtSpanContainer(vesContainer)
        AddStylesToDebtSpanContainer(usdContainer)
        focCol.innerHTML = 'FOC'

        focRow.appendChild(focCol)

        for(let signature in focDebt){
            if(parseInt(focDebt[signature]) === 0){
                focVES.classList.add('text-success')  
                focVES.colSpan = 2
                focVES.innerHTML = 'PAGADO'      
                focVES.classList.add('align-middle')      
                focRow.appendChild(focVES)
            }
            else{
                focVES.classList.add('text-danger')  
                focUSD.classList.add('text-danger')

                var focVesSignatureSpan = GetDebtSpan()
                var focVesPriceSpan = GetDebtSpan()
                var focSignatureUsdSpan = GetDebtSpan()
                var focUsdPriceSpan = GetDebtSpan()

                focVesSignatureSpan.innerHTML = signature
                focVesPriceSpan.innerHTML = ' Bs. ' + GetPrettyCiphers(parseFloat(focDebt[signature]) * coinValues['Dólar'])
                vesContainer.appendChild(focVesSignatureSpan)
                vesContainer.appendChild(focVesPriceSpan)

                focSignatureUsdSpan.innerHTML = signature
                focUsdPriceSpan.innerHTML = focDebt[signature] + '$'
                usdContainer.appendChild(focSignatureUsdSpan)
                usdContainer.appendChild(focUsdPriceSpan)

                focRow.appendChild(focCol)
                focRow.appendChild(focVES)
                focRow.appendChild(focUSD)
            }
        }



        return focRow
    }

    function BuildDebtTotalRow(totalUSD){
        var totalRow = document.createElement('tr')
        var totalCol = document.createElement('td')
        var vesCol = document.createElement('td')
        var usdCol = document.createElement('td')

        totalCol.innerHTML = 'TOTAL'
        AddBorderToTD(totalCol)
        AddDebtHeaderStyle(totalCol)
        AddBorderToTD(vesCol)
        vesCol.classList.add('align-middle')
        usdCol.classList.add('align-middle')
        AddBorderToTD(usdCol)

        totalRow.appendChild(totalCol)
        if(totalUSD > 0){
            vesCol.classList.add('text-danger', 'fw-bold')
            usdCol.classList.add('text-danger', 'fw-bold')
            vesCol.innerHTML = 'Bs. ' + GetPrettyCiphers(totalUSD * coinValues['Dólar'])
            usdCol.innerHTML = totalUSD + '$'
            totalRow.appendChild(vesCol)
            totalRow.appendChild(usdCol)
        }
        else{
            vesCol.classList.add('text-success')
            vesCol.innerHTML = 'SIN DEUDA'
            vesCol.colSpan = 2
            totalRow.appendChild(vesCol)
        }
        
        return totalRow
    }


    ////////////////////////// PAYMENT METHODS //////////////////////////
    function BuildPaymentMethodRow(){
        var paymentId = String(nextPaymentMethod)

        var paymentMethodCol = GetNewPaymentMethodColumn(paymentId)        
        var coinCol = GetNewCoinColumn(paymentId)
        var bankCol = GetNewBankColumn(paymentId)
        var salePointCol = GetNewSalePointColumn(paymentId)
        var documentNumberCol = GetNewDocumentNumberColumn(paymentId)
        var priceCol = GetNewPaymentPriceColumn(paymentId)
        var totalCol = GetNewPaymentTotalColumn(paymentId)
        var eraseCol = GetNewErasePaymentButtonColumn(paymentId)      

        var row = document.createElement('tr')
        row.classList.add('text-center', 'fs-5')
        row.id = "payment-row-" + paymentId
        row.appendChild(paymentMethodCol)
        row.appendChild(coinCol)
        row.appendChild(bankCol)
        row.appendChild(salePointCol)
        row.appendChild(documentNumberCol)
        row.appendChild(priceCol)
        row.appendChild(totalCol)
        row.appendChild(eraseCol)

        paymentTable.appendChild(row)
    }

    function GetNewPaymentMethodColumn(paymentId){
        var methodCol = document.createElement('td')
        methodCol.classList.add('px-0')
        var methodSelect = document.createElement('select')
        var div = document.createElement('div')
        div.classList.add('d-flex', 'justify-content-center', 'm-0', 'w-100', 'p-0')
        methodCol.appendChild(div)
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        methodSelect.appendChild(option)
        var buffer = "payment-method-" + paymentId
        methodSelect.id = buffer
        methodSelect.name = buffer
        payment_methods.forEach((payment_method) => {
            var option = document.createElement('option')
            option.value = payment_method['id']
            option.innerHTML = payment_method['name']
            methodSelect.appendChild(option)
        })
        methodSelect.classList.add('form-control', 'col-11')
        methodSelect.addEventListener('change', function(e) { PaymentMethodSelecting(paymentId, e) })
        methodCol.appendChild(methodSelect)
        div.appendChild(methodSelect)
        return methodCol
    }

    function GetNewCoinColumn(paymentId){
        var coinCol = document.createElement('td')
        var coinSelect = document.createElement('select')
        var div = document.createElement('div')
        div.classList.add('d-flex', 'justify-content-center', 'm-0')
        coinCol.appendChild(div)
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        coinSelect.appendChild(option)
        var buffer = "payment-coin-" + paymentId
        coinSelect.id = buffer
        coinSelect.name = buffer
        coins.forEach((coin) => {
            var option = document.createElement('option')
            option.value = coin['id']
            option.innerHTML = coin['name']
            if(coin['name'] === 'Bolívar')
                option.selected = true
            
            coinSelect.appendChild(option)
        })
        coinSelect.classList.add('form-control', 'col-11')
        coinSelect.addEventListener('change', function(e) { CoinSelecting(paymentId, e) })
        coinCol.appendChild(coinSelect)
        div.appendChild(coinSelect)
        return coinCol
    }

    function GetNewBankColumn(paymentId){
        var bankCol = document.createElement('td')
        var bankSelect = document.createElement('select')
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        bankSelect.appendChild(option)
        var buffer = "payment-bank-" + paymentId
        bankSelect.id = buffer
        bankSelect.name = buffer
        banks.forEach((bank) => {
            var option = document.createElement('option')
            option.value = bank['id']
            option.innerHTML = bank['name']
            bankSelect.appendChild(option)
        })
        AddSelect2Style(bankSelect)  
        bankSelect.addEventListener('change', function(e) { BankSelecting(paymentId, e) })
        bankSelect.classList.remove('col-md-8')
        bankCol.appendChild(bankSelect)
        return bankCol
    }

    function GetNewSalePointColumn(paymentId){
        var salePointCol = document.createElement('td')
        var salePointSelect = document.createElement('select')
        var div = document.createElement('div')
        div.classList.add('d-flex', 'justify-content-center', 'm-0')
        salePointCol.appendChild(div)
        var option = document.createElement('option')
        option.innerHTML = "&nbsp"
        option.value = ''
        salePointSelect.appendChild(option)
        var buffer = "payment-salepoint-" + paymentId
        salePointSelect.id = buffer
        salePointSelect.name = buffer
        sale_points.forEach((sale_point) => {
            var option = document.createElement('option')
            option.value = sale_point['id']
            option.innerHTML = sale_point['code']
            salePointSelect.appendChild(option)
        })        
        salePointSelect.addEventListener('change', function(e) { SalePointSelecting(paymentId, e) })
        salePointSelect.classList.add('form-control', 'col-11')
        salePointCol.appendChild(salePointSelect)
        div.appendChild(salePointSelect)
        return salePointCol
    }

    function GetNewDocumentNumberColumn(paymentId){
        var documentNumberCol = document.createElement('td')
        var documentNumberInput = document.createElement('input')
        var name = "payment-document-" + paymentId
        documentNumberInput.type = 'text'
        documentNumberInput.id = name
        documentNumberInput.name = name
        documentNumberInput.placeholder = 'Referencia completa'
        documentNumberInput.autocomplete = 'off'
        documentNumberInput.classList.add('form-control')
        documentNumberCol.appendChild(documentNumberInput)
        documentNumberInput.addEventListener('change', function(e){ UpdatePaymentPrice(paymentId); UpdatePaymentTotal(); })
        return documentNumberCol
    }

    function GetNewPaymentPriceColumn(paymentId){
        var priceCol = document.createElement('td')
        var priceInput = document.createElement('input')
        var name = "payment-price-" + paymentId
        priceInput.type = 'text'
        priceInput.id = name
        priceInput.name = name
        priceInput.autocomplete = 'off'
        priceInput.classList.add('form-control')
        priceCol.appendChild(priceInput)
        priceInput.addEventListener('keyup', function(e){ UpdatePaymentPrice(paymentId); UpdatePaymentTotal(); })
        return priceCol
    }

    function GetNewPaymentTotalColumn(paymentId){
        var totalCol = document.createElement('td')
        var totalInput = document.createElement('input')
        totalInput.type = 'text'
        totalInput.disabled = true
        totalInput.id = "payment-total-" + paymentId
        totalInput.classList.add('form-control')
        totalCol.appendChild(totalInput)
        return totalCol
    }

    function GetNewErasePaymentButtonColumn(paymentId){
        var eraseCol = document.createElement('td')
        eraseCol.classList.add('text-center')
        var eraseBtn = document.createElement('button')
        eraseBtn.classList.add('btn', 'btn-danger')
        eraseBtn.title = 'Eliminar fila'
        eraseBtn.type = 'button'
        eraseBtn.addEventListener('click', function(){ DeletePaymentRow(paymentId)})
        var eraseIcon = document.createElement('i')
        eraseIcon.classList.add('fa', 'fa-trash')
        eraseBtn.appendChild(eraseIcon)
        eraseCol.appendChild(eraseBtn)
        return eraseCol
    }

    function UpdatePaymentMethodsDiffWithProducts(){
        const diffElement = document.getElementById('payment-diff')
        const diffUSDElement = document.getElementById('payment-diff-usd')
        const productsTotal = document.getElementById('products-total-bs').innerHTML.replaceAll('Bs. ', '').replaceAll('.', '').replaceAll(',', '.')
        const paymentsTotal = document.getElementById('payment-total').innerHTML.replaceAll('Bs. ', '').replaceAll('.', '').replaceAll(',', '.')

        diffElement.classList.remove('text-danger')
        diffElement.classList.remove('text-success')

        diffUSDElement.classList.remove('text-danger')
        diffUSDElement.classList.remove('text-success')
        
        if(productsTotal !== '' && paymentsTotal !== ''){
            var diff = (parseFloat(productsTotal) - parseFloat(paymentsTotal)).toFixed(2)
            if(diff <= 0.001 && diff >= -0.001){
                diffUSDElement.classList.add('text-success')
                diffElement.classList.add('text-success')
            }
            else{
                diffUSDElement.classList.add('text-danger')
                diffElement.classList.add('text-danger')
            }
            diffElement.innerHTML = 'Bs. ' + diff
            diffUSDElement.innerHTML = '$ ' + (diff / coinValues['Dólar']) .toFixed(4)
        }
    }

    function GetNewPeriodButton(period){
        var container = document.createElement('div')
        container.classList.add('text-center', 'row', 'p-3')
        var btn = document.createElement('button')
        btn.classList.add('btn', 'btn-secondary', 'btn-period')
        btn.title = period
        btn.innerHTML = period
        btn.type = 'button'
        btn.id = 'btn-' + period

        btn.addEventListener('click', function(){ 
            ChangeSelectedPeriod(period)
        })

        container.appendChild(btn)
        return container
    }

    function ChangeSelectedPeriod(period){
        chosenPeriod = period;
        DisplayDebt(period);
        DisplayInvoices(period);

        const buttons = document.getElementsByClassName('btn-period')

        Array.from(buttons).forEach((btn) => {            
            btn.classList.add('btn-secondary')
            btn.classList.remove('btn-success')
        })

        document.getElementById('btn-' + period).classList.add('btn-success')
    }

    function CleanPeriodButtons(){
        const buttons = document.getElementsByClassName('btn-period')

        Array.from(buttons).forEach((btn) => {            
            btn.remove()
        })
    }
    

    ////////////////////////// STYLE FUNCTIONS //////////////////////////
    function AddInvoiceClassToTD(td){
        td.classList.add('bg-white', 'text-black', 'align-middle')
    }

    function AddBorderToTD(td){
        td.classList.add('p-1', 'border', 'border-black')
    }

    function AddStylesToDebtSpanContainer(element){
        element.classList.add('d-flex', 'justify-content-around', 'flex-wrap')
    }

    function AddDebtHeaderStyle(td){
        td.classList.add('bg-theme', 'text-white', 'fw-bold', 'align-middle')
    }

    function AddSelect2Style(select){
        select.classList.add('form-control', 'col-12', 'col-md-8', 'select2')
    }

    function GetDebtSpan(){
        var span = document.createElement('span')
        span.classList.add('col-6', 'p-0')
        return span
    }
</script>