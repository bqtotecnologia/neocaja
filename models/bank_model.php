<?php

include_once 'SQL_model.php';

class BankModel extends SQLModel
{    
    public $SELECT_BANKS = "SELECT
        banks.id,
        banks.name,
        banks.code,
        banks.created_at
        FROM
        banks
    ";

    public $SELECT_IUJO_BANKS = "SELECT
        banks.id as bank_id,
        banks.name,
        banks.code,
        iujo_banks.id,
        iujo_banks.account_number,
        iujo_banks.active,
        iujo_banks.created_at
        FROM
        banks
        INNER JOIN iujo_banks ON iujo_banks.bank = banks.id
    ";

    public function CreateIUJOBank($data){
        $bank = $data['bank'];
        $account_number = $data['account_number'];
        $active = $data['active'];

        $sql = "INSERT INTO iujo_banks (bank, account_number, active) VALUES ($bank, '$account_number', $active)";
        return parent::DoQuery($sql);
    }

    public function GetAllbanks(){
        $sql = $this->SELECT_BANKS . " ORDER BY name";
        return parent::GetRows($sql, true);
    }

    public function GetIUJOBanks(){
        $sql = $this->SELECT_IUJO_BANKS . " ORDER BY banks.name";
        return parent::GetRows($sql, true);
    }

    public function GetActivebanks(){
        $sql = "SELECT
            banks.name,
            iujo_banks.id,
            iujo_banks.account_number,
            iujo_banks.active,
            sale_points.id as sale_point
            FROM
            banks
            INNER JOIN iujo_banks ON iujo_banks.bank = banks.id
            LEFT JOIN sale_points ON sale_points.bank = iujo_banks.id
            WHERE
            iujo_banks.active = 1
            GROUP BY
            banks.id
            ORDER BY
            banks.name";

        return parent::GetRows($sql, true);
    }

    public function GetBankById(string $id){
        return parent::GetRow("SELECT * FROM banks WHERE id = '$id'"); 
    }

    public function GetIUJOBankByAccountNumber(string $account_number){
        return parent::GetRow($this->SELECT_IUJO_BANKS . " WHERE account_number = '$account_number'");
    }

    public function GetIUJOBank(string $id){
        return parent::GetRow($this->SELECT_IUJO_BANKS . " WHERE iujo_banks.id = '$id'");
    }

    public function UpdateIUJOBank(string $id, array $data){
        $bank = $data['bank'];
        $account_number = $data['account_number'];
        $active = $data['active'];

        $sql = "UPDATE iujo_banks SET bank = $bank, account_number = '$account_number', active = $active WHERE id = $id";
        return parent::DoQuery($sql);
    }

    public function BankIsDeletable($id){
        $sql = "SELECT
            iujo_banks.id,
            invoice_payment_method.id as ipm,
            mobile_payments.id as mp,
            sale_points.id as sp
            FROM
            iujo_banks
            LEFT JOIN invoice_payment_method ON invoice_payment_method.bank = iujo_banks.id
            LEFT JOIN mobile_payments ON mobile_payments.bank = iujo_banks.id
            LEFT JOIN sale_points ON sale_points.bank = iujo_banks.id
            WHERE
            iujo_banks.id = $id
            GROUP BY
            iujo_banks.id";

        $result = parent::GetRow($sql, true);
        return $result['ipm'] === null && $result['mp'] === null && $result['sp'] === null;
    }

    public function DeleteBank($id){
        $sql = "DELETE FROM iujo_banks WHERE id = $id";
        return parent::DoQuery($sql);
    }
}