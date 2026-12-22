<table class="table table-striped col-12 datatable-date-3">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="align-middle text-center">Nº</th>
            <th class="align-middle text-center">Nombre</th>
            <th class="align-middle text-center">Tasa más reciente</th>
            <th class="align-middle text-center">Fecha de la tasa</th>
            <th class="align-middle text-center">Activo</th>
            <th class="align-middle text-center">Acción</th>
        </tr>
    </thead>

    <tbody>
        <?php
        $count = 1;
        ?>
        <?php foreach($coins as $coin) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $coin['name'] ?></td>
                <td class="align-middle text-center"><?= $coin['price'] ?></td>
                <td class="align-middle text-center"><?= $coin['price_created_at'] ?></td>
                <td class="align-middle text-center fw-bold text-<?= $coin['active'] ? 'success' : 'danger' ?>">
                    <?= $coin['active'] ? 'Sí' : 'No' ?>
                </td>
                <td class="align-middle">
                    <div class="d-flex justify-content-around align-items-center">
                        <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/coin_form.php?id=<?= $coin['id'] ?>" class="btn btn-success" title="Editar">
                                    <i class="fa fa-pencil"></i>
                                </a>
                            </div>
                            
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/update_coin_price.php?id=<?= $coin['id'] ?>" class="btn btn-warning" title="Cambiar tasa manualmente">
                                    <i class="fa fa-refresh"></i>
                                </a>
                            </div>  
                        <?php } ?>


                        <div class="col px-1 text-center">
                            <a href="<?= $base_url ?>/views/tables/coin_history.php?id=<?= $coin['id'] ?>" class="btn btn-info" title="Ver historial de tasas">
                                <i class="fa fa-list"></i>
                            </a>
                        </div>               
                    </div>
                </td>
            </tr>
        <?php } ?>
    </tbody>
</table>