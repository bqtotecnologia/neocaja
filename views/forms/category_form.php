<?php
$admitted_user_types = ['Super', 'Cajero', 'Administrador'];
include_once '../../utils/validate_user_type.php';

$edit = isset($_GET['id']);
$form = true;
$error = '';

if($edit){
    include_once '../../utils/Validator.php';
    $id = Validator::ValidateRecievedId();

    if(is_string($id)){
        $error = $id;
    }  
}

if($error === '' && $edit){
    include_once '../../models/product_model.php';
    $product_model = new ProductModel();
    $target_category = $product_model->GetCategoryById($id);
    if($target_category === false){
        $error = 'Categoría no encontrado';
    }
}

if($error !== ''){
    header("Location: $base_url/views/tables/search_category.php?error=$error");
    exit;
}

include_once '../common/header.php';
include_once '../../fields_config/categories.php';
include_once '../../utils/FormBuilder.php';

$formBuilder = new FormBuilder(
    '../../controllers/handle_category.php',    
    'POST',
    ($edit ? 'Editar' : 'Registrar nueva') . ' categoría de producto',
    ($edit ? 'Editar' : 'Registrar'),
    '',
    $categoryFields
);

?>

<div class="row justify-content-center">
    <div class="col-12 row justify-content-center x_panel">
        <?php $btn_url = '../tables/search_category.php'; include_once '../layouts/backButton.php'; ?>
    </div>
    
    <div class="col-12 justify-content-center px-5 mt-4">            
        <?php $formBuilder->DrawForm(); ?>
    </div>
</div>

<?php include_once '../common/footer.php'; ?>