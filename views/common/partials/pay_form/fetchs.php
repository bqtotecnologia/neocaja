<script>
    async function FetchUSDValueOfDay(date){
        var url = '<?= $base_url ?>/api/get_usd_value_of_date.php'

        const dataToSend = {
            'date': date,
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

    async function TryRegisterPayment(payData){        
        var url = '<?= $base_url ?>/api/handle_remote_payment.php'

        var dataToSend = {
            'products': selectedProducts,
            'payment_method_type': paymentMethodSelected,
            'payData': payData
        }

        if(paymentMethodSelected === 'mobile_payment'){
            dataToSend['payment_method'] = mobilePaymentSelected
        }

        if(paymentMethodSelected === 'transfer'){
            dataToSend['payment_method'] = transferSelected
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