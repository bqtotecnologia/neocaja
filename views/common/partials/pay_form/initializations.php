<script>
    const pageBody = document.getElementById('page-body')
    const cartTable = document.getElementById('cart-table')
    const checkoutCartTable = document.getElementById('checkout-cart-table')    
    const usdRateLabel = document.getElementById('usd-rate-label')

    const dateContainer = document.getElementById('date-container')
    const checkoutContainer = document.getElementById('checkout-container')    
    const productContainer = document.getElementById('product-container')    
    const cartContainer = document.getElementById('cart-container')
    const proceedContainer = document.getElementById('proceed-container')
    const checkoutInputContainer = document.getElementById('checkout-inputs-container')    
    const methodSelectContainer = document.getElementById('payment-method-container')
    const methodDataContainer = document.getElementById('payment-method-display')
    const selectedProductBsContainer = document.getElementById('selected-product-bs-container')
    const usdRateContainer = document.getElementById('usd-rate-container')
    const productSelectingContainer = document.getElementById('product-selecting-container')
    const proceedButtonContainer = document.getElementById('proceed-button-container')
    const payDataContainer = document.getElementById('pay-data-container')
    const mobilePaymentPayDataContainer = document.getElementById('mobile-payment-pay-data-container')
    const transferPayDataContainer = document.getElementById('transfer-pay-data-container')
    const registerPaymentContainer = document.getElementById('register-payment-container')

    const totalUSDLabel = document.getElementById('total-usd')
    const totalVESLabel = document.getElementById('total-bs')
    const totalToPay = document.getElementById('total-to-pay')

    const methodDataTable = document.getElementById('payment-method-table')
    const methodHeader = document.getElementById('payment-method-header')
    const selectedProductBs = document.getElementById('selected-product-bs')    
    const selectedProductDescription = document.getElementById('selected-product-description')

    const dateInput = document.getElementById('pay-date')
    const partialPaymentInput = document.getElementById('partial-payment')
    const mobilePaymentCaptureInput = document.getElementById('mobile-payment-capture')
    const mobilePaymentCaptureDisplayer = document.getElementById('mobile-payment-capture-displayer')
    const transferCaptureInput = document.getElementById('transfer-capture')
    const transferCaptureDisplayer = document.getElementById('transfer-capture-displayer')
    const productSelect = document.getElementById('product-select')
    const addProductBtn = document.getElementById('add-product-btn')
    const proceedButton = document.getElementById('proceed-button')

    const maxCaptureSize = 1024 * 1024 // 1MB
    const availablePaymentMethods = ['mobile_payment', 'transfer']

    const monthNumbersByName = {
        'Enero': 1,
        'Febrero': 2,
        'Marzo': 3,
        'Abril': 4,
        'Mayo': 5,
        'Junio': 6,
        'Julio': 7,
        'Agosto': 8,
        'Septiembre': 9,
        'Octubre': 10,
        'Noviembre': 11,
        'Diciembre': 12
    }

    let paymentMethods = {}
    const mobile_payments = []
    const transfers = []
    let usdValue = null
    let rateDate = null
    let fixedRateDate = null
    let selectedProducts = []
    let selectedIdx = []
    let productList = []
    let periodList = []
    let periodProductsCount = {}
    let proceedToPay = false

    let accountStates = {}
    let focDebt = {}
    let youngestPayableMonths = {}
    let youngestPayablePeriod = null
    let i = 0
    let finalPrice = 0
    let paymentMethodSelected = ''
    let mobilePaymentSelected = ''
    let transferSelected = ''

    mobilePaymentCaptureInput.addEventListener('change', function(e) { DisplayLoadedImage(mobilePaymentCaptureInput, mobilePaymentCaptureDisplayer) })
    transferCaptureInput.addEventListener('change', function(e) { DisplayLoadedImage(transferCaptureInput, transferCaptureDisplayer) })

    $('#product-select').on('select2:select', async function (e) {
        ProductSelecting(e)
    })   
</script>

<script>
    youngestPayablePeriod = {
        'id': '<?= $youngestPayablePeriod['idperiodo'] ?>',
        'name': '<?= $youngestPayablePeriod['nombreperiodo'] ?>',
        'order': '<?= $youngestPayablePeriod['ordenperiodo'] ?>',
    }
</script>


<?php foreach($reversed_periods as $period) { ?>
    <script>
        var period = {
            'id': '<?= $period['idperiodo'] ?>',
            'name': '<?= $period['nombreperiodo'] ?>',
            'order': '<?= $period['ordenperiodo'] ?>',
        }
        periodList.push(period)
    </script>
<?php } ?>


<?php foreach($payableProducts as $product) { ?>
    <script>        
        var product = {
            'id': parseInt('<?= $product['id'] ?>'),
            'price': parseFloat('<?= $product['price'] ?>'),
            'period': '<?= $product['period'] ?>',
            'month': monthNumbersByName['<?= $product['month'] ?>'],
            'name': "<?= ($product['period'] === '' ? '' : ($product['period'] . ':')) . $product['name'] . ' ' . $product['month'] ?>",
            'real_name': '<?= $product['name'] ?>',
            'help': '<?= $product['help'] ?>',
            'simple': parseInt('<?= $product['simple'] ?>'),
            'idx': i
        }

        if(product.real_name.includes('FOC-'))
            product.real_name = 'FOC'

        if(product.period === '')
            product.period = undefined

        i++
        productList.push(product)

        if(product.name.includes('FOC') === false && youngestPayableMonths[product.period] === undefined)
            youngestPayableMonths[product.period] = parseInt(product.month)
        
    </script>
<?php } ?>

<?php foreach($accountStates as $period => $monthData) { ?>
    <script>
        accountStates['<?= $period ?>'] = {}
    </script>
    <?php foreach($monthData as $month => $state) { ?>
        <script>
            var state = {
                'paid': parseInt('<?= $state['paid'] ?>'),
                'debt': parseInt('<?= $state['debt'] ?>'),
                'debt_paid': parseInt('<?= $state['debt_paid'] ?>'),
                'partial': parseInt('<?= $state['partial'] ?>'),
                'acquitted': parseInt('<?= $state['acquitted'] ?>')
            }

            accountStates['<?= $period ?>']['<?= $month ?>'] = state
        </script>
    <?php } ?>
<?php } ?>


<?php foreach($focDebt as $period => $debtData) { ?>
    <script>
        focDebt['<?= $period ?>'] = []
    </script>
    <?php foreach($debtData as $signature => $to_pay) { ?>
        <script>
            var state = { '<?= $signature ?>': parseFloat('<?= $to_pay ?>') }

            focDebt['<?= $period ?>'].push(state)
        </script>
    <?php } ?>
<?php } ?>


<?php foreach($mobile_payments as $mobile_payment) { ?>
    <script>
        var mobile_payment = {
            'id': '<?= $mobile_payment['id'] ?>',
            'phone': '<?= $mobile_payment['phone'] ?>',
            'document': '<?= $mobile_payment['document_letter'] . $mobile_payment['document_number'] ?>',
            'bank': '<?= $mobile_payment['bank'] ?>',
        }
        mobile_payments.push(mobile_payment)
    </script>
<?php } ?>

<?php foreach($transfers as $transfer) { ?>
    <script>
        var transfer = {
            'id': '<?= $transfer['id'] ?>',
            'account_number': '<?= $transfer['account_number'] ?>',
            'document': '<?= $transfer['document_letter'] . $transfer['document_number'] ?>',
            'bank': '<?= $transfer['bank'] ?>',
        }
        transfers.push(transfer)
    </script>
<?php } ?>

<script>
    paymentMethods = {
        'mobile_payment': mobile_payments,
        'transfer': transfers
    }
</script>