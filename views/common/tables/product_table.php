<table class="table table-striped col-12 datatable-date-4-5">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="align-middle text-center">Nº</th>
            <th class="align-middle text-center">Nombre</th>
            <th class="align-middle text-center">Categoría</th>
            <th class="align-middle text-center">Precio($)</th>
            <th class="align-middle text-center">Fecha de creación</th>
            <th class="align-middle text-center">Fecha del precio</th>
            <th class="align-middle text-center">Activo</th>
            <th class="align-middle text-center">Acción</th>
        </tr>
    </thead>

    <tbody>
        <?php
        $count = 1;
        ?>
        <?php foreach($products as $product) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $product['name'] ?></td>
                <td class="align-middle text-center"><?= $product['category'] ?></td>
                <td class="align-middle text-center"><?= $product['price'] ?></td>
                <td class="align-middle text-center"><?= $product['product_created_at'] ?></td>
                <td class="align-middle text-center"><?= $product['price_created_at'] ?></td>
                <td class="align-middle text-center fw-bold text-<?= $product['active'] ? 'success' : 'danger' ?>">
                    <?= $product['active'] ? 'Sí' : 'No' ?>
                </td>
                <td class="align-middle">
                    <div class="d-flex justify-content-around align-items-center">
                        <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/product_form.php?id=<?= $product['id'] ?>" class="btn btn-success" title="Editar">
                                    <i class="fa fa-pencil"></i>
                                </a>
                            </div>
                        <?php } ?>

                        <div class="col px-1 text-center">
                            <a href="<?= $base_url ?>/views/tables/product_history.php?id=<?= $product['id'] ?>" class="btn btn-info" title="Ver historial de precios">
                                <i class="fa fa-list"></i>
                            </a>
                        </div>                        
                    </div>
                </td>
            </tr>
        <?php } ?>
    </tbody>
</table>