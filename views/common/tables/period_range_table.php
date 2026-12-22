<table class="table table-striped col-12 generic-datatable">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="text-center" style="padding-right:15px !important;">Nº</th>
            <th class="align-middle text-center">Nombre</th>
            <th class="align-middle text-center">Desde</th>
            <th class="align-middle text-center">Hasta</th>
            <th class="align-middle text-center">Nuevo ingreso paga el mes anterior</th>
            <th class="align-middle text-center">Acción</th>
        </tr>
    </thead>

    <tbody>
        <?php
        $count = 1;
        ?>
        <?php foreach($period_ranges as $period_range) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $periods[$period_range['period']]['nombreperiodo'] ?></td>
                <td class="align-middle text-center"><?= $month_translate[$period_range['start_month']] ?></td>
                <td class="align-middle text-center"><?= $month_translate[$period_range['end_month']] ?></td>       
                <td class="align-middle text-center fw-bold text-<?= intval($period_range['first_semester_extra_month']) === 1 ? 'success' : 'danger' ?>">
                    <?= intval($period_range['first_semester_extra_month']) === 1 ? 'SÍ' : 'NO' ?>
                </td>
                <td class="align-middle">
                    <div class="d-flex justify-content-around align-items-center">
                        <div class="col px-1 text-center">
                            <a href="<?= $base_url ?>/views/forms/period_range_form.php?id=<?= $period_range['id'] ?>" class="btn btn-success" title="Editar">
                                <i class="fa fa-pencil"></i>
                            </a>
                        </div>                      
                    </div>
                </td>
            </tr>
        <?php } ?>
    </tbody>
</table>