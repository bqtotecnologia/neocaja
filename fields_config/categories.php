<?php

$categoryFields = [
    [
        'name' => 'name',
        'id' => 'name',
        'display' => 'Nombre',
        'placeholder' => 'Nombre de la categoría',
        'type' => 'text',
        'size' => 8,
        'max' => 255,
        'min' => 3,
        'required' => true,
        'suspicious' => true,
        'value' => $edit ? $target_category['name'] : ''
    ],
];

if($edit && $form){
    $id_field = [
        'name' => 'id',
        'value' => $target_category['id']
    ];
    array_push($categoryFields, $id_field);
}