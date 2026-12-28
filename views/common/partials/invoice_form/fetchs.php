<script>
    async function FetchCoinRatesOfDay(date){
        var url = '<?= $base_url ?>/api/get_coin_values_of_date.php?date=' + date
        var fetchConfig = {
            method: 'GET', 
            headers: {
                'Content-Type': 'application/json',
            },
        }

        return await TryFetch(url, fetchConfig)
    }

    async function GetAccountByCedula(cedula, letter){
        var url = '<?= $base_url ?>/api/get_account_by_cedula.php?cedula=' + cedula + '&letter=' + letter
        var fetchConfig = {
            method: 'GET', 
            headers: {
                'Content-Type': 'application/json',
            },
        }

        return await TryFetch(url, fetchConfig)
    }

    async function GetAccountData(account){
        var url = '<?= $base_url ?>/api/get_account_data.php?account=' + account
        var fetchConfig = {
            method: 'GET', 
            headers: {
                'Content-Type': 'application/json',
            },
        }

        return await TryFetch(url, fetchConfig)
    }  

    async function GetAccountState(account){
        var url = '<?= $base_url ?>/api/get_account_state.php?account=' + account
        var fetchConfig = {
            method: 'GET', 
            headers: {
                'Content-Type': 'application/json',
            },
        }

        return await TryFetch(url, fetchConfig)
    }

    async function GetDebtOfAccount(account){
        var url = '<?= $base_url ?>/api/get_account_debt.php?account=' + account
        var fetchConfig = {
            method: 'GET', 
            headers: {
                'Content-Type': 'application/json',
            },
        }

        return await TryFetch(url, fetchConfig)
    }

    async function GetAccountPayment(id){
        var url = '<?= $base_url ?>/api/get_remote_payment.php?id=' + id
        var fetchConfig = {
            method: 'GET', 
            headers: {
                'Content-Type': 'application/json',
            },
        }

        return await TryFetch(url, fetchConfig)
    }

    async function ValidateInvoiceAttempt(cashierIntents, account_id){
        var url = '<?= $base_url ?>/api/validate_invoice_attepmt.php'

        var dataToSend = {
            'intents': cashierIntents,
            'account_id': account_id,
        }

        var fetchConfig = {
            method: 'POST', 
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(dataToSend)
        }

        return await TryFetch(url, fetchConfig)
    }
</script>