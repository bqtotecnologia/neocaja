<?php
include_once 'SQL_model.php';

class MobilePaymentsModel extends SQLModel
{ 
    public $SELECT_TEMPLATE = "SELECT
        mobile_payments.id,
        mobile_payments.bank,
        mobile_payments.phone_prefix,
        mobile_payments.phone,
        mobile_payments.document_letter,
        mobile_payments.document_number,
        mobile_payments.require_bank,
        mobile_payments.require_ref,
        mobile_payments.require_date,
        mobile_payments.require_price,
        mobile_payments.active,
        mobile_payments.created_at,
        iujo_banks.id as iujo_bank,
        banks.name as bank,
        banks.code as bank_code,
        banks.id as bank_id,
        banks.image
        FROM 
        mobile_payments
        INNER JOIN iujo_banks ON iujo_banks.id = mobile_payments.bank
        INNER JOIN banks ON banks.id = iujo_banks.bank 
        ";

    public function CreateMobilePayment($data){
        $created = parent::SimpleInsert('mobile_payments', $data);
        if($created === true){
            $sql = "SELECT * FROM mobile_payments ORDER BY id DESC LIMIT 1";
            $result = parent::GetRow($sql);
        }
        else
            $result = false;

        return $result;
    }

    public function GetMobilePayment($id){
        return parent::GetRow($this->SELECT_TEMPLATE . " WHERE mobile_payments.id = $id");
    }

    public function GetAllMobilePayments(){
        $sql = $this->SELECT_TEMPLATE . " ORDER BY banks.name";
        return parent::GetRows($sql, true);
    }

    public function GetActiveMobilePayments(){
        $sql = $this->SELECT_TEMPLATE . " WHERE mobile_payments.active = 1 ORDER BY mobile_payments.document_number";
        return parent::GetRows($sql, true);
    }

    public function MobilePaymentIsDeletable($id){
        $sql = "SELECT
            remote_payments.id
            FROM
            remote_payments
            INNER JOIN mobile_payments ON (mobile_payments.id = remote_payments.payment_method AND remote_payments.payment_method_type = 'mobile_payment')
            WHERE
            mobile_payments.id = $id";

        $result = parent::GetRows($sql, true);
        return count($result) === 0;
    }

    public function DeleteMobilePayment($id){
        $sql = "DELETE FROM mobile_payments WHERE id = $id";
        return parent::DoQuery($sql);
    }
}