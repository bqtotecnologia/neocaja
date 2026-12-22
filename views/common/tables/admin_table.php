<table class="table table-striped col-12 datatable-date-3">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="text-center" style="padding-right:15px !important;">Nº</th>
            <th class="align-middle text-center">Cédula</th>
            <th class="align-middle text-center">Nombre</th>
            <th class="align-middle text-center">Fecha de creación</th>
            <th class="align-middle text-center">Activo</th>
            <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                <th class="align-middle text-center">Acción</th>
            <?php } ?>
        </tr>
    </thead>

    <tbody>
        <?php
        $count = 1;
        ?>
        <?php foreach($admins as $admin) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $admin['cedula'] ?></td>
                <td class="align-middle text-center"><?= $admin['name'] ?></td>
                <td class="align-middle text-center"><?= $admin['created_at'] ?></td>
                <td class="align-middle text-center fw-bold text-<?= $admin['active'] ? 'success' : 'danger' ?>">
                    <?= $admin['active'] ? 'Sí' : 'No' ?>          
                </td>
                <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                    <td class="align-middle">
                        <div class="d-flex justify-content-around align-items-center">
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/admin_form.php?id=<?= $admin['admin_id'] ?>" class="btn btn-success" title="Editar">
                                    <i class="fa fa-pencil"></i>
                                </a>
                            </div>
                        </div>
                    </td>
                <?php } ?>
            </tr>
        <?php } ?>
    </tbody>
</table>