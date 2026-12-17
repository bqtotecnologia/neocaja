<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

include_once '../models/product_model.php';
$product_model = new ProductModel();

$error = '';
$target_category = false;

$id = Validator::ValidateRecievedId('id', 'POST');
if(is_string($id))
    $error = $id;

if($error === ''){
    $target_category = $product_model->GetCategoryById($id);
    if($target_product === false)
        $error = 'Categoría no encontrada';
}

if($error === ''){
    $products = $product_model->GetProductsOfCategory($id);
    if(count($products) > 0){
        $error = 'La categoría no se puede borrar porque los siguientes productos pertenecen a dicha categoría: ';
        foreach($products as $pr){
            $error .= $pr['name'] . ', ';
        }

        $error = trim($error, ', ');
    }else{
        if(
            strpos($target_category['name'], 'Mensualidad') !== false ||
            strpos($target_category['name'], 'FOC') !== false
        )
            $error = 'Las categorías de Mensualidad y FOC no pueden ser borradas';
    }

}

if($error === ''){
    $deleted = $product_model->DeleteCategory($target_category['id']);
    if($deleted === false)
        $error = 'Hubo un error al intentar borrar la categoría';
}

if($error === ''){
    $binnacle = "Borró la categoría de producto " . $target_category['name'];
    $product_model->CreateBinnacle($_SESSION['neocaja_id'], $binnacle);
    header("Location: ../views/tables/search_category.php?message=Categoría borrada exitosamente");
}
else{
    if($target_category === false)
        header("Location: ../views/tables/search_category.php?error=$error");
    else
        header("Location: ../views/forms/category_form.php?error=$error&id=" . $target_category['id']);
}
exit;