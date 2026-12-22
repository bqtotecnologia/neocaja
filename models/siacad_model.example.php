<?php

include_once 'PGSQL_model.php';

/*
Este modelo se usa para consultar información del SIGEA
*/
class SiacadModel extends PGSQLModel
{
    public function __construct()
    {
        parent::SetInfo(
            '',    // server
            '',    // username
            '',    // password
            ''     // database
        );
    }

    // Retorna el id del periodo académico en curso
    public function GetCurrentPeriodo(){
        $sql = "SELECT * FROM periodos WHERE actual='TRUE'";
        return parent::GetRow($sql);
    }

    public function GetPeriods(){
        return parent::GetRows("SELECT * FROM periodos WHERE nombreperiodo LIKE '%-%' ORDER BY idperiodo DESC", true);
    }

    /**
     * Retorna todos los periodos en los que el estudiante ha estudiado
     */
    public function GetPeriodsOfStudent($cedula){
        $sql = "SELECT
            periodos.idperiodo,
            periodos.nombreperiodo,
            periodos.ordenperiodo,
            fechainicio,
            fechafin
            FROM 
            participantes
            INNER JOIN participantescarreras ON participantescarreras.cedula = participantes.cedula
            INNER JOIN matriculas ON matriculas.idparticipantescarrera = participantescarreras.idparticipantescarrera
            INNER JOIN periodos ON periodos.idperiodo = matriculas.idperiodo
            WHERE
            participantes.cedula = '$cedula'
            GROUP BY
            periodos.idperiodo
            ORDER BY
            periodos.idperiodo DESC";

        return parent::GetRows($sql, true);
    }

    public function GetPeriodoById($id){
        $sql = "SELECT * FROM periodos WHERE idperiodo=$id";
        return parent::GetRow($sql);
    }

    /**
     * Retorna los periodos según una lista de ids
     */
    public function GetPeriodsByIdList($idList, $as_dict = false){
        if(count($idList) === 0)
            return [];
        
        $ids = '';
        foreach($idList as $id){
            $ids .= $id . ', ';
        }

        $ids = trim($ids, ', ');
        $sql = "SELECT * FROM periodos WHERE idperiodo IN ($ids) ORDER BY fechainicio DESC";
        $periods = parent::GetRows($sql, true);

        if($as_dict === false)
            $result = $periods;
        else{
            foreach($periods as $period){
                $result[$period['idperiodo']] = $period;
            }
        }
        
        return $result;
    }

    /**
     * Recibe un string con una serie de nombres de periodos entre comillas y separados por comas
     * Los ordena por ordenperiodo
     */
    public function GetPeriodsByNames($names){
        $sql = "SELECT * FROM periodos WHERE nombreperiodo IN ($names) ORDER BY ordenperiodo ASC";
        return parent::GetRows($sql, true);
    }

    /**
     * Retorna los periodos en un array asociativo, si $nameDict los retorna como 'nombreperiodo' => periodo, sino 'idperiodo' => periodo
     */
    public function GetperiodsAsDict($nameDict = true){
        $sql = "SELECT * FROM periodos WHERE nombreperiodo LIKE '%-%' order by ordenperiodo DESC";
        $periods = parent::GetRows($sql);
        $result = [];

        foreach($periods as $period){
            if($nameDict)
                $result[$period['nombreperiodo']] = $period;
            else
                $result[$period['idperiodo']] = $period;

        }

        return $result;
    }

    public function GetPeriodoByName($name){
        $sql = "SELECT * FROM periodos WHERE nombreperiodo  = '$name'";
        return parent::GetRow($sql);
    }

    public function GetPeriodOfDate($date){
        $sql = "SELECT * FROM periodos WHERE '$date' BETWEEN fechainicio AND fechafin";
        return parent::GetRow($sql);
    }

    /**
     * Retorna una lista con los números de los meses que conforman el periodo
     * Si recibe $names = true retorna la lista de meses pero con los nombres en vez de los números
     */
    public function GerMonthsOfPeriodo($id, $names = false){
        $periodMonths = [];
        $target_period = $this->GetPeriodoById($id);
        $timezone = new DateTimeZone('America/Caracas');
        $startDate = new DateTime($target_period['fechainicio'], $timezone);
        $endDate = new DateTime($target_period['fechafin'], $timezone);
        
        while($startDate < $endDate){
            $month = intval($startDate->format('m'));

            if($names === false)
                array_push($periodMonths, $month);
            else
                array_push($periodMonths, $this->month_translate[strval($month)]);
            
            $startDate->modify('+1 month');
        }

        return $periodMonths;
    }

    // Obtiene una cédula y retorna el tipo de usuario junto a su registro
    public function GetUserTypeByCedula($cedula){
        $data = [];
        $student = $this->GetEstudianteByCedula($cedula);
        if($student !== false){
            $data = array(
                'role' => 'Estudiante',
                'data' => $student
            );
        }        

        include_once 'admin_model.php';
        $admin_model = new AdminModel();
        $admin = $admin_model->GetAdminByCedula($cedula);
        if($admin !== false){
            $data = array(
                'role' => $admin['role'],
                'data' => $admin,
            );
        }
        return $data;
    }

    public function GetEstudianteByCedula($cedula)
    {
        $sql = "SELECT
            participantes.cedula,
            participantes.nacionalidad,
            participantes.nombre1,
            participantes.nombre2,
            CONCAT(nombre1, ' ', nombre2) as nombres,
            CONCAT(apellido1, ' ', apellido2) as apellidos,
            participantes.apellido1,
            participantes.apellido2,
            participantes.direccion,
            participantes.telefonocontacto,
            carreras.nombrecarrera as carrera,
            secciones.nombreseccion as seccion,
            semestres.abreviado as semestre
            FROM 
            participantes
            INNER JOIN participantescarreras ON participantescarreras.cedula = participantes.cedula
            INNER JOIN matriculas ON matriculas.idparticipantescarrera = participantescarreras.idparticipantescarrera
            INNER JOIN inscripciones ON inscripciones.idmatricula = matriculas.idmatricula
            INNER JOIN secciones ON secciones.idseccion = inscripciones.idseccion
            INNER JOIN materiasperiodos ON materiasperiodos.idmateriaperiodo = secciones.idmateriaperiodo
            INNER JOIN materias ON materias.idmateria = materiasperiodos.idmateria
            INNER JOIN semestres ON semestres.idsemestre = materias.idsemestre
            INNER JOIN pensums ON pensums.idpensum = semestres.idpensum
            INNER JOIN carreras ON carreras.idcarrera = pensums.idcarrera
            WHERE
            participantes.cedula = '$cedula'";

        return parent::GetRow($sql);
    }

        /**
     * Retorna false si el estudiante no está activo en el periodo actual
     * De lo contrario retorna el nombre del estudiante
     */
    public function StudentIsActive($cedula){
        $sql = "SELECT
            participantes.nombre1
            FROM 
            participantes
            INNER JOIN participantescarreras ON participantescarreras.cedula = participantes.cedula
            INNER JOIN matriculas ON matriculas.idparticipantescarrera = participantescarreras.idparticipantescarrera
            INNER JOIN inscripciones ON inscripciones.idmatricula = matriculas.idmatricula
            INNER JOIN secciones ON secciones.idseccion = inscripciones.idseccion
            INNER JOIN materiasperiodos ON materiasperiodos.idmateriaperiodo = secciones.idmateriaperiodo
            INNER JOIN periodos ON periodos.idperiodo = materiasperiodos.idperiodo
            WHERE
            matriculas.matriculado = 'TRUE' AND
            inscripciones.inscrita = 'TRUE' AND
            periodos.actual = 'TRUE' AND
            participantes.cedula = '$cedula'";
        
        return parent::GetRows($sql);
    }  

    /**
     * Recibe un string con las cédulas de la siguiente forma "'123', '456', '789'"
     */
    public function GetStudentsByCedulaList(string $cedulas){
        $sql = "SELECT
            participantes.cedula,
            CONCAT(nombre1, ' ', nombre2) as nombres,
            CONCAT(apellido1, ' ', apellido2) as apellidos,
            carreras.nombrecarrera as carrera,
            secciones.nombreseccion as seccion,
            semestres.abreviado as semestre
            FROM 
            participantes
            INNER JOIN participantescarreras ON participantescarreras.cedula = participantes.cedula
            INNER JOIN matriculas ON matriculas.idparticipantescarrera = participantescarreras.idparticipantescarrera
            INNER JOIN inscripciones ON inscripciones.idmatricula = matriculas.idmatricula
            INNER JOIN secciones ON secciones.idseccion = inscripciones.idseccion
            INNER JOIN materiasperiodos ON materiasperiodos.idmateriaperiodo = secciones.idmateriaperiodo
            INNER JOIN materias ON materias.idmateria = materiasperiodos.idmateria
            INNER JOIN semestres ON semestres.idsemestre = materias.idsemestre
            INNER JOIN pensums ON pensums.idpensum = semestres.idpensum
            INNER JOIN carreras ON carreras.idcarrera = pensums.idcarrera
            WHERE
            participantes.cedula in ($cedulas)
            ORDER BY
            participantes.apellidos,
            participantes.nombres";

        return parent::GetRows($sql, true);
    }

    public function GetFOCs(){
        $sql = "SELECT
            codigomateria
            FROM
            materias
            WHERE
            codigomateria LIKE '%FOC-%'
            GROUP BY
            codigomateria
            ORDER BY
            codigomateria";

        return parent::GetRows($sql, true);
    }

    /**
     * Recibe cédula y periodo, retorna todos los FOCs que el estudiante ha inscrito y requiere pagar
     */
    public function StudentHasFOC($cedula, $period){
        $sql = "SELECT 
			codigomateria
            FROM 
            participantes,
            participantescarreras,
            pensums, matriculas,
            inscripciones,
            periodos,
            secciones,
            materiasperiodos,
            materias
            WHERE 
            participantes.cedula=participantescarreras.cedula AND
            participantescarreras.idparticipantescarrera=matriculas.idparticipantescarrera AND
            pensums.idpensum=participantescarreras.idpensum AND
            matriculas.idmatricula=inscripciones.idmatricula AND
            periodos.idperiodo=matriculas.idperiodo AND
            secciones.idseccion=inscripciones.idseccion AND
            materiasperiodos.idmateriaperiodo=secciones.idmateriaperiodo AND
            materias.idmateria=materiasperiodos.idmateria AND
            inscrita=TRUE AND
            matriculado=TRUE AND
            periodos.idperiodo=$period AND
            codigomateria IN ('FOC-100', 'FOC-200', 'FOC-300', 'FOC-400', 'FOC-500', 'FOC-600') AND
            participantes.cedula = '$cedula'
            ORDER BY
            codigomateria";

        // TODO: Retornar solo los FOCs que el estudiante deba pagar, implementar acá las consultas y/o la lógica de los FOCs acreditados
        return parent::GetRows($sql, true);
    }

    /**
     * Recibe la cédula de un estudiante y un periodo con sus datos, retorna si este merece que le cobren un mes adicional.
     * En ocasiones a los estudiantes regulares se les cobra los meses normales pero a los nuevo ingreso les cobran uno adicional (el que va antes del primer mes)
     * Lo mismo vale para los estudiantes de reincorporación en dicho periodo
     * Retorna true si cualquiera de las condiciones se cumple.
     */
    public function StudentRequireExtraMonth($cedula, $target_period){
        $add_extra_month = false;

        $student_is_new = $this->StudentIsNewOnPeriod($target_period, $cedula);
        if($student_is_new){
            // El estudiante es nuevo ingreso
            $add_extra_month = true;
        }

        return $add_extra_month;        
    }

    /**
     * Recibe un periodo de la base de datos y una cédula para saber si el estudiante es nuevo ingreso o no
     */
    public function StudentIsNewOnPeriod($period, $cedula){
        $period_id = $period['idperiodo'];
        $order = $period['ordenperiodo'];
        $sql = "SELECT 
            cedula
            FROM (
                SELECT 
                participantes.cedula
                FROM
                pensums, 
                participantes, 
                participantescarreras, 
                matriculas, 
                periodos
                WHERE 
                pensums.idpensum=participantescarreras.idpensum AND 
                participantes.cedula=participantescarreras.cedula AND 
                participantescarreras.idparticipantescarrera=matriculas.idparticipantescarrera AND 
                periodos.idperiodo=matriculas.idperiodo AND 
                periodos.idperiodo = $period_id AND 
                participantes.cedula = '$cedula' AND
                participantescarreras.idparticipantescarrera NOT IN 
                (
                    SELECT 
                    participantescarreras.idparticipantescarrera 
                    FROM 
                    pensums, 
                    participantes, 
                    participantescarreras, 
                    matriculas, 
                    periodos
                    WHERE 
                    pensums.idpensum=participantescarreras.idpensum AND 
                    participantes.cedula=participantescarreras.cedula AND 
                    participantescarreras.idparticipantescarrera=matriculas.idparticipantescarrera AND 
                    periodos.idperiodo=matriculas.idperiodo AND 
                    ordenperiodo < $order
                )
            ) AS sbcnlt";

        $exists = parent::GetRow($sql, true);
        return $exists !== false;
    }
}