<?php
$admitted_user_types = ['Cajero', 'Super', 'Administrador'];
include_once '../../utils/validate_user_type.php';

$edit = isset($_GET['id']);
$form = true;
$error = '';

if($edit){
    include_once '../../utils/Validator.php';
    $id = Validator::ValidateRecievedId();

    if(is_string($id))
        $error = $id;
}

if($error === ''){
    include_once '../../models/product_model.php';
    $product_model = new ProductModel();

    if($edit){
        $target_product = $product_model->GetProduct($id);
        if($target_product === false)
            $error = 'Producto no encontrado';
        else
            $deletable = $product_model->ProductIsDeletable($id);
    }
}

if($error !== ''){
    header("Location: $base_url/views/tables/search_product.php?error=$error");
    exit;
}

$categories = $product_model->GetCategories();
$display_categories = [];

foreach($categories as $category){
    $to_add = [
        'value' => $category['id'],
        'display' => $category['name']
    ];

    array_push($display_categories, $to_add);
}

if($edit){
    if(
        strpos($target_product['name'], 'Mensualidad') !== false
        ||
        strpos($target_product['name'], 'FOC') !== false
        )
            $deletable = false;
}

include_once '../common/header.php';
include_once '../../utils/FormBuilder.php';
include_once '../../fields_config/products.php';


$formBuilder = new FormBuilder(
    '../../controllers/handle_product.php',    
    'POST',
    ($edit ? 'Editar' : 'Registrar nuevo') . ' producto',
    ($edit ? 'Editar' : 'Registrar'),
    '',
    $productFields
);

?>

<div class="row justify-content-center">
    <div class="col-12 row justify-content-center x_panel">
        <?php $btn_url = '../tables/search_product.php'; include_once '../layouts/backButton.php'; ?>
    </div>
    
    <div class="col-12 justify-content-center px-5 mt-4">            
        <?php $formBuilder->DrawForm(); ?>
    </div>

    <?php if($edit) { ?>
        <?php if($deletable) { ?>
            <div class="row col-12 m-0 p-0 justify-content-center my-4">
                <form class="confirm-form" method="POST" action="../../controllers/delete_product.php">
                    <input type="hidden" name="id" value="<?= $target_product['id'] ?>">
                    <button class="btn btn-danger">
                        Borrar producto
                    </button>
                </form>
            </div>
        <?php } ?>
    <?php } ?>
</div>


<script>
    const nameInput = document.getElementById('name')
    if(nameInput.value !== ''){
        if(nameInput.value.includes('Mensualidad') || nameInput.value === 'FOC')
            nameInput.readOnly = true
    }
</script>

<?php include_once '../common/footer.php'; ?>