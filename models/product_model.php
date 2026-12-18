<?php
include_once 'SQL_model.php';

class ProductModel extends SQLModel
{ 
    private $SELECT_TEMPLATE = "SELECT 
        pr.id,
        pr.name,
        pr.help,
        pr.remotable,
        pr.active,
        pr.created_at as product_created_at,
        ph.id as history_id,
        ph.price,
        ph.created_at as price_created_at,
        product_categories.id as category_id,
        product_categories.name as category
        FROM
        products pr
        INNER JOIN product_categories ON product_categories.id = pr.category
        LEFT JOIN product_history ph ON ph.product = pr.id AND ph.current = 1 ";

    public $SELECT_CATEGORIES = "SELECT
        product_categories.id,
        product_categories.name,
        product_categories.created_at
        FROM
        product_categories";

    public function CreateProduct($data){
        $name = $data['name'];
        $help = $data['help'];
        $active = $data['active'];
        $category = $data['category'];

        $sql = "INSERT INTO products (name, help, active, category) VALUES ('$name', '$help', $active, $category)";
        $created = parent::DoQuery($sql);

        if($created === false) 
            $result = false;
        else
            $result = $this->GetProductByName($name);

        return $result;
    }

    public function CreateCategory($data){
        $name = $data['name'];

        $sql = "INSERT INTO product_categories (name) VALUES ('$name')";
        return parent::DoQuery($sql);
    }

    public function GetAllProducts(){
        $sql = $this->SELECT_TEMPLATE . " ORDER BY pr.name";
        return parent::GetRows($sql, true);
    }

    public function GetProductsOfCategory($id){
        $sql = $this->SELECT_TEMPLATE . " WHERE pr.category = $id";
        return parent::GetRows($sql, true);
    }

    public function GetCategories(){
        $sql = $this->SELECT_CATEGORIES . " ORDER BY product_categories.name";
        return parent::GetRows($sql, true);
    }

    public function GetCategoryById($id){
        $sql = $this->SELECT_CATEGORIES . " WHERE id = $id";
        return parent::GetRow($sql);
    }

    public function GetCategoryByName($name){
        $sql = $this->SELECT_CATEGORIES . " WHERE name = '$name'";
        return parent::GetRow($sql);
    }

    public function GetActiveProducts(){
        $sql = $this->SELECT_TEMPLATE . " WHERE pr.active = 1 ORDER BY pr.name";
        return parent::GetRows($sql, true);
    }

    public function GetProduct($id){
        $sql = $this->SELECT_TEMPLATE . " WHERE pr.id = '$id'";
        return parent::GetRow($sql);
    }

    public function GetProductByName($name){
        $sql = $this->SELECT_TEMPLATE . " WHERE pr.name = '$name'";
        return parent::GetRow($sql);
    }

    public function GetRemotableProducts(){
        $sql = $this->SELECT_TEMPLATE . " WHERE pr.remotable = 1 GROUP BY pr.id ORDER BY pr.name";
        return parent::GetRows($sql, true);
    }

    public function GetRemotableProductsAsList(){
        $products = $this->GetRemotableProducts();

        $result = [];
        foreach($products as $product){
            $result[$product['name']] = $product;
        }

        return $result;
    }

    public function GetProductByNameBeforeDate($name, $date){
        $base_query = "SELECT 
            pr.id,
            pr.name,
            pr.help,
            pr.active,
            pr.created_at as product_created_at,
            ph.id as history_id,
            ph.price,
            ph.created_at as price_created_at
            FROM
            products pr
            INNER JOIN product_history ph ON ph.product = pr.id
            WHERE ";


        $sql = $base_query . "
            ph.created_at <= '$date' AND
            pr.name = '$name'
            ORDER BY
            ph.created_at DESC
            LIMIT 1";

        $product = parent::GetRow($sql);
        if($product === false){
            $sql = $base_query . "
                ph.created_at > '$date' AND
                pr.name = '$name'
                ORDER BY
                ph.created_at ASC
                LIMIT 1";

            $product = parent::GetRow($sql);
        }

        return $product;
    }       

    public function GetProductHistory($productId){
        return parent::GetRows("SELECT * FROM product_history WHERE product = $productId ORDER BY created_at DESC", true);
    }

    public function GetPayableProductsOfStudent($target_account, $periods){
        include_once 'invoice_model.php';
        $invoice_model = new InvoiceModel();

        $productDict = $this->GetRemotableProductsAsList();
        $productList = [];
        $periods = array_reverse($periods);
        foreach($periods as $period){
            $debt = $invoice_model->GetDebtOfAccountOfPeriod($target_account['id'], $period['idperiodo']);
            $fullMonthPrice = $debt['monthly_price'];

            $monthNames = [];
            foreach($debt['months']['detail'] as $month => $price)
                array_push($monthNames, $month);

            $to_add = [];

            /*
                Debido a que pueden pagar más de un FOC por periodo, tenemos que contar cuantas materias de FOC tiene inscritas.
                Luego buscar cuántos FOCs ha pagado o este periodo.
            */
            foreach($debt['foc'] as $signature => $to_pay){
                if($to_pay === 0) // No requiere pagar este FOC
                    continue;

                // Por cada FOC que debe pagar, le agregamos el FOC respectivo
                $productName = 'FOC';
                
                $to_add = [
                    'id' => intval($productDict[$productName]['history_id']),
                    'price' => $to_pay,
                    'period' => $period['nombreperiodo'],
                    'month' => '',
                    'name' => $signature,    
                    'help' => $productDict[$productName]['help'],
                    'simple' => 0,
                ];
                array_push($productList, $to_add);
                $to_add = [];
            }
            
            foreach($monthNames as $month){   
                // Luego las diferencias de mensualidad
                if(isset($debt['retard']['detail'][$month])){
                    $retardPrice = $debt['retard']['detail'][$month];
                    $productName = 'Diferencia Mensualidad';
                    $to_add = [
                        'id' => intval($productDict[$productName]['history_id']),
                        'price' => $retardPrice,
                        'period' => $period['nombreperiodo'],
                        'month' => $month,
                        'name' => $productName,
                        'help' => $productDict[$productName]['help'],
                        'simple' => 0
                    ];
                    array_push($productList, $to_add);
                    $to_add = [];
                }

                // Luego las mensualidades y saldo mensualidad
                $monthPrice = $debt['months']['detail'][$month];
                if($monthPrice < $fullMonthPrice)
                    $productName = 'Saldo Mensualidad';
                else
                    $productName = 'Mensualidad';

                $to_add = [
                    'id' => intval($productDict[$productName]['history_id']),
                    'price' => $monthPrice,
                    'period' => $period['nombreperiodo'],
                    'month' => $month,
                    'name' => $productName,
                    'help' => $productDict[$productName]['help'],
                    'simple' => 0
                ];

                array_push($productList, $to_add);
                $to_add = [];
            }
        }

        // Se añaden los productos ajenos a mensualidades y FOC
        $remotable = $this->GetRemotableProducts();
        foreach($remotable as $pr){
            // Ignoramos las mensualidades y el FOC
            if(
                strpos($pr['name'], 'Mensualidad') !== false ||
                strpos($pr['name'], 'FOC') !== false
            )
                continue;

            $to_add = [
                'id' => $pr['history_id'],
                'price' => floatval($pr['price']),
                'period' => '',
                'month' => '',
                'name' => $pr['name'],
                'help' => $pr['help'],
                'simple' => 1
            ];
            array_push($productList, $to_add);
            $to_add = [];
        }
        
        return $productList;
    }

    public function ProductIsDeletable($id){
        $sql = "SELECT * FROM concepts WHERE product = $id";
        $exists = parent::GetRows($sql, true);
        return count($exists) === 0;
    }

    public function UpdateProduct($id, $data){
        $name = $data['name'];
        $help = $data['help'];
        $active = $data['active'];
        $category = $data['category'];

        $sql = "UPDATE products SET
            name = '$name',
            help = '$help',
            active = $active,
            category = '$category'
            WHERE
            id = $id";
        
        return parent::DoQuery($sql);
    }

    public function UpdateCategory($id, $data){
        $name = $data['name'];

        $sql = "UPDATE product_categories SET
            name = '$name'
            WHERE
            id = $id";
        
        return parent::DoQuery($sql);
    }

    public function UpdateProductPrice($price, $id){
        $disabled = $this->DisableAllPricesOfProduct($id);
        if($disabled === false)
            $result = false;
        else{
            $sql = "INSERT INTO product_history (product, price) VALUES ($id, '$price')";
            $result = parent::DoQuery($sql);
        }

        return $result;
    }

    public function DisableAllPricesOfProduct($id){
        $sql = "UPDATE product_history SET current = 0 WHERE product = $id";
        return parent::DoQuery($sql);
    }

    public function DeleteProduct($id){
        $sql = "DELETE FROM products WHERE id = $id";
        return parent::DoQuery($sql);
    }

    public function DeleteCategory($id){
        $sql = "DELETE FROM product_categories WHERE id = $id";
        return parent::DoQuery($sql);
    }
}