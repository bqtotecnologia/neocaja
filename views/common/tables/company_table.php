<table class="table table-striped col-12 datatable-date-4">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="align-middle text-center">Nº</th>
            <th class="align-middle text-center">Nombre</th>
            <th class="align-middle text-center">Rif</th>
            <th class="align-middle text-center">Dirección</th>
            <th class="align-middle text-center">Fecha de creación</th>
            <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                <th class="align-middle text-center">Acción</th>
            <?php } ?>
        </tr>
    </thead>

    <tbody>
        <?php
        $count = 1;
        ?>
        <?php foreach($companies as $company) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $company['name'] ?></td>
                <td class="align-middle text-center"><?= $company['rif_letter'] . '-' . $company['rif_number'] ?></td>
                <td class="align-middle text-center"><?= $company['address'] ?></td>
                <td class="align-middle text-center"><?= $company['created_at'] ?></td>
                <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                    <td class="align-middle">
                        <div class="d-flex justify-content-around align-items-center">
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/company_form.php?id=<?= $company['id'] ?>" class="btn btn-success" title="Editar">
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