<?php
include_once 'SQL_model.php';

class RemotePaymentsModel extends SQLModel
{ 
    public $SELECT_TEMPLATE = "SELECT
        accounts.id,
        CONCAT(accounts.surnames, ' ', accounts.names) as fullname,
        accounts.cedula_letter as account_cedula_letter,
        accounts.cedula as account_cedula,
        accounts.id as account_id,
        invoices.id as invoice_id,
        invoices.invoice_number,
        invoices.control_number,
        remote_payments.id,
        remote_payments.payment_method_type,
        remote_payments.payment_method,
        remote_payments.capture,
        remote_payments.ref,
        remote_payments.document_letter as remote_payment_document_letter,
        remote_payments.document_number as remote_payment_document_number,
        remote_payments.bank_transaction_id,
        polymorph.iujo_bank,
        polymorph.bank_id,
        polymorph.bank_name,
        polymorph.bank_code
        FROM
        remote_payments
        INNER JOIN invoices ON invoices.id = remote_payments.invoice
        INNER JOIN accounts ON accounts.id = invoices.account
        INNER JOIN 
        (
            SELECT             
            transfers.id as transfer_id,
            mobile_payments.id as mobile_payment_id,
            iujo_banks.id as iujo_bank,
            banks.id as bank_id,
            banks.name as bank_name,
            banks.code as bank_code
            FROM
            iujo_banks
            INNER JOIN banks ON banks.id = iujo_banks.bank
            LEFT JOIN transfers ON transfers.bank = iujo_banks.id
            LEFT JOIN mobile_payments ON mobile_payments.bank = iujo_banks.id
        )
        as polymorph ON
        (polymorph.transfer_id = remote_payments.payment_method AND remote_payments.payment_method_type = 'transfer') 
        OR
        (polymorph.mobile_payment_id = remote_payments.payment_method AND remote_payments.payment_method_type = 'mobile_payment')         
        ";
        // Here yo need to place GROUP BY remote_payments.id before writting a WHERE statement

    public function CreateRemotePayment($data){
        $created = parent::SimpleInsert('remote_payments', $data);
        if($created === true){
            $sql = "SELECT * FROM remote_payments ORDER BY id DESC LIMIT 1";
            $result = parent::GetRow($sql);
        }
        else
            $result = false;

        return $result;
    }

    public function GetAccountPayment($id){
        $sql = $this->SELECT_TEMPLATE . " WHERE remote_payments.id = $id GROUP BY remote_payments.id";
        return parent::GetRow($sql);
    }

    public function GetRemotePaymentByTransactionId($transaction_id, $bank){
        $sql = $this->SELECT_TEMPLATE . " WHERE polymorph.iujo_bank = $bank AND remote_payments.bank_transaction_id = '$transaction_id' GROUP BY remote_payments.id";
        return parent::GetRow($sql);
    }

    public function GetProductsOfPayment($id){
        $sql = "SELECT * FROM remote_payment_products WHERE payment = $id";
        return parent::GetRows($sql, true);
    }

    public function GetAccountPaymentsWihtoutInvoice(){
        $sql = $this->SELECT_TEMPLATE . " WHERE
            remote_payments.state = 'Conciliado' AND
            remote_payments.related_with != 'invoice'
            GROUP BY remote_payments.id";
        return parent::GetRows($sql, true);
    }

    public function GetRemotePaymentsWithoutUnknownIncome(){
        $sql = $this->SELECT_TEMPLATE . " 
            LEFT JOIN unknown_incomes ON unknown_incomes.remote_payment = remote_payments.id
            WHERE
            unknown_incomes.id IS NULL
            GROUP BY
            remote_payments.id
            ";

        return parent::GetRows($sql, true);
    }

    public function GetIncomesOfInvoice($id){
        $sql = $this->SELECT_TEMPLATE . " WHERE remote_payments.related_with = 'client' AND remote_payments.related_id = $id";
        return parent::GetRows($sql, true);
    }

    /**
     * Retorna el método de pago junto a sus datos del pago realizado por un estudiante
     * Recibe como parámetro el pago en cuestión
     */
    public function GetPaymentMethodOfPayment($target_payment){
        if($target_payment['payment_method_type'] === 'mobile_payment'){
            include_once 'mobile_payments_model.php';         
            $mobile_payments_model = new MobilePaymentsModel();
            $target_payment_method = $mobile_payments_model->GetMobilePayment($target_payment['payment_method']);
        }
        else if($target_payment['payment_method_type'] === 'transfer'){
            include_once 'transfers_model.php';   
            $transfer_model = new TransfersModel(); 
            $target_payment_method = $transfer_model->GetTransfer($target_payment['payment_method']);
        }

        return $target_payment_method;
    }

    public function AddProductToPayment($product, $payment){
        $name = $product['name'];
        $price = $product['price'];
        $period = $product['period'];

        $sql = "INSERT INTO 
            remote_payment_products
            (product, price, payment, period) 
            VALUES
            ('$name', '$price', $payment, $period)";

        return parent::DoQuery($sql);
    }    

    public function GetPaymentsOfAccount($cedula){
        $sql = $this->SELECT_TEMPLATE . " WHERE polymorph.cedula = '$cedula' GROUP BY remote_payments.id ORDER BY remote_payments.created_at DESC";        
        return parent::GetRows($sql, true);
    }

    public function GetPaymentsOfState($state){
        $sql = $this->SELECT_TEMPLATE . " WHERE remote_payments.state = '$state' GROUP BY remote_payments.id ORDER BY remote_payments.created_at DESC";
        return parent::GetRows($sql, true);
    }

    public function GetPaymentsOfDate($date){
        $sql = $this->SELECT_TEMPLATE . " WHERE DATE(remote_payments.created_at) = '$date' GROUP BY remote_payments.id ORDER BY remote_payments.created_at DESC";
        return parent::GetRows($sql, true);
    }

    public function ProcessPayment($id, $data){
        $state = $data['state'];
        $response = $data['response'];

        $sql = "UPDATE remote_payments SET state = '$state', response = '$response' WHERE id = $id";
        return parent::DoQuery($sql);
    }

    /**
     * Borra un pago realizado por un estudiante, solo se ejecuta cuando ocurre un error en la creación
     */
    public function DeletePayment($id){
        return parent::DoQuery("DELETE FROM remote_payments WHERE id = $id");
    }
}