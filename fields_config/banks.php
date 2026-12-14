<?php

$bankFields = [
    [
        'name' => 'bank',
        'id' => 'bank',
        'display' => 'Banco',
        'placeholder' => '',
        'type' => 'select',
        'size' => 12,
        'required' => true,
        'suspicious' => true,
        'value' => $edit && $form ? $target_bank['bank_id'] : '',
        'elements' => $form ? $display_banks : []
    ],
    [
        'name' => 'account_number',
        'id' => 'account_number',
        'display' => 'Número de cuenta',
        'placeholder' => 'Número de cuenta',
        'type' => 'text',
        'size' => 6,
        'max' => 20,
        'min' => 20,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_bank['account_number'] : ''
    ],
    [
        'name' => 'active',
        'id' => 'active',
        'display' => 'Activo',
        'placeholder' => '',
        'type' => 'checkbox',
        'size' => 4,
        'required' => false,
        'suspicious' => true,
        'value' => $edit ? [$target_bank['active']] : ['1'],
        'elements' => [['display' => 'Activo', 'value' => '1']]
    ],
];

if($edit && $form){
    $id_field = [
        'name' => 'id',
        'value' => $target_bank['id']
    ];
    array_push($bankFields, $id_field);
}