<?php

include_once 'SQL_model.php';

class AbsolutionModel extends SQLModel
{    
    public $SELECT_ABSOLUTION = "SELECT
        accounts.id as account_id,
        accounts.cedula_letter,
        accounts.cedula,
        CONCAT(accounts.surnames, ' ', accounts.names) as fullname,
        absolutions.id,
        absolutions.period,
        absolutions.reason,
        absolutions.created_at,
        MAX(absolution_details.created_at) as last_updated
        FROM
        accounts
        INNER JOIN absolutions ON absolutions.account = accounts.id
        LEFT JOIN absolution_details ON absolution_details.absolution = absolutions.id";

    public $SELECT_ABSOLUTION_DETAILS = "SELECT
        absolution_details.id,
        absolution_details.absolution,
        absolution_details.concept,
        absolution_details.created_at
        FROM
        absolution_details
        INNER JOIN absolutions ON absolutions.id = absolution_details.absolution";


    public function CreateAbsolution($data){
        $account = $data['account'];
        $period = $data['period'];
        $reason = $data['reason'];

        $sql = "INSERT INTO absolutions (account, period, reason) VALUES ($account, $period, '$reason')";
        return parent::DoQuery($sql);
    }

    public function GetAbsolutionById($id){
        $sql = $this->SELECT_ABSOLUTION . " WHERE absolutions.id = $id";
        return parent::GetRow($sql);
    }

    public function GetAbsolutions(){
        $sql = $this->SELECT_ABSOLUTION . " GROUP BY absolutions.id ORDER BY accounts.surnames, accounts.names";
        return parent::GetRows($sql, true);
    }

    /**
     * Retorna un array con los conceptos absueltos de un estudiante según su id y periodo
     */
    public function GetAcquittedMonthsOfStudent($id, $period){
        $sql = $this->SELECT_ABSOLUTION_DETAILS . " 
            INNER JOIN accounts ON accounts.id = absolutions.account
            WHERE
            accounts.id = $id AND
            absolutions.period = $period";

        $concepts = parent::GetRows($sql, true);

        $result = [];
        foreach($concepts as $concept){
            array_push($result, $concept['concept']);
        }

        return $result;
    }

    /**
     * Recibe un id de cuenta, concepto de absolvencia y periodo para retornar si el estudiante ya tiene absuelta dicho concepto
     */
    public function GetAbsolutionOfStudentOfPeriod($account, $period){
        $sql = $this->SELECT_ABSOLUTION . " WHERE 
            accounts.id = $account AND 
            absolutions.period = $period 
            GROUP BY absolutions.id";

        return parent::GetRow($sql);
    }

    public function StudentHasAbsolutionOnPeriod($account, $period){
        $sql = "SELECT
            accounts.id as account_id,
            accounts.cedula_letter,
            accounts.cedula,
            CONCAT(accounts.surnames, ' ', accounts.names) as fullname,
            absolutions.id,
            absolutions.period,
            absolutions.reason,
            absolutions.created_at
            FROM
            accounts
            INNER JOIN absolutions ON absolutions.account = accounts.id WHERE 
            accounts.id = $account AND 
            absolutions.period = $period
            GROUP BY
            absolutions.id";

        return parent::GetRow($sql);
    }

    public function GetAbsolutionConcepts($id){
        $sql = $this->SELECT_ABSOLUTION_DETAILS . " WHERE absolutions.id = $id GROUP BY absolution_details.id";
        $details = parent::GetRows($sql, true);

        $result = [];
        foreach($details as $detail){
            array_push($result, $detail['concept']);
        }

        return $result;
    }

    public function UpdateAbsolution($id, $data){
        $account = $data['account'];
        $period = $data['period'];
        $reason = $data['reason'];

        $sql = "UPDATE absolutions SET 
            account = $account, 
            period = $period, 
            reason = '$reason'
            WHERE
            id = $id";

        return parent::DoQuery($sql);       
    }

    public function UpdateAbolutionConcepts($id, $concepts){
        $this->DeleteConceptsOfAbsolution($id);

        $sql = "INSERT INTO absolution_details (absolution, concept) VALUES ";
        foreach($concepts as $concept){
            $sql .= "($id, '$concept'),";
        }
        $sql = trim($sql, ',');
        var_dump($sql);
        return parent::DoQuery($sql);
    }

    public function DeleteConceptsOfAbsolution($id){
        $sql = "DELETE FROM absolution_details WHERE absolution = $id";
        return parent::DoQuery($sql);
    }
}