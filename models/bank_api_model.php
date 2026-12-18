<?php

include_once 'SQL_model.php';

class BankAPIModel extends SQLModel
{    
    public $credentials = [];

    public function __construct()
    {
        parent::SetInfo(
            'localhost',   // server
            'root',        // username
            '123456',      // password
            'neocaja'      // database
        );

        $this->credentials = $this->GetCredentials();
    }

    public function GetCredentials(){
        $sql = "SELECT * FROM api_config";
        return parent::GetRow($sql);
    }

    public function EncryptToAES128($data){
        //$vector = openssl_random_pseudo_bytes(openssl_cipher_iv_length('AES-128-CBC')); // Generate a random IV
        $encryptedData = openssl_encrypt($data, 'AES-128-CBC', $this->credentials['vdc_encryption_key'], 0, $this->credentials['vdc_encryption_vector']);
        $encodedData = base64_encode($encryptedData . '::' . $this->credentials['vdc_encryption_vector']);
        return $encodedData;
    }

    public function DecryptFromAES128($encodedData){
        list($encryptedData, $this->credentials['vdc_encryption_vector']) = explode('::', base64_decode($encodedData), 2);
        $decryptedData = openssl_decrypt($encryptedData, 'AES-128-CBC', $this->credentials['vdc_encryption_key'], 0, $this->credentials['vdc_encryption_vector']);
        return $decryptedData;
    }

    ////////////////////////////////////////////   VENEZOLANO DE CRÉDITO   ////////////////////////////////////////////
    public function MobilePaymentExistsOnVenezolanoDeCredito($baseApiData){

    }
    
    public function TransferExistsOnVenezolanoDeCredito($baseApiData){

    }
    
    ////////////////////////////////////////////   MERCANTIL   ////////////////////////////////////////////
    public function MobilePaymentExistsOnMercantil($baseApiData){

    }
    
    public function TransferExistsOnMercantil($baseApiData){

    }
    
}