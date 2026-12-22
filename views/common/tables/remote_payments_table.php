<?php // Se requiere la variable $periodDict sacada de $siacad->GetperiodsAsDict(false) ?>
<table class="table table-striped col-12 datatable-date-5-datetime-8">
    <thead class="bg-theme text-white fw-bold h6">
        <tr>
            <th class="align-middle text-center">Nº</th>
            <th class="align-middle text-center">Cédula</th>
            <th class="align-middle text-center">Nombre</th>
            <th class="align-middle text-center">Periodo</th>
            <th class="align-middle text-center">Referencia</th>
            <th class="align-middle text-center">Fecha del pago</th>
            <th class="align-middle text-center">Método de pago</th>
            <th class="align-middle text-center">Monto (Bs.)</th>
            <th class="align-middle text-center">Fecha de registro</th>
            <th class="align-middle text-center">Estado</th>
            <th class="align-middle text-center">Ver</th>
        </tr>
    </thead>

    <tbody>
        <?php
        $count = 1;
        ?>
        <?php foreach($payments as $payment) {  ?>
            <tr class="h6">
                <td class="align-middle text-center"><?php echo $count; $count++; ?></td>
                <td class="align-middle text-center"><?= $payment['account_cedula_letter'] . '-' . $payment['account_cedula'] ?></td>
                <td class="align-middle text-center"><?= $payment['fullname'] ?></td>
                <td class="align-middle text-center"><?= $periodDict[$payment['period']]['nombreperiodo'] ?></td>
                <td class="align-middle text-center">Ref-<?= $payment['ref'] ?></td>
                <td class="align-middle text-center"><?= date('Y-m-d', strtotime($payment['created_at'])) ?></td>
                <td class="align-middle text-center">
                    <?php
                     if($payment['payment_method_type'] === 'mobile_payment')
                        echo 'Pago móvil';
                    else if($payment['payment_method_type'] === 'transfer')
                        echo 'Transferencia';
                     ?>
                     <?=  $payment['bank_name'] ?>
                </td>
                <td class="align-middle text-center"><?= GetPrettyCiphers($payment['bs_price']) ?></td>
                <td class="align-middle text-center"><?= $payment['created_at'] ?></td>
                <td class="align-middle text-center fw-bold  text-<?= $payment['invoice_state'] === 'Activa' ? 'success' : 'danger' ?>">
                    <?= $payment['invoice_state'] ?>
                </td>
                <td class="align-middle">
                    <div class="d-flex justify-content-around align-items-center">
                        <div class="col px-1 text-center">
                            <?php 
                                if(in_array($_SESSION['neocaja_rol'], ['Cajero', 'Super'])) {
                                    $url = $base_url . '/views/forms/update_remote_payment.php'; 
                                }  
                                else{
                                    $url = $base_url . '/views/detailers/remote_payment_details.php'; 
                                }
                            ?>
                            <a href="<?= $url ?>?id=<?= $payment['id'] ?>" class="btn btn-success" title="Ver">
                                <i class="fa fa-search"></i>
                            </a>
                        </div>

                        <div class="col px-1 text-center">
                            <button class="btn btn-info" title="Ver comprobante de pago" onclick="ZoomInImage('<?= $base_url ?>/images/payment_captures/<?= $payment['capture'] ?>')">
                                <i class="fa fa-image"></i>
                            </button>
                        </div>
                    </div>
                </td>
            </tr>
        <?php } ?>
    </tbody>
</table>