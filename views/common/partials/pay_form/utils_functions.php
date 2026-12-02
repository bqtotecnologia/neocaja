<script>
    function GetProductByCode(code){
        var targetProduct = null
        productList.forEach((product) => {
            if(product.code === code)
                targetProduct = product
        })

        return targetProduct
    }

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

    const b64 = (buf) => btoa(String.fromCharCode(...new Uint8Array(buf)));
    const unb64 = (s) => Uint8Array.from(atob(s), (c) => c.charCodeAt(0));

    async function encrypt(key, text) {
        const iv = crypto.getRandomValues(new Uint8Array(12));
        const ct = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, key, new TextEncoder().encode(text));
        return { iv: b64(iv), ct: b64(ct) };
    }

    async function decrypt(key, { iv, ct }) {
        const pt = await crypto.subtle.decrypt({ name: "AES-GCM", iv: unb64(iv) }, key, unb64(ct));
        return new TextDecoder().decode(pt);
    }

    (async () => {
        const key = await crypto.subtle.generateKey({ name: "AES-GCM", length: 128 }, true, ["encrypt", "decrypt"]);
        const box = await encrypt(key, "Hello, World!");
        console.log(box.iv.length, box.ct.length);
        console.log(await decrypt(key, box));
    })()
</script>