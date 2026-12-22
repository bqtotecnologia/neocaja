<table class="table table-striped col-12 datatable-date-4">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="text-center" style="padding-right:15px !important;">Nº</th>
            <th class="align-middle text-center">Banco</th>
            <th class="align-middle text-center">Código</th>
            <th class="align-middle text-center">Número de cuenta</th>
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
        <?php foreach($banks as $bank) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $bank['name'] ?></td>
                <td class="align-middle text-center"><?= $bank['code'] ?></td>
                <td class="align-middle text-center"><?= $bank['account_number'] ?></td>
                <td class="align-middle text-center"><?= $bank['created_at'] ?></td>
                <td class="align-middle text-center fw-bold text-<?= $bank['active'] ? 'success' : 'danger' ?>">
                    <?= $bank['active'] ? 'Sí' : 'No' ?>
                </td>
                <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                    <td class="align-middle">
                        <div class="d-flex justify-content-around align-items-center">
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/bank_form.php?id=<?= $bank['id'] ?>" class="btn btn-success" title="Editar">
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