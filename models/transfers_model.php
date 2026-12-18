<?php
include_once 'SQL_model.php';

class TransfersModel extends SQLModel
{ 
    public $SELECT_TEMPLATE = "SELECT
        transfers.id,
        transfers.phone_prefix,
        transfers.phone,
        transfers.document_letter,
        transfers.document_number,
        transfers.require_bank,
        transfers.require_ref,
        transfers.require_date,
        transfers.require_price,
        transfers.active,
        transfers.created_at,
        iujo_banks.id as iujo_bank,
        iujo_banks.account_number,
        banks.name as bank,
        banks.code as bank_code,
        banks.id as bank_id,
        banks.image
        FROM 
        transfers
        INNER JOIN iujo_banks ON iujo_banks.id = transfers.bank
        INNER JOIN banks ON banks.id = iujo_banks.bank 
        ";

    public function CreateTransfer($data){
        $created = parent::SimpleInsert('transfers', $data);
        if($created === true){
            $sql = "SELECT * FROM transfers ORDER BY id DESC LIMIT 1";
            $result = parent::GetRow($sql);
        }
        else
            $result = false;

        return $result;
    }
    
    public function GetTransfer($id){
        return parent::GetRow($this->SELECT_TEMPLATE . " WHERE transfers.id = $id");
    }

    public function GetAllTransfers(){
        $sql = $this->SELECT_TEMPLATE . " ORDER BY transfers.document_number";
        return parent::GetRows($sql, true);
    }

    public function GetActiveTransfers(){
        $sql = $this->SELECT_TEMPLATE . " WHERE transfers.active = 1 ORDER BY transfers.document_number";
        return parent::GetRows($sql, true);
    }
}