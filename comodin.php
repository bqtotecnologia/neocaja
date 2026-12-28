<?php

include_once 'models/invoice_model.php';
include_once 'models/account_model.php';

$invoice_model = new InvoiceModel();
$account_model = new AccountModel();

$target_account = $account_model->GetAccount(35);

$intents = [
    '3-2026' => [
        'months' =>[
            'Diciembre' => ['paid' => 1, 'debt' => 1, 'partial' => 0, 'remaining' => 0]
        ],
        'foc'=> 0
    ]
];

$result = $invoice_model->ValidateInvoiceAttempt($intents, $target_account);
var_dump($result);