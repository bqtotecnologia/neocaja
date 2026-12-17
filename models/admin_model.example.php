<?php
include_once 'SQL_model.php';

class AdminModel extends SQLModel
{ 
    private $ADMIN_SELECT = "SELECT
            roles.name as role,
            roles.id as role_id,
            admins.cedula,
            admins.name as name,
            admins.id as admin_id,
            admins.created_at,
            admins.active,
            admins.allow_credit_note,
            admins.allow_annull_invoice
            FROM
            admins
            INNER JOIN roles ON roles.id = admins.role ";

    /**
     * Crea un administrador y lo retorna
     */
    public function CreateAdmin(array $data){
        $cedula = $data['cedula'];
        $name = $data['name'];
        $role = $data['role'];
        $active = $data['active'];
        $allow_credit_note = $data['allow_credit_note'];
        $allow_annull_invoice = $data['allow_annull_invoice'];

        $sql = "INSERT INTO admins 
            (cedula, name, role, active, allow_credit_note, allow_annull_invoice) 
            VALUES 
            ('$cedula', '$name', '$role', $active, $allow_credit_note, $allow_annull_invoice)";

        $result = parent::DoQuery($sql);
        if($result === true){
            $result = $this->GetAdminByCedula($cedula);
        }

        return $result;
    }

    public function GetAdmins($include_super = false){
        $sql = $this->ADMIN_SELECT;

        if(!$include_super)
            $sql .= " WHERE roles.name != 'Super' AND roles.name != 'SENIAT'";

        return parent::GetRows($sql, true);
    }

    public function GetRoles(){
        $sql = "SELECT * FROM roles WHERE name != 'Super'";
        return parent::GetRows($sql);
    }

    public function GetFriendlyRoles(){
        $sql = "SELECT * FROM roles WHERE name != 'Super' AND name != 'Administrador'";
        return parent::GetRows($sql);
    }

    public function GetRoleById($id){
        return parent::DoQuery("SELECT * FROM roles WHERE id = $id");
    }

    public function GetAdminById($id){
        $sql = $this->ADMIN_SELECT . " WHERE admins.id = '$id'";
        return parent::GetRow($sql);
    }

    public function GetAdminByCedula($cedula){
        $sql = $this->ADMIN_SELECT . " WHERE admins.cedula = '$cedula'";
        return parent::GetRow($sql);
    }

    public function GetAdminByName($name){
        $sql = $this->ADMIN_SELECT . " WHERE admins.name = '$name'";
        return parent::GetRow($sql);
    }

    // Retorna true si el usuario coincide con el del super admin
    public function CheckSuperAdminUser($user){        
        $encrypted_user = sha1($user);
        $result = false;
        if ($encrypted_user === 'ca06df6dbcae22f932e9bab5b1aa589be0e27c38'){
            $result = $this->GetAdminByName('Administrador Definitivo');
        }

        if ($encrypted_user === '532c5ccad988980ec84319accfbd4a54ed9a82d6'){
            $result = $this->GetAdminByName('Usuario SENIAT');
        }
        return $result;
    }

    // Retorna true si las credenciales recibidas son del super admin
    public function CheckSuperAdminLogin($user, $password){
        $encrypted_user = sha1($user);
        return ($encrypted_user === 'ca06df6dbcae22f932e9bab5b1aa589be0e27c38' && $password === 'd7ec5e996531ed1dea7da51b27fba22a98185815');
    }

    public function CheckSENIATLogin($user, $password){
        $encrypted_user = sha1($user);
        return ($encrypted_user === '532c5ccad988980ec84319accfbd4a54ed9a82d6' && $password === 'd3e93ddceb753b830f4c28e33cc4149df80bbfeb');
    }

    public function UpdateAdmin($id, $data){
        $cedula = $data['cedula'];
        $name = $data['name'];
        $role = $data['role'];
        $active = $data['active'];
        $allow_credit_note = $data['allow_credit_note'];
        $allow_annull_invoice = $data['allow_annull_invoice'];

        $sql = "UPDATE admins SET 
            cedula = '$cedula', 
            name = '$name', 
            role = '$role', 
            active = $active,
            allow_credit_note = $allow_credit_note,
            allow_annull_invoice = $allow_annull_invoice
            WHERE id = $id";
        return parent::DoQuery($sql);
    }

    public function DeleteAdmin($id){
        $sql = "DELETE FROM admins WHERE id = $id";
        return parent::DoQuery($sql);
    }
}