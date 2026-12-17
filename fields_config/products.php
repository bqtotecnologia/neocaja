<?php

$productFields = [
    [
        'name' => 'name',
        'id' => 'name',
        'display' => 'Nombre',
        'placeholder' => 'Nombre del producto',
        'type' => 'text',
        'size' => 8,
        'max' => 255,
        'min' => 1,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_product['name'] : ''
    ],
    [
        'name' => 'help',
        'id' => 'help',
        'display' => 'Descripción',
        'placeholder' => 'Descripción del producto',
        'type' => 'textarea',
        'size' => 8,
        'max' => 255,
        'min' => 1,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_product['help'] : ''
    ],
    [
        'name' => 'category',
        'id' => 'category',
        'display' => 'Categoría',
        'placeholder' => '',
        'type' => 'select',
        'size' => 8,
        'required' => true,
        'suspicious' => true,
        'value' => $edit && $form ? $target_product['category_id'] : '',
        'elements' => $form ? $display_categories : []
    ],
    [
        'name' => 'price',
        'id' => 'price',
        'display' => 'Precio',
        'placeholder' => 'Precio ($)',
        'type' => 'decimal',
        'size' => 4,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_product['price'] : ''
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
        'value' => $edit ? [$target_product['active']] : ['1'],
        'elements' => [['display' => 'Activo','value' => '1']]
    ],
];

if($edit && $form){
    $id_field = [
        'name' => 'id',
        'value' => $target_product['id']
    ];
    array_push($productFields, $id_field);
}