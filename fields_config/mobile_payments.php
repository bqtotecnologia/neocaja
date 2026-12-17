<?php

$mobilePaymentFields = [
    [
        'name' => 'bank',
        'id' => 'bank',
        'display' => 'Banco',
        'placeholder' => '',
        'type' => 'select',
        'min' => 1,
        'max' => 11,
        'size' => 12,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_mobile_payment['iujo_bank'] : '',
        'elements' => $display_banks ?? ''
    ],
    [
        'name' => 'phone_prefix',
        'id' => 'phone_prefix',
        'display' => 'Prefijo de teléfono',
        'placeholder' => '',
        'type' => 'select',
        'min' => 4,
        'max' => 4,
        'size' => 4,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_mobile_payment['phone_prefix'] : '',
        'elements' => $display_phone_prefix ?? ''
    ],
    [
        'name' => 'phone',
        'id' => 'phone',
        'display' => 'Teléfono',
        'placeholder' => '',
        'type' => 'text',
        'size' => 8,
        'max' => 7,
        'min' => 7,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_mobile_payment['phone'] : ''
    ],
    [
        'name' => 'document_letter',
        'id' => 'document_letter',
        'display' => 'Letra de documento',
        'placeholder' => '',
        'type' => 'select',
        'min' => 1,
        'max' => 1,
        'size' => 3,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_mobile_payment['document_letter'] : 'V',
        'elements' => $display_document_letter ?? ''
    ],
    [
        'name' => 'document_number',
        'id' => 'document_number',
        'display' => 'Documento',
        'placeholder' => 'Número de Rif/Cédula',
        'type' => 'text',
        'min' => 7,
        'max' => 45,
        'size' => 5,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_mobile_payment['document_number'] : '',
    ],
    [
        'name' => 'require_bank',
        'id' => 'require_bank',
        'display' => 'Requiere el banco para conciliar',
        'placeholder' => '',
        'type' => 'checkbox',
        'size' => 4,
        'required' => false,
        'suspicious' => true,
        'value' => $edit ? [$target_mobile_payment['require_bank']] : ['1'],
        'elements' => [['display' => 'Sí','value' => '1']]
    ],
    [
        'name' => 'require_ref',
        'id' => 'require_ref',
        'display' => 'Requiere la referencia para conciliar',
        'placeholder' => '',
        'type' => 'checkbox',
        'size' => 4,
        'required' => false,
        'suspicious' => true,
        'value' => $edit ? [$target_mobile_payment['require_ref']] : ['1'],
        'elements' => [['display' => 'Sí','value' => '1']]
    ],
    [
        'name' => 'require_date',
        'id' => 'require_date',
        'display' => 'Requiere la fecha para conciliar',
        'placeholder' => '',
        'type' => 'checkbox',
        'size' => 4,
        'required' => false,
        'suspicious' => true,
        'value' => $edit ? [$target_mobile_payment['require_date']] : ['1'],
        'elements' => [['display' => 'Sí','value' => '1']]
    ],
    [
        'name' => 'require_price',
        'id' => 'require_price',
        'display' => 'Requiere el monto para conciliar',
        'placeholder' => '',
        'type' => 'checkbox',
        'size' => 4,
        'required' => false,
        'suspicious' => true,
        'value' => $edit ? [$target_mobile_payment['require_price']] : ['1'],
        'elements' => [['display' => 'Sí','value' => '1']]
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
        'value' => $edit ? [$target_mobile_payment['active']] : ['1'],
        'elements' => [['display' => 'Activo','value' => '1']]
    ],
];

if($edit && $form){
    $id_field = [
        'name' => 'id',
        'value' => $target_mobile_payment['id']
    ];
    array_push($mobilePaymentFields, $id_field);
}