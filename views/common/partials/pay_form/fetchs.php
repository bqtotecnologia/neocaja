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

        const dataToSend = {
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

        console.log(dataToSend)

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