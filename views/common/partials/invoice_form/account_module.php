<script>    
    async function CheckCedula(e){
        const isNumeric = (string) => /^[+-]?\d+(\.\d+)?$/.test(string)

        if(e.key === 'Enter'){
            var cedula = cedula_input.value
            var letter = cedula_letter_select.value
            
            if(isNumeric(cedula)){
                var account = await GetAccountByCedula(cedula, letter)
                
                if(account.status === true)
                    await AccountSelecting(account.data)
                else{
                    Swal.fire({
                        title: account,
                        icon: "error",
                        html: '¿Desea registrar al cliente manualmente?',
                        showCancelButton: true,
                        confirmButtonText: "Proceder",
                        denyButtonText: 'Cancelar',
                        allowOutsideClick: false,
                        allowEscapeKey: false,
                    }).then((result) => {
                    if (result.isConfirmed)
                        window.location.href = "<?= $base_url ?>/views/forms/account_form.php?cedula=" + cedula;
                    })
                }

            }
            else{
                Swal.fire({
                    icon: 'error',
                    title: 'Cédula inválida'
                })
            }
        }
    }
    async function AccountSelecting(account){
        targetAccount = account        
        accountButton.classList.add('d-none')

        ToggleLoadingIcon()
        ClearInvoices()
        CleanPeriodButtons()
        CleanProducts()

        scholarshipped = !(targetAccount['scholarship_coverage'] === null && targetAccount['scholarship_coverage'] === null)

        chosenPeriod = ''
        availablePeriods = []
        
        debtContainer.classList.add('d-none')
        invoiceContainer.classList.add('d-none')           

        accountStates = await GetAccountState(targetAccount.id)
        debtData = await GetDebtOfAccount(targetAccount.id)

        console.log(accountStates)
        console.log(debtData)

        for(let period in accountStates.data){
            availablePeriods.push(period)
        }

        var lastPeriod = ''
        if(availablePeriods.length > 0){
            lastPeriod = availablePeriods[0]
        }

        var oldestDebt = false
        
        var periods = Object.keys(debtData.data)
        for (let i = periods.length - 1; i >= 0; i--) {
            var period = periods[i]
            var current = debtData.data[period]

            if(current.months.total > 0 || current.retard.total > 0){
                oldestDebt = period
                break
            }

            for(let signature in current.foc){
                if(current.foc[signature] > 0){
                    oldestDebt = period
                    break
                }
            }

            if(oldestDebt !== false)
                break
        }
        
        studentIsRetard = (oldestDebt !== lastPeriod) && (oldestDebt !== false)
        // Está moroso en un periodo anterior

        if(studentIsRetard)
            chosenPeriod = oldestDebt            
        else
            chosenPeriod = lastPeriod            
        
        await DisplayDefaultProduct()
        UpdateProductsPrice()

        accountButton.classList.remove('d-none')
        accountButton.href  = '<?= $base_url ?>' + '/views/detailers/account_details.php?id=' + targetAccount.id

        DisplayPeriods(availablePeriods)
        DisplayDebt(chosenPeriod)
        DisplayInvoices(chosenPeriod)
        ChangeSelectedPeriod(chosenPeriod)           
        ShowScholarship()
        ShowCompany()
        FillYoungestPayableMonths()

        ToggleLoadingIcon()

        if(studentIsRetard){
            Swal.fire({
                icon: 'warning',
                title: 'El estudiante tiene deuda de un periodo anterior',
                html: 'Posee deuda en uno o más periodos, siendo el primero de esos el <strong>' + chosenPeriod + '</strong>'
            })
        }
    }    

</script>