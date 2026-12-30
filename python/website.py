from flask import Flask, jsonify
from config import config

import requests
import certifi
from bs4 import BeautifulSoup
from lxml import etree
import urllib3
import urllib3.contrib.pyopenssl
import ssl

'''
from selenium import webdriver

from selenium.webdriver.chrome.options import Options
''' 
import logging
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
from webdriver_manager.core.driver_cache import DriverCacheManager

USD_XPATH = "//*[@id='dolar']//strong"
EUR_XPATH = "//*[@id='euro']//strong"
BCV_URL = "https://www.bcv.org.ve/glosario/cambio-oficial"

def create_app():   
    app = Flask(__name__)
    app.config.from_object(config['development'])

    def NotFound(error):
        return jsonify({'success': False, 'message': 'Ruta no encontrada'}), 404
    
    # To know if the API are working
    @app.route('/')
    def NeocajaWorking():
        return 'Neocaja API working!'    

    # Extracting data directly from www.bcv.org    
    @app.route('/usd')
    def GetUsdValue():
        return GetValueDirectlyFromBCV(USD_XPATH)    

    @app.route('/usd2')
    def GetUsdValueWithSelenium():
        return GetValueDirectlyFromBCVWithSelenium() 
    
    @app.route('/eur')
    def GetEurValue():
        return GetValueDirectlyFromBCV(EUR_XPATH)    
    
    # Getting VES value (always 1.000)
    @app.route('/ves')
    def GetVesValue():        
        return jsonify({'success':True, 'result': '1.0000'}), 200    
    
    
    def FloatConvert(value:str):
        stripped = value.strip().replace(',', '.')
        splits = stripped.split('.')
        intPart = splits[0]
        floatPart = '0'

        if len(splits) > 1:
            floatPart = splits[1]

        floatPart = floatPart[0:4]
        while len(floatPart) < 4:
            floatPart += '0'

        return f'{intPart}.{floatPart}'

    def GetValueDirectlyFromBCVWithSelenium():
        logger = logging.getLogger("automation_pipeline")
        options = Options()
        #options.add_argument("--headless=new")
        options.add_argument("--disable-gpu")
        options.add_argument("--no-sandbox") 
        options.add_argument("--disable-dev-shm-usage")
        #options.add_argument("--remote-debugging-port=9222")
        #options.add_argument("--window-size=1920,1080")
        #cache_manager = DriverCacheManager(root_dir="/opt/app/driver_cache")
        cache_manager = DriverCacheManager(root_dir=".")
        driver_path = ChromeDriverManager(cache_manager=cache_manager).install()
        service = Service(
            executable_path=driver_path,
            #log_output="/var/log/app/chromedriver_service.log"
            log_output="C:/xampp/htdocs/neocaja/python/chromedriver_service.log"
        )

        result = ''
        try:
            driver = webdriver.Chrome(service=service, options=options)
            logger.info("Browser session instantiated successfully.")
            driver.get(BCV_URL)
            result =FloatConvert(driver.find_element(By.XPATH, USD_XPATH).text)
            driver.quit()
        except Exception as execution_error:
            result = f"Failed to initialize browser: {execution_error}"

        result = {'success': True, 'result': result}
        return jsonify(result), 200   

            
    def GetValueDirectlyFromBCV(xpath):
        success = False
        urllib3.contrib.pyopenssl.inject_into_urllib3()
        #http = urllib3.PoolManager(
            #cert_reqs='CERT_REQUIRED', # Force certificate check.
            #ca_certs=certifi.where(), # Path to the Certifi bundle.
            #)
        
        #response = http.request('GET', 'https://www.bcv.org.ve/glosario/cambio-oficial')
        #response = urllib3.request("GET", "https://www.bcv.org.ve/glosario/cambio-oficial")

        response = requests.get('https://www.bcv.org.ve/glosario/cambio-oficial', verify=certifi.where()) # production
        # For local testing comment the previous line and uncomment the next one
        #response = requests.get('https://www.bcv.org.ve/glosario/cambio-oficial', verify=False) # development
        soup = BeautifulSoup(response.data, 'lxml')
        tree = etree.fromstring(str(soup), parser=etree.HTMLParser())
        target_element = tree.xpath(xpath)

        result = 'Vacío'
        try:
            if target_element:
                text_content = target_element[0].text
                result = FloatConvert(text_content)
                success = True
        except Exception:
            result = 'XPATH erróneo. Contacte al personal de tecnología'
            
        result = {'success': success, 'result': result}
        return jsonify(result), 200    

    app.register_error_handler(404, NotFound)

    return app


    '''
    ###################################################################################
    # Getting data from PyDolarVenezuela API
    @app.route('/usd')
    def GetUsdValue():
        response = Pydolarve('usd')
        return jsonify(response), 200
    
    @app.route('/eur')
    def GetEuroValue():
        response = Pydolarve('eur')
        return jsonify(response), 200

    def Pydolarve(coin):
        state = True
        params = {
            "currency": coin,
            "rounded_price": False
        }
        try:
            response = requests.get("https://pydolarve.org/api/v2/tipo-cambio", params=params)        
            json = response.json()
            result = json['price']
            result = FloatConvert(str(result))

        except Exception as e:
            result = str(e)
            state = False

        return {'success': state, 'result': result}
    '''