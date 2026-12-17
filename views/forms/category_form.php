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
    if($target_category === false)
        $error = 'Categoría no encontrado';
    else{
        $products = $product_model->GetProductsOfCategory($id);
        $deletable = count($products) === 0;
    }
}

if($error !== ''){
    header("Location: $base_url/views/tables/search_category.php?error=$error");
    exit;
}

if($edit){
    if(strpos($target_category['name'], 'Mensualidad') !== false)
        $deletable = false;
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

    <?php if($edit) { ?>
        <?php if($deletable) { ?>
            <div class="row col-12 m-0 p-0 justify-content-center my-4">
                <form class="confirm-form" method="POST" action="../../controllers/delete_category.php">
                    <input type="hidden" name="id" value="<?= $target_category['id'] ?>">
                    <button class="btn btn-danger">
                        Borrar categoría
                    </button>
                </form>
            </div>
        <?php } ?>
    <?php } ?>
</div>

<?php include_once '../common/footer.php'; ?>