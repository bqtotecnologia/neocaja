<script>
    function ProductInCart(product){
        var inCart = false
        selectedProducts.forEach((cartProduct) => {
            if(cartProduct.code === product.code)
                inCart = true
        })

        return inCart
    }

    function GetPrettyCiphers(cipher){
        buffer = parseFloat(cipher).toFixed(2)
        var strCipher = String(buffer).replace('.', ',')
        var splits = strCipher.split(',')
        var intPart = splits[0]
        var decimalPart = splits[1]
        

        var finalStr = ''
        var positionCount = 0
        for(let i = intPart.length - 1; i >= 0; i--){
            var display = intPart[i]

            positionCount++
            if(positionCount === 4)
                display = display + '.'

            finalStr = display + finalStr
        }

        if(decimalPart !== undefined)
            finalStr = finalStr + ','  + decimalPart
        return finalStr
    }

    function GetImageAsBase64(imageInput){
        var reader = new FileReader();
        var file = imageInput.files[0];
        var base64Image = ''
        reader.readAsDataURL(file);
        console.log(reader)
        reader.onloadend = () => {
            base64Image = reader.result
        };
        
        return base64Image
    }

    function GetMonthNameByNumber(value) {
        return Object.keys(monthNumbersByName).find(key => monthNumbersByName[key] === value)
    }
</script>