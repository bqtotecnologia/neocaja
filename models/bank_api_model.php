<?php

include_once 'SQL_model.php';

class BankAPIModel extends SQLModel
{    
    public $credentials = [];

    public function __construct()
    {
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

    public function GetRandomTransactionId(){
        $id = '';
        for($i = 0; $i < 20; $i++){
            $id .= rand(0, 9);
        }
        return $id;
    }

    /*
        Los siguientes métodos reciben un array con las propiedades necesarias para realizar el llamado a la API a los respectivos bancos.
        Una vez realizada la llamada, se procesa la información recibida y siempre se debe retornar un array con el siguiente formato.
        'status' => true si el pago se encontró o false si no
        'error' => Si el status resultó en false, escribir acá el motivo del error que será mostrado al usuario
        'bank_transaction_id' => Si el status resultó en true, colocar acá algún id dado por el banco que permita identificar la transacción para guardarla en la base de datos
    */
    ////////////////////////////////////////////   VENEZOLANO DE CRÉDITO   ////////////////////////////////////////////
    public function MobilePaymentExistsOnVenezolanoDeCredito($baseApiData){
        return ['status' => true, 'bank_transaction_id' => $this->GetRandomTransactionId()];
    }
    
    public function TransferExistsOnVenezolanoDeCredito($baseApiData){
        return ['status' => true, 'bank_transaction_id' => $this->GetRandomTransactionId()];
    }
    
    ////////////////////////////////////////////   MERCANTIL   ////////////////////////////////////////////
    public function MobilePaymentExistsOnMercantil($baseApiData){
        return ['status' => true, 'bank_transaction_id' => $this->GetRandomTransactionId()];
    }
    
    public function TransferExistsOnMercantil($baseApiData){
        return ['status' => true, 'bank_transaction_id' => $this->GetRandomTransactionId()];
    }
    
}