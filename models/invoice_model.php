<?php

include_once 'SQL_model.php';

class InvoiceModel extends SQLModel
{    
    public $SINGLE_SELECT_TEMPLATE = "SELECT 
        invoices.id,
        invoices.control_number,
        invoices.invoice_number,
        invoices.created_at,
        invoices.period,
        invoices.invoice_state,
        invoices.observation,
        invoices.anull_reason,
        invoices.rate_date,
        CONCAT(accounts.names, ' ', accounts.surnames) as account_fullname,
        accounts.cedula,
        accounts.id as account_id,
        remote_payments.id as remote_payment_id
        FROM
        invoices
        INNER JOIN account_history ON account_history.id = invoices.account 
        INNER JOIN accounts ON accounts.id = account_history.account 
        LEFT JOIN remote_payments ON remote_payments.invoice = invoices.id
    ";

    public $CREDIT_NOTE_INVOICE_TEMPLATE = "SELECT
        invoices.id as invoice_id,
        invoices.control_number as invoice_control_number,
        invoices.invoice_number,
        invoices.created_at as invoice_created_at,
        invoices.period,
        invoices.invoice_state,
        invoices.observation as invoice_observation,
        invoices.rate_date,
        CONCAT(accounts.names, ' ', accounts.surnames) as account_fullname,
        accounts.cedula,
        accounts.id as account_id,
        credit_notes.id,
        credit_notes.reason as credit_note_reason,
        credit_notes.credit_note_number,
        credit_notes.control_number as credit_note_control_number,
        credit_notes.created_at
        FROM
        invoices
        INNER JOIN account_history ON account_history.id = invoices.account 
        INNER JOIN accounts ON accounts.id = account_history.account 
        INNER JOIN credit_notes ON credit_notes.invoice = invoices.id
    ";

    public function CreateInvoice(array $data, string $period_id){
        $invoice_number = $data['invoice_number'];
        $control_number = $data['control_number'];
        $rate_date = $data['rate-date']->format('Y-m-d');
        $account = $data['account'];
        $observation = $data['observation'];

        $sql = "INSERT INTO invoices
        (
        invoice_number,
        control_number,
        rate_date,
        account,
        observation,
        period
        )
        VALUES
        (
        $invoice_number,
        $control_number,
        '$rate_date',
        $account,
        $observation,
        $period_id
        )";
        
        $created = parent::DoQuery($sql);
        if($created === true)
            $result = $this->GetInvoiceByControlNumber($control_number);
        else
            $result = false;

        return $result;
    }

    public function AddConceptToInvoice(array $concepts, string $invoice_id){
        $sql = "INSERT INTO concepts
        (
        product,
        price,
        invoice,
        month,
        period
        )
        VALUES ";

        foreach($concepts as $concept){
            $product_history = $concept['history_id'];
            $price = $concept['price'];
            $month = $concept['month'];
            $period = $concept['period'];
    
            $sql .= "($product_history, $price, $invoice_id, $month, $period), ";
        }

        $sql = trim($sql, ', ');
        return parent::DoQuery($sql);
    }

    public function AddPaymentMethodToInvoice(array $payment_methods, string $invoice_id){
        $sql = "INSERT INTO invoice_payment_method
            (
            invoice,
            type,
            price,
            coin,
            bank,
            sale_point,
            document_number,
            igtf
            )
            VALUES ";

        foreach($payment_methods as $payment_method){
            $method = $payment_method['method'];
            $coin = $payment_method['coin'];
            $salepoint = $payment_method['salepoint'];
            $document_number = $payment_method['document_number'];
            $bank = $payment_method['bank'];
            $price = $payment_method['price'];
            $igtf = $payment_method['igtf'];

            $sql .= "($invoice_id, $method, $price, $coin, $bank, $salepoint, $document_number, $igtf), ";
        }

        $sql = trim($sql, ', ');
        return parent::DoQuery($sql);
    }

    public function GetAllInvoices(){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " ORDER BY invoices.created_at DESC";
        return parent::GetRows($sql, true);
    }

    public function GetInvoicesOfDate($date){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " WHERE DATE(invoices.created_at) = '$date' ORDER BY invoices.created_at DESC";
        return parent::GetRows($sql, true);
    }

    public function GetInvoice($id){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " WHERE invoices.id = $id";
        return parent::GetRow($sql);        
    }

    public function GetInvoiceByInvoiceNumber($number){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " WHERE invoices.invoice_number = $number";
        return parent::GetRow($sql);
    }

    public function GetInvoiceByControlNumber($number){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " WHERE invoices.control_number = $number";
        return parent::GetRow($sql);
    }

    public function GetInviocesOfState($state){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " 
            WHERE 
            invoices.invoice_state = '$state'
            GROUP BY 
            invoices.id
            ORDER BY
            invoices.created_at DESC";

        return parent::GetRows($sql, true);
    }

    public function GetInviocesOfStateBetweenDates($state, $start_date, $end_date){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " 
            WHERE 
            (
                (invoices.rate_date BETWEEN '$start_date' AND '$end_date')
                OR
                (invoices.created_at BETWEEN '$start_date' AND '$end_date')
            )
            AND
            invoices.invoice_state = '$state'
            GROUP BY 
            invoices.id
            ORDER BY
            invoices.created_at DESC";

        return parent::GetRows($sql, true);
    }

    /**
     * Retorna los últimos números de control y de factura
     */
    public function GetLatestInvoiceNumbers(){        
        $sql = "SELECT 
            value as invoice_number
            FROM
            global_vars
            INNER JOIN global_vars_history ON (global_vars_history.global_var = global_vars.id AND global_vars_history.current = 1)
            WHERE
            global_vars.name = 'Numero de factura'";
        
        $invoice_number = parent::GetRow($sql);
        if($invoice_number['invoice_number'] === NULL)
            $invoice_number['invoice_number'] = 1;

        $sql = "SELECT 
            value as control_number
            FROM
            global_vars
            INNER JOIN global_vars_history ON (global_vars_history.global_var = global_vars.id AND global_vars_history.current = 1)
            WHERE
            global_vars.name = 'Numero de control'";

        $control_number = parent::GetRow($sql);        

        if($control_number['control_number'] === NULL)
            $control_number['control_number'] = 1;

        $numbers = [
            'invoice_number' => intval($invoice_number['invoice_number']),
            'control_number' => intval($control_number['control_number'])
        ];

        return $numbers;
    }

    public function GetCreditNotes(){
        $sql = $this->CREDIT_NOTE_INVOICE_TEMPLATE . " GROUP BY credit_notes.id ORDER BY credit_notes.created_at DESC";
        return parent::GetRows($sql, true);
    }

    public function GetCreditNote($id){
        $sql = $this->CREDIT_NOTE_INVOICE_TEMPLATE . " WHERE credit_notes.id = $id";
        return parent::GetRow($sql);
    }

    public function GetCreditNoteOfInvoice($id){
        $sql = $this->CREDIT_NOTE_INVOICE_TEMPLATE . " WHERE invoices.id = $id";
        return parent::GetRow($sql);
    }

    public function GetCreditNotesBetweenDates($start_date, $end_date){
        $sql = $this->CREDIT_NOTE_INVOICE_TEMPLATE . " 
            WHERE 
            (invoices.rate_date BETWEEN '$start_date' AND '$end_date')
            OR
            (credit_notes.created_at BETWEEN '$start_date' AND '$end_date')
            GROUP BY 
            credit_notes.id
            ORDER BY
            credit_notes.created_at DESC";

        return parent::GetRows($sql, true);
    }

    public function GetLatestCreditNoteNumbers(){
        $sql = "SELECT 
            value as credit_note_number
            FROM
            global_vars
            INNER JOIN global_vars_history ON (global_vars_history.global_var = global_vars.id AND global_vars_history.current = 1)
            WHERE
            global_vars.name = 'Numero de nota de credito'";
        
        $credit_note_number = parent::GetRow($sql);
        if($credit_note_number['credit_note_number'] === NULL)
            $credit_note_number['credit_note_number'] = 1;

        $sql = "SELECT 
            value as control_number
            FROM
            global_vars
            INNER JOIN global_vars_history ON (global_vars_history.global_var = global_vars.id AND global_vars_history.current = 1)
            WHERE
            global_vars.name = 'Numero de control'";

        $control_number = parent::GetRow($sql);        

        if($control_number['control_number'] === NULL)
            $control_number['control_number'] = 1;

        $numbers = [
            'credit_note_number' => intval($credit_note_number['credit_note_number']),
            'control_number' => intval($control_number['control_number'])
        ];

        return $numbers;
    }

    /**
     * Retorna una lista con los ids de los periodos registrados en las facturas
     */
    public function GetPeriodsOfInvoices(){
        $sql = "SELECT period FROM invoices GROUP BY period";
        $ids = parent::GetRows($sql);

        $result = [];
        foreach($ids as $id){
            array_push($result, $id['period']);
        }

        return $result;
    }

    public function GetInvoicesOfAccountOfPeriod(string $account, string $period){
        $sql = "SELECT 
            inv.id,
            inv.invoice_number,
            inv.control_number,
            inv.created_at,
            CONCAT(accounts.surnames, ' ', accounts.names, ' ') as account_fullname,
            accounts.cedula,
            inv.observation,
            inv.invoice_state,
            inv.rate_date
            FROM
            invoices inv
            INNER JOIN account_history ON account_history.id = inv.account 
            INNER JOIN accounts ON accounts.id = account_history.account 
            WHERE 
            accounts.id = $account AND 
            inv.period = $period AND
            inv.invoice_state = 'Activa'
            GROUP BY
            inv.id
            ORDER BY
            inv.created_at DESC";

        return parent::GetRows($sql, true);
    }

    public function GetInvoicesOfPeriod($id){
        $sql = $this->SINGLE_SELECT_TEMPLATE . " WHERE invoices.period = $id ORDER BY invoices.created_at DESC";
        return parent::GetRows($sql);
    }

    public function GetInvoicesOfAccount($account){
        $sql = $this->SINGLE_SELECT_TEMPLATE . "
            WHERE 
            accounts.id = $account
            GROUP BY
            invoices.id
            ORDER BY
            invoices.created_at DESC";


        return parent::GetRows($sql, true);
    }

    public function GetAvailableInvoicesOfAccount($account){
        $sql = $this->SINGLE_SELECT_TEMPLATE . "
            WHERE 
            accounts.id = $account AND
            invoices.invoice_state = 'Activa'
            GROUP BY
            invoices.id
            ORDER BY
            invoices.created_at DESC";


        return parent::GetRows($sql, true);
    }

    public function GetPaymentMethodsOfInvoice($id){
        $sql = "SELECT
        ipm.price,
        coins.name as coin,
        banks.name as bank,
        payment_method_types.name as payment_method,
        ipm.document_number,
        ipm.igtf,
        sale_points.code as sale_point
        FROM
        invoice_payment_method ipm
        INNER JOIN coin_history ON coin_history.id = ipm.coin
        INNER JOIN coins ON coins.id = coin_history.coin
        INNER JOIN payment_method_types ON payment_method_types.id = ipm.type
        LEFT JOIN iujo_banks ON iujo_banks.id = ipm.bank
        LEFT JOIN banks ON banks.id = iujo_banks.bank
        LEFT JOIN sale_points ON sale_points.id = ipm.sale_point
        WHERE
        ipm.invoice = $id";
        
        return parent::GetRows($sql);
    }

    public function GetConceptsOfInvoice($id){
        $sql = "SELECT
        products.name as product,
        concepts.price,
        concepts.month,
        concepts.period
        FROM
        concepts
        INNER JOIN product_history ON product_history.id = concepts.product
        INNER JOIN products ON products.id = product_history.product
        WHERE
        concepts.invoice = $id
        ORDER BY 
        concepts.period,        
        products.name,
        concepts.month";

        return parent::GetRows($sql);
    }

    /**
     * Retorna el estado de cuenta de un cliente de un periodo específico
     * Especifica si cada mes fue pagado, es o estuvo moroso y si abonó
     */
    public function GetAccountState($id, $periodId){
        include_once 'global_vars_model.php';
        include_once 'account_model.php';
        include_once 'siacad_model.php';
        include_once 'period_range_model.php';
        include_once 'absolution_model.php';

        $global_model = new GlobalVarsModel();
        $siacad = new SiacadModel();
        $account_model = new AccountModel();
        $period_range_model = new PeriodRangeModel();
        $absolution_model = new AbsolutionModel();

        $target_period = $siacad->GetPeriodoById($periodId);
        $target_account = $account_model->GetAccount($id);
        $scholarshipped = !($target_account['scholarship'] === NULL && $target_account['scholarship_coverage'] === NULL);
        $global_vars = $global_model->GetGlobalVars(true);
        $periodMonthRange = $period_range_model->GetPeriodRangeOfPeriod($periodId);
        $periodMonths = $period_range_model->GetMonthsOfPeriod($periodId, true); // Array con los nombres de los meses

        if(intval($periodMonthRange['first_semester_extra_month']) === 1){
            $add_extra_month = $siacad->StudentRequireExtraMonth($target_account['cedula'], $target_period);

            if($add_extra_month){
                // Le añadimos un mes adicional (el mes anterior del primero)
                $firstMonthName = $periodMonths[0];
                $newMonthNumber = intval($this->GetMonthNumberByName($firstMonthName)) - 1;
                if($newMonthNumber <= 0)
                    $newMonthNumber = 12;

                $newMonthName = $this->month_translate[strval($newMonthNumber)];
                array_unshift($periodMonths, $newMonthName);
            }
        }
        
        $acquittedMonths = $absolution_model->GetAcquittedMonthsOfStudent($target_account['id'], $target_period['idperiodo']);

        $sql = "SELECT
            products.name as product,
            concepts.price,
            concepts.month,
            invoices.id as invoice,
            invoices.created_at
            FROM
            invoices
            INNER JOIN concepts ON concepts.invoice = invoices.id
            INNER JOIN product_history ON product_history.id = concepts.product
	        INNER JOIN products ON products.id = product_history.product            
            INNER JOIN account_history ON account_history.id = invoices.account 
            INNER JOIN accounts ON accounts.id = account_history.account 
            WHERE
            accounts.id = '$id' AND
            concepts.period = $periodId AND
            products.name LIKE '%Mensualidad%'AND
            concepts.month IS NOT NULL AND
            invoices.invoice_state = 'Activa'
            ORDER BY
            concepts.month";

        $concepts = parent::GetRows($sql, true);
        
        $ordered_concepts = [];
        foreach($periodMonths as $month){            
            $ordered_concepts[$month] = [
                'concepts' => [],
                'paid' => 0,
                'debt' => 0,
                'debt_paid' => 0,
                'partial' => 0,
                'acquitted' => 0
            ];
        }
        
        foreach($concepts as $concept){         
            $month_name = $this->month_translate[strval($concept['month'])];
            
            if(!isset($ordered_concepts[$month_name]))
                continue;
            
            $ordered_concepts[$month_name]['invoice'] = $concept['invoice'];

            $ordered_concepts[$month_name]['concepts'][$concept['product']] = $concept['price'];
        }     
        $result = [];
        $lastMonth = null;
        $currentYear = intval(date('Y', strtotime($target_period['fechainicio'])));
        $timezone = new DateTimeZone('America/Caracas');

        foreach($ordered_concepts as $key => $value){
            if(!in_array($key, $periodMonths)){
                continue;
            }

            $currentMonthNumber = $this->GetMonthNumberByName($key);

            if($lastMonth === 12 && $currentMonthNumber === 1)
                $currentYear++;

            $lastMonth = $currentMonthNumber;
            $result[$key] = $value; 

            if(array_key_exists('Mensualidad', $value['concepts']) || array_key_exists('Saldo Mensualidad', $value['concepts'])){
                // El mes está pagado
                //echo 'Mes pagado: ' . $key . '<br>';
                $result[$key]['paid'] = 1;
            }

            $may_retard = false;
            if(array_key_exists('Diferencia Mensualidad', $value['concepts'])){
                // Pagó la mora, lo que implica que estuvo moroso
                $result[$key]['debt'] = 1;
                $result[$key]['debt_paid'] = 1;
            }
            else{
                if($scholarshipped){
                    if(intval($global_vars['Becados pagan mora']) === 1)
                        $may_retard = true;
                }
                else
                    $may_retard = true;
            }
            
            if($may_retard){
                if($result[$key]['paid'] === 0 && $result[$key]['debt'] === 0){
                    // Si no ha pagado y no ha pagado la mora, verificamos si está moroso
                    //echo 'Mes sin pagar: ' . $key . '<br>';

                    $now = new DateTime('now', $timezone);
                    $now->setTime(0, 0, 0, 0);

                    $retard_date = "$currentYear-$lastMonth-" . intval($global_vars['Dia tope mora']);
                    $retard_date = new DateTime($retard_date, $timezone);
                    
                    if($now >= $retard_date){
                        //echo 'Mes moroso: ' . $key . '<br>';
                        $result[$key]['debt'] = 1;
                    }
                }
            }   
            
            if(array_key_exists('Abono Mensualidad', $value['concepts'])){
                // Abonó al mes
                $result[$key]['partial'] = 1;
            }

            if(in_array(strval($currentMonthNumber), $acquittedMonths)){
                // El estudiante está absuelto en ese mes
                $result[$key]['acquitted'] = 1;
            }
        }
        
        return $result;
    }

    /**
     * Obtiener la deuda de un cliente en este periodo.
     * Especifica los meses que debe incluyendo el actual.
     * También verifica que el estudiante haya pagado FOC.
     */
    public function GetDebtOfAccountOfPeriod($id, $periodId){
        include_once 'siacad_model.php';
        include_once 'global_vars_model.php';
        include_once 'product_model.php';
        include_once 'account_model.php';
        include_once 'period_range_model.php';
        include_once 'absolution_model.php';

        $siacad = new SiacadModel();
        $global_vars_model = new GlobalVarsModel();
        $product_model = new ProductModel();
        $account_model = new AccountModel();
        $period_range_model = new PeriodRangeModel();
        $absolution_model = new AbsolutionModel();

        $global_vars = $global_vars_model->GetGlobalVars(true);
        $target_period = $siacad->GetPeriodoById($periodId);        
        $monthly = $product_model->GetProductByNameBeforeDate('Mensualidad', $target_period['fechafin']);
        $foc = $product_model->GetProductByNameBeforeDate('FOC', $target_period['fechafin']);        

        $monthlyPrice = floatval($monthly['price']);
        $focPrice = floatval($foc['price']);

        $target_account = $account_model->GetAccount($id);      
        $scholarshipped = !($target_account['scholarship'] === NULL && $target_account['scholarship_coverage'] === NULL);
        if($scholarshipped){
            $monthlyPrice = $monthlyPrice - ($monthlyPrice * (floatval($target_account['scholarship_coverage']) / 100));
        }          

        $periodMonthRange = $period_range_model->GetPeriodRangeOfPeriod($periodId);
        if($periodMonthRange === false)
            return "El periodo " . $target_period['nombreperiodo'] . ' no posee un rango de meses para pagar';

        $array_months = $period_range_model->GetMonthsOfPeriod($periodId, false);

        if(intval($periodMonthRange['first_semester_extra_month']) === 1){
            $add_extra_month = $siacad->StudentRequireExtraMonth($target_account['cedula'], $target_period);
    
            if($add_extra_month){
                // Le añadimos un mes adicional (el mes anterior del primero)
                $firstMonth = $array_months[0];
                $firstMonth --;
                if($firstMonth <= 0)
                    $firstMonth = 12;
    
                array_unshift($array_months, $firstMonth);
            }
        }

        $acquittedMonths =  $absolution_model->GetAcquittedMonthsOfStudent($target_account['id'], $periodId);
        
        $timezone = new DateTimeZone('America/Caracas');
        $start_date = new DateTime($target_period['fechainicio'], $timezone);
        $start_date->setDate($start_date->format('Y'), $start_date->format('m'), '1');
        $finalMonths = [];
        $finalDates = [];
        $found = false;
        $i = 0;

        while(true){
            
            $month = $array_months[$i];
            
            if(intval($start_date->format('m')) === $month)
                $found = true;

            if($found === false){
                $start_date->modify('+1 month');
                continue;
            }

            $date = $start_date->format('Y-m-01');            
            array_push($finalDates, $date);

            array_push($finalMonths, $this->month_translate[strval($month)]);

            $start_date->modify('+1 month');
            $i++;

            if($i >= count($array_months))
                break;
        }

        $accountState = $this->GetAccountState($target_account['id'], $periodId);
        $cleanState = [];

        $debt_data = [
            'months' => [
                'total' => 0,
                'detail' => []
            ],
            'retard' => [
                'total' => 0,
                'detail' => []
            ],
            'foc' => [],
            'monthly_price' => $monthlyPrice
        ];

        foreach($accountState as $month => $value){
            if($value['paid'] === 1 || $value['acquitted'] === 1 && in_array($month, $finalMonths))
                continue; // Ignoramos los meses que haya pagado o esté absuelto

            $cleanState[$month] = $value;
        }
        
        $real_today = new DateTime('now', $timezone);
        $fake_today = new DateTime('now', $timezone);
        $fake_today->setDate($fake_today->format('Y'), $fake_today->format('m'), '1');                            
        foreach($finalDates as $periodDate){
            $date = new DateTime($periodDate, $timezone);

            $month = intval($date->format('m'));
            $monthName = $this->month_translate[strval($month)];

            if(!isset($cleanState[$monthName]))
                continue;

            $monthValue = $cleanState[$monthName];

            $monthly_debt = $monthlyPrice;
            
            if(in_array(strval($month), $acquittedMonths)){
                $monthly_debt = 0;
            }
            else{
                if($monthValue['partial'] === 0)
                    $debt_data['months']['total'] += $monthly_debt;
                else{
                    $monthly_debt -= floatval($monthValue['concepts']['Abono Mensualidad']);
                    $debt_data['months']['total'] += $monthly_debt;
                }    
            }

            $debt_data['months']['detail'][$monthName] = $monthly_debt;

            $retard_applies = false;
            
            $retard_date = $date->format('Y-m-') . intval($global_vars['Dia tope mora']);
            $retard_date = new DateTime($retard_date, $timezone);
            
            if($real_today >= $retard_date){
                $retard_applies = true;
            }

            if($retard_applies){
                $retard_applies = false;

                if($scholarshipped){
                    if(intval($global_vars['Becados pagan mora']) === 1)
                        $retard_applies = true;
                }
                else
                    $retard_applies = true;
            }            

            if($retard_applies){
                if(!isset($monthValue['concepts']['Diferencia Mensualidad'])){
                    $retard = round($monthly_debt * ($global_vars['Porcentaje mora'] / 100), 2);
                    $debt_data['retard']['detail'][$monthName] = $retard;
                    $debt_data['retard']['total'] += $retard;
                }
            }
        }

        $debt_data['foc'] = $this->GetFOCDebt($target_account, $periodId, $acquittedMonths, $focPrice);

        return $debt_data;
    }

    /**
     * Recibe las intenciones de una facturación y un estudiante con sus datos ara retornar si la compra o facturación es válida.
     * $intents es un array con la siguiente estructura: {'periodo' => 'months' => {'mes1' => {paid, debt, partial, remaining}, 'mes2'...}, 'foc' => La cantidad de FOCs que intenta pagar}
     * paid especifica si el cajero está intentando cobrarle el mes al estudiante (Mensualidad)
     * debt especifica si el cajero está intentando cobrarle mora al estudiante (Diferencia mensualidad)
     * partial especifica si el cajero está intentando cobrarle el mes al estudiante luego de que este abonara (Abono mensualidad)
     * remaining especifica si el cajero está intentando cobrarle lo que le falta para pagar el mes (Saldo Mensualidad)
     */
    public function ValidateInvoiceAttempt($intents, $target_account){
        include_once 'absolution_model.php';
        include_once 'siacad_model.php';

        $absolution_model = new AbsolutionModel();
        $siacad = new SiacadModel();

        $periodList = $siacad->GetPeriodsOfStudent($target_account['cedula']);
        
        $accountStates = [];
        $youngestPayablePeriod = null;
        $youngestPayableMonths = [];
        $error = '';

        foreach($periodList as $period){
            $accountStates[$period['nombreperiodo']] = $this->GetAccountState($target_account['id'], $period['idperiodo']);
            $acquittedMonths = $absolution_model->GetAcquittedMonthsOfStudent($target_account['id'], $period['idperiodo']);
            $focDebt[$period['nombreperiodo']] = $this->GetFOCDebt($target_account, $period['idperiodo'], $acquittedMonths, 1);

            foreach($accountStates[$period['nombreperiodo']] as $monthName => $accountState){
                $youngestPayableMonths[$period['nombreperiodo']] = intval($this->GetMonthNumberByName($monthName));
                break;
            }            

            // Verificamos que sea el primer periodo pagable
            if($youngestPayablePeriod === null){
                $allPaid = true;

                foreach($focDebt[$period['nombreperiodo']] as $signature => $focValue){
                    if($focValue > 0){ // No ha pagado algún FOC
                        $allPaid = false;
                        break;
                    }
                }

                if($allPaid === true){
                    foreach($accountStates[$period['nombreperiodo']] as $monthName => $accountState){
                        if(
                            $accountState['paid'] === 0
                            &&
                            $accountState['acquitted'] === 0
                        ){ // No ha pagado algún mes
                            $allPaid = false;
                            break;
                        }
                    }
                }

                if($allPaid === false)
                    $youngestPayablePeriod = $period;
            }
        }        

        $youngestReached = false;
        $previousFOCWasPaid = true;
        $previousPeriodWasPaid = true;

        foreach($periodList as $period){
            if(intval($period['idperiodo']) === intval($youngestPayablePeriod['idperiodo']))
                $youngestReached = true;

            // Iteramos hasta que encontremos el periodo pagable más antiguo y empezamos desde ahí
            if(!$youngestReached)
                continue;

            if(!isset($intents[$period['nombreperiodo']])){
                // El periodo no está entre los productos
                if(intval($period['idperiodo']) === intval($youngestPayablePeriod['idperiodo'])){ // El primer periodo pagable no está entre los productos
                    $error = 'Debe empezar pagando los productos del periodo más antiguo: ' . $youngestPayablePeriod['nombreperiodo'];
                    break;
                }
                else{                        
                    continue; // El periodo no está entre los productos
                }
            }
            else{
                // El periodo está entre los productos
                if($previousPeriodWasPaid === false){
                    $error = 'Para pagar conceptos del periodo ' . $period['nombreperiodo'] . ' debe haber pagado todas las deudas de los periodos anteriores';
                    break;
                }
            }

            if($previousFOCWasPaid === false){
                // El estudiante NO pagó FOC el periodo anterior
                if($intents[$period['nombreperiodo']]['foc'] > 0){ // Se está intentando pagar un FOC de un periodo adelantado sin pagar el anterior
                    $error = 'Para pagar FOC se deben haber pagado todos los FOCs de los periodos anteriores';
                    break;
                }
            }
    
            $pendingFOCs = 0; // La cantidad de FOCs que tiene pendiente por pagar
            foreach($focDebt[$period['nombreperiodo']] as $signature => $value){
                if($value > 0)
                    $pendingFOCs++;
            }

            if($pendingFOCs === 0){
                // El estudiante no tiene FOCs pendientes por pagar
                if($intents[$period['nombreperiodo']]['foc'] > 1){ // Está intentando pagar uno o más FOCs cuando el estudiante no debe pagar nada
                    $error = 'Usted no requiere pagar FOC en el periodo ' . $period['nombreperiodo'];
                    break;
                }
            }
    
            if($pendingFOCs > 0 && $intents[$period['nombreperiodo']]['foc'] === 0){
                // El estudiante tiene FOCs pendientes por pagar y no planea pagar ninguno en esta transacción
                // Por lo tanto, no ha pagado el FOC de este periodo
                $previousFOCWasPaid = false;
                $previousPeriodWasPaid = false;
            }

            if($pendingFOCs > $intents[$period['nombreperiodo']]['foc']){
                // El estudiante tiene más FOCs pendientes por pagar que los FOCs que está pagando
                // Por ejemplo, tiene inscrito FOC-300 y FOC-400 y solo está pagando FOC-300
                $previousFOCWasPaid = false;
                $previousPeriodWasPaid = false;
            }            

            $previousMonthWasFullPaid = true;
            $manteinMonthSucession = true;

            foreach($accountStates[$period['nombreperiodo']] as $month => $currentAccountState){
                $currentAccountState = $accountStates[$period['nombreperiodo']][$month];
                $msgTemplate = 'el mes ' . $month . ' del ' . $period['nombreperiodo'];

                if(!isset($intents[$period['nombreperiodo']]['months'][$month])){ // El mes no se encuentra entre los conceptos
                    // El estudiante no ha pagado el primer mes pagable
                    if($currentAccountState['paid'] === 0 && $currentAccountState['acquitted'] === 0){
                        $previousMonthWasFullPaid = false;
                        $manteinMonthSucession = false;
                        $previousPeriodWasPaid = false;
                    }
                    continue;
                }
                else{
                    if($manteinMonthSucession === false){ // Se está intentando pagar un mes por adelantado
                        $error = 'Se está intentando pagar ' . $msgTemplate . ' por adelantado sin haber pagado los meses anteriores';
                        break;
                    }
                }

                $currentIntent = $intents[$period['nombreperiodo']]['months'][$month];

                if($previousMonthWasFullPaid === false){
                    // El mes anterior no ha sido pagado por completo con una Mensualidad o Saldo Mensualidad
                    if($currentIntent['paid'] === 1 || $currentIntent['debt'] === 1 || $currentIntent['partial'] === 1 || $currentIntent['remaining'] === 1){
                        // Se intentó pagar una Mensualidad, Saldo Mensualidad, Diferencia Mensualidad o Abono Mensualidad
                        // Sin que los meses anteriores fuesen pagados por completo
                        $error = 'Se intentó pagar un concepto de mensualidad para ' . $msgTemplate . ' sin haber pagado los meses anteriores';
                        break;
                    }
                }
               

                if($currentAccountState['paid'] === 1 || $currentAccountState['acquitted'] === 1){
                    if($currentIntent['paid'] === 1 || $currentIntent['debt'] === 1 || $currentIntent['partial'] === 1 || $currentIntent['remaining'] === 1){
                        // Intentó pagarle una mensualidad, diferencia mensualidad o abono mensualidad a un mes que ya está pagado o no debería pagar
                        $error = 'Usted no requiere pagar ' . $msgTemplate;
                        break;
                    }
                }

                if($currentAccountState['paid'] === 0 && $currentAccountState['acquitted'] === 0 && $currentAccountState['debt_paid'] === 0 && $currentAccountState['debt'] === 1){
                    // El estudiante NO ha pagado el mes y está moroso
                    if(($currentIntent['paid'] === 1 || $currentIntent['remaining'] === 1) && $currentIntent['debt'] === 0){ // Intentando pagar el mes sin haber pagado la mora
                        $error = 'Antes de pagar una mensualidad, debe pagar la Diferencia Mensualidad de ' . $msgTemplate;
                        break;
                    }

                    if($currentIntent['partial'] === 1 && $currentIntent['debt'] === 0){ // Intentando abonar sin haber pagado la mora
                        $error = 'Antes de abonar a una mensualidad, debe pagar la Diferencia Mensualidad de ' . $msgTemplate;
                        break;
                    }                           
                }

                if($currentAccountState['paid'] === 0 && $currentAccountState['acquitted'] === 0 && $currentAccountState['debt'] === 0){
                    // El estudiante NO ha pagado el mes y NO está moroso
                    if($currentIntent['debt'] === 1){ // Intentando cobrarle la mora sin estar moroso
                        $error = 'No puedes pagar la diferencia mensualidad sin estar moroso en ' . $msgTemplate;
                        break;
                    }
                }

                if($currentAccountState['partial'] === 1){
                    // El estudiante ha abonado anteriormente al mes
                    if($currentIntent['paid'] === 1){ // Intentando cobrarle una Mensualidad cuando en realidad debería ser un Saldo Mensualidad
                        $error = 'Usted ha abonado ' . $msgTemplate . '. Por lo tanto se debe utilizar el concepto "Saldo Mensualidad" y no "Mensualidad"';
                        break;
                    }
                }

                if($currentAccountState['partial'] === 0){
                    // El estudiante NO ha abonado anteriormente al mes
                    if($currentIntent['remaining'] === 1){ // Intentando cobrarle un Saldo Mensualidad cuando el estudiante no ha abonado nada
                        $error = 'Usted no ha abonado ' . $msgTemplate . '. Por lo tanto se debe utilizar el concepto "Mensualidad" y no "Saldo Mensualidad"';
                        break;
                    }
                }

                // Si llega hasta acá es que todas las validaciones de conceptos están bien
                if($currentIntent['paid'] === 0 && $currentIntent['remaining'] === 0){
                    // No se terminó de pagar el mes, por lo tanto, no se pueden aceptar pagos de meses futuros
                    $previousMonthWasFullPaid = false;
                    $previousPeriodWasPaid = false;
                }
                
            }

            if($error !== '')
                break;
        }

        if($error !== '')
            return $error;

        return true;
    }

    /**
     * Recibe el id de una cuenta, un nombre de periodo y un número de mes para retornar la deuda en dólares del estudiante en el mes y periodo indicado
     */
    public function GetSpecificDebtOfStudent($account, $period, $month){
        include_once 'siacad_model.php';
        include_once 'product_model.php';
        include_once 'account_model.php';
        include_once 'absolution_model.php';

        $siacad = new SiacadModel();
        $product_model = new ProductModel();
        $account_model = new AccountModel();
        $absolution_model = new AbsolutionModel();

        $target_period = $siacad->GetPeriodoByName($period);
        $target_account = $account_model->GetAccount($account);

        $monthly = $product_model->GetProductByNameBeforeDate('Mensualidad', $target_period['fechafin']);
        $monthlyPrice = floatval($monthly['price']);

        
        $paid = $this->GetRemainingPriceOfMonthOfStudent($monthlyPrice, $month, $target_account['id'], $period['idperiodo']);
        $monthlyPrice -= $paid; // Le restamos lo que ya ha pagado

        // Le restamos al monto si es becado
        $scholarshipped = !($target_account['scholarship'] === NULL && $target_account['scholarship_coverage'] === NULL);
        if($scholarshipped){
            $monthlyPrice = $monthlyPrice - ($monthlyPrice * (floatval($target_account['scholarship_coverage']) / 100));
        }       

        // Si está absuelto no debe pagar nada
        $acquittedMonths =  $absolution_model->GetAcquittedMonthsOfStudent($target_account['id'], $periodId);
        if(in_array(strval($month), $acquittedMonths))
            $monthlyPrice = 0;        

        return $monthlyPrice;
    }

    /**
     * Recibe una cuenta, un id de periodo, una lista con los meses y/o FOCs absueltos y el precio del FOC.
     * Retorna un array así: ['codigomateria del FOC' => lo que debe pagar para ese FOC]
     */
    public function GetFOCDebt($account, $periodId, $acquittedMonths, $focPrice){
        include_once 'siacad_model.php';
        $siacad = new SiacadModel();

        $focSignatures = $siacad->StudentHasFOC($account['cedula'], $periodId); // Los FOCs que tiene inscritos
        $paidFocs = $this->GetPaidFocsCount($account['id'], $periodId); // La cantidad de FOCs que ha pagado
        $result = [];

        foreach($focSignatures as $signature){
            if($paidFocs > 0){
                // Siempre que hayan FOCs pagados, vamos a obviarlos empezando desde el más temprano
                $result[$signature['codigomateria']] = 0;
                $paidFocs--;
                continue;
            }

            $finalPrice = $focPrice;
            
            if(in_array($signature['codigomateria'], $acquittedMonths))
                $finalPrice = 0;

            $result[$signature['codigomateria']] = $finalPrice;
        }

        return $result;
    }

    /**
     * Recibe una cuenta y un periodo, retorna la cantidad de FOCs que el cliente ha pagado en dicho periodo
     */
    public function GetPaidFocsCount($account_id, $period){
        $sql = "SELECT
            concepts.id as focs
            FROM
            invoices
            INNER JOIN concepts ON concepts.invoice = invoices.id
            INNER JOIN product_history ON product_history.id = concepts.product
            INNER JOIN products ON products.id = product_history.product
            INNER JOIN account_history ON account_history.id = invoices.account 
            INNER JOIN accounts ON accounts.id = account_history.account 
            WHERE
            accounts.id = $account_id AND
            concepts.period = $period AND
            products.name = 'FOC' AND
            invoices.invoice_state = 'Activa'
            GROUP BY
            concepts.id";

        $result = parent::GetRows($sql, true);
        return count($result);
    }

    /**
     * Retorna el monto bruto en dólares que le corresponde pagar a un estudiante una mensualidad.
     * No tiene en cuenta absoluciones ni becas
     */
    public function GetRemainingPriceOfMonthOfStudent($fullPrice, $monthNumber, $account_id, $period){
        $sql = "SELECT
            concepts.price
            FROM
            invoices
            INNER JOIN concepts ON concepts.invoice = invoices.id
            INNER JOIN products ON products.id = concepts.product
            INNER JOIN account_history ON account_history.id = invoices.account 
            INNER JOIN accounts ON accounts.id = account_history.account 
            WHERE
            accounts.id = '$account_id' AND
            invoices.period = $period AND
            (products.name = 'Mensualidad' OR products.name = 'Saldo Mensualidad') AND
            concepts.month = $monthNumber AND
            invoices.invoice_state = 'Activa'";

        $fullPaid = parent::GetRows($sql, true);
        if(count($fullPaid) > 0) // Ya ha pagado la mensualidad
            return 0;

        // Si no la ha pagado verificamos si ha abonado
        $sql = "SELECT
            SUM(concepts.price) as paid
            FROM
            invoices
            INNER JOIN concepts ON concepts.invoice = invoices.id
            INNER JOIN products ON products.id = concepts.product
            INNER JOIN account_history ON account_history.id = invoices.account 
            INNER JOIN accounts ON accounts.id = account_history.account 
            WHERE
            accounts.id = '$account_id' AND
            invoices.period = $period AND
            products.name = 'Abono Mensualidad' AND
            concepts.month = $monthNumber AND
            invoices.invoice_state = 'Activa'
            GROUP BY
            accounts.id";

        $paid = 0;
        $result = parent::GetRow($sql);
        if($result !== false)
            $paid = floatval($result['paid']);

        return $fullPrice - $paid;
    }

    /**
     * Returna true o false dependiendo de si el estudiante pagó FOC
     */
    public function AccountPaidFOCOnPeriod($id, $periodId){
        $sql = "SELECT
            invoices.id as invoice
            FROM
            invoices
            INNER JOIN concepts ON concepts.invoice = invoices.id
            INNER JOIN product_history ON product_history.id = concepts.product
            INNER JOIN products ON products.id = product_history.product
            INNER JOIN account_history ON account_history.id = invoices.account 
            INNER JOIN accounts ON accounts.id = account_history.account 
            WHERE
            accounts.id = '$id' AND
            concepts.period = $periodId AND
            products.name = 'FOC' AND
            invoices.invoice_state = 'Activa'";

        $result = parent::GetRows($sql, true);
        return count($result) > 0 ; 
    }

    public function UpdateInvoiceNumbers(){
        $sql = "UPDATE 
            global_vars_history
            INNER JOIN global_vars ON global_vars.id = global_vars_history.global_var
            SET global_vars_history.value = global_vars_history.value + 1
            WHERE
            global_vars.name = 'Numero de factura' AND
            global_vars_history.current = 1";

        $result = parent::DoQuery($sql);
        if($result === false)
            return false;

        $sql = "UPDATE 
            global_vars_history
            INNER JOIN global_vars ON global_vars.id = global_vars_history.global_var
            SET global_vars_history.value = global_vars_history.value + 1
            WHERE
            global_vars.name = 'Numero de control' AND
            global_vars_history.current = 1";

        $result = parent::DoQuery($sql);
        if($result === false)
            return false;
    }

    public function UpdateCreditNoteNumbers(){
        $sql = "UPDATE 
            global_vars_history
            INNER JOIN global_vars ON global_vars.id = global_vars_history.global_var
            SET global_vars_history.value = global_vars_history.value + 1
            WHERE
            global_vars.name = 'Numero de nota de credito' AND
            global_vars_history.current = 1";

        $result = parent::DoQuery($sql);
        if($result === false)
            return false;

        $sql = "UPDATE 
            global_vars_history
            INNER JOIN global_vars ON global_vars.id = global_vars_history.global_var
            SET global_vars_history.value = global_vars_history.value + 1
            WHERE
            global_vars.name = 'Numero de control' AND
            global_vars_history.current = 1";

        $result = parent::DoQuery($sql);
        if($result === false)
            return false;
    }

    public function RevertInvoice($data){
        $invoice = $data['invoice'];
        $reason = $data['reason'];

        $latestNumbers = $this->GetLatestCreditNoteNumbers();
        $credit_note_number = $latestNumbers['credit_note_number'];
        $control_number = $latestNumbers['control_number'];

        $sql = "INSERT INTO credit_notes (invoice, reason, credit_note_number, control_number) VALUES ($invoice, '$reason', $credit_note_number, $control_number)";
        $reverted = parent::DoQuery($sql);
        if($reverted === false)
            return false;

        $sql = "UPDATE invoices SET invoice_state = 'Reversada' WHERE id = $invoice";
        return parent::DoQuery($sql);
    }

    public function AnullInvoice($data){
        $invoice = $data['invoice'];
        $reason = $data['reason'];

        return parent::DoQuery("UPDATE invoices SET invoice_state = 'Anulada', anull_reason = '$reason' WHERE id = $invoice");
    }

    /**
     * Borra una factura. 
     * Solo se ejecuta cuando ocurre un error al momento de agregar los conceptos y métodos de pago durante
     * la creación de la factura
     */
    public function DeleteInvoice($id){
        return parent::DoQuery("DELETE FROM invoices WHERE id = $id");
    }
}