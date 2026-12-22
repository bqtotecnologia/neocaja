<table class="table table-striped col-12 datatable-date-5">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="align-middle text-center">Nº</th>
            <th class="align-middle text-center">Banco</th>
            <th class="align-middle text-center">Número de cuenta</th>
            <th class="align-middle text-center">Rif/Cédula</th>
            <th class="align-middle text-center">Teléfono</th>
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
        <?php foreach($transfers as $transfer) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $transfer['bank'] ?></td>
                <td class="align-middle text-center"><?= $transfer['account_number'] ?></td>
                <td class="align-middle text-center"><?= $transfer['document_letter'] . '-' . $transfer['document_number'] ?></td>
                <td class="align-middle text-center"><?= $transfer['phone_prefix'] . '-' . $transfer['phone'] ?></td>
                <td class="align-middle text-center"><?= $transfer['created_at'] ?></td>
                <td class="align-middle text-center fw-bold text-<?= intval($transfer['active']) === 1 ? 'success' : 'danger' ?>">
                    <?= intval($transfer['active']) === 1 ? 'Sí' : 'No' ?>
                </td>
                <?php if($_SESSION['neocaja_rol'] !== 'SENIAT') { ?>
                    <td class="align-middle">
                        <div class="d-flex justify-content-around align-items-center">
                            <div class="col px-1 text-center">
                                <a href="<?= $base_url ?>/views/forms/transfer_form.php?id=<?= $transfer['id'] ?>" class="btn btn-success" title="Editar">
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