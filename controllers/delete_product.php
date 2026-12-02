<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../utils/validate_user_type.php';
include_once '../utils/Validator.php';

include_once '../models/product_model.php';
$product_model = new ProductModel();

$error = '';
$target_product = false;

$id = Validator::ValidateRecievedId('id', 'POST');
if(is_string($id))
    $error = $id;

if($error === ''){
    $target_product = $product_model->GetProduct($id);
    if($target_product === false)
        $error = 'Producto no encontrado';
}

if($error === ''){
    if($product_model->ProductIsDeletable($id) === false)
        $error = 'El producto que está intentando borrar ya está presente en una o más facturas, por lo tanto, no se puede borrar';

    if(
        strpos($target_product['name'], 'Mensualidad') !== false ||
        strpos($target_product['name'], 'FOC') !== false
    )
        $error = 'El producto está relacionado con las mensualidades o el FOC, por lo tanto, no se puede norrar';
}

if($error === ''){
    $deleted = $product_model->DeleteProduct($target_product['id']);
    if($deleted === false)
        $error = 'Hubo un error al intentar borrar el producto';
}

if($error === ''){
    $binnacle = "Borró el producto " . $target_product['name'];
    $product_model->CreateBinnacle($_SESSION['neocaja_id'], $binnacle);
    header("Location: ../views/tables/search_product.php?message=Producto borrado exitosamente");
}
else{
    if($target_product === false)
        header("Location: ../views/tables/search_product.php?error=$error");
    else
        header("Location: ../views/forms/product_form.php?error=$error&id=" . $target_product['id']);
}
exit;