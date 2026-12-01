<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

$error = '';
$target_category = false;

if(empty($_POST)){
    $error = 'POST vacío';
}

$edit = isset($_POST['id']);

if($error === '' && $edit){
    $id = Validator::ValidateRecievedId('id', 'POST');
    if(is_string($id))
        $error = $id;
}

if($error === ''){
    include_once '../models/product_model.php';
    $product_model = new ProductModel();

    if($edit){
        $target_category = $product_model->GetCategoryById($id);
        if($target_category === false)
            $error = 'Categoría no encontrada';
    }
}

if($error === ''){
    include_once '../fields_config/categories.php';
    $cleanData = Validator::ValidatePOSTFields($categoryFields);
    if(is_string($cleanData))
        $error = $cleanData;
}

if($error === ''){
    $exists = $product_model->GetCategoryByName($cleanData['name']);
    if($exists !== false){
        if($edit){
            if(intval($exists['id']) !== intval($id))
                $error = 'El nombre ingresado ya está registrado';
        }else
            $error = 'El nombre ingresado ya está registrado';
    }
}  

// Creating / updating the category
if($error === ''){    
    if($edit){
        $updated = $product_model->UpdateCategory($target_category['id'], $cleanData);
        if($updated === false)
            $error = 'Hubo un error al intentar actualizar la categoría';
    }
    else{
        $created = $product_model->CreateCategory($cleanData);
        if($created === false)
            $error = 'Hubo un error al intentar registrar la categoría';
    }
}

// Managing feedback message and binnacle
if($error === ''){
    if($edit){        
        $message = 'Categoría actualizado correctamente';

        $nameChanged = $cleanData['name'] !== $target_category['name'];

        $action = 'Actualizó la categoría ' . $target_category['name'];
        if($nameChanged)
            $action .= '. Al nombre ' . $cleanData['name'];
    }
    else{
        $created = $product_model->GetCategoryByName($cleanData['name']);
        $message = 'Categoría registrada correctamente';
        $action = 'Creo la categoría ' . $cleanData['name'];
    }
    $product_model->CreateBinnacle($_SESSION['neocaja_id'], $action);
}

if($error === ''){    
    if($edit)
        header("Location: $base_url/views/forms/category_form.php?message=$message&id=" . $cleanData['id']);
    else
        header("Location: $base_url/views/forms/category_form.php?message=$message&id=" . $created['id']);
}
else{
    if($edit){
        if($target_category === false)
            header("Location: $base_url/views/tables/search_category.php?error=$error");
        else
            header("Location: $base_url/views/forms/category_form.php?error=$error&id=" . $target_category['id']);
    }
    else
        header("Location: $base_url/views/forms/category_form.php?error=$error");
}

exit;