<?php
require_once($template_ruta.'classes/class.bll.php');
// $dtEmpresa = '';
/* Variables disponibles
$pgweb - funciones para páginas web.
$dtEmpresa - arreglo con datos de la empresa.
$template_ruta - ruta de la plantilla.
*/

/*Inicialización de clase y varibles para elementos de la plantilla*/
	$secciones = new Secciones();
	$pageweb = new PageWeb();

	/*$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
	if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
		$rstSucursalEmpresa = $pgweb->getSucursal($dtEmpresa['IDEMPRESA']);
		if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
			$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
			$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
		}else{
			$idsucursalEmpresa = -1;
		}
	}*/

/*Credenciales openpay*/
	$rstCredOpenpay = $pageweb->getCredencialServicio($dtEmpresa['IDEMPRESA'],$idsucursalEmpresa,1);
	$idcredopenpay = $rstCredOpenpay['IDPROVEEDORPAGO'];
	$wppid = ($rstCredOpenpay['WPPID']!=NULL)?$rstCredOpenpay['WPPID']:'';
	$wppkeypublic = ($rstCredOpenpay['WPPKEYPUBLIC']!=NULL)?$rstCredOpenpay['WPPKEYPUBLIC']:'';



	$contact_information = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']:'';

	// Consulta de datos para selec de pagina web
	$CPOSTAL = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL']:'0';
	$ESTADO = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO']:'0';
	if ( $ESTADO > 0 ) {
		$resulSelectEstados= $pageweb->getDomEstados($ESTADO);
		$resulSelectMunicipios = $pageweb->getDomMunicipios($ESTADO,$CPOSTAL);
	}
	$MUNICIPIO = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO']:'0';
	if ($MUNICIPIO > 0) {
		$resulSelectColonias= $pageweb->getDomColonias($ESTADO, $MUNICIPIO, $CPOSTAL);
	}



	$resulSelectFormaPago= $pageweb->getFormasPago($dtEmpresa['IDEMPRESA']);

	if ($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == 1 && $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] > '0') {
		$datosSucursalInfo= $pageweb->sucursalEmpresaInformacion($dtEmpresa['IDEMPRESA'], $idsucursalEmpresa);
		$resultenviosmetodo = $pageweb->FormasDeEnviotabulador($datosSucursalInfo, $contact_information);
	}
	$step = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['step']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['step']:'contact_information';
	$usuario = ( isset($_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL']) )?$_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL']:'0';
	$seccion_formulario = ( isset($_GET['step']) )?$_GET['step']:'contact_information';
	$payment_method = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']:'';
	$PRODUCTOS = ( isset($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']) )?$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']:'';
	$TOTALES = ( isset($_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']) )?$_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']:'';
	$TIPOENTREGAINFO = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA']:'';
	switch ($seccion_formulario) {
		case 'contact_information':
			$form_seccion = $secciones->form_contacto($dtEmpresa, $contact_information, $resulSelectEstados, $resulSelectMunicipios, $resulSelectColonias, $step, $usuario);
			break;
		case 'shipping_method':
				$form_seccion = $secciones->form_envios($dtEmpresa, $contact_information, $step, $resultenviosmetodo);
				break;
		case 'payment_method':
				$form_seccion = $secciones->form_pago($dtEmpresa, $contact_information, $payment_method, $resulSelectFormaPago, $step);
			break;
		default:
			$form_seccion = $secciones->form_contacto($dtEmpresa, $contact_information, $resulSelectEstados, $resulSelectMunicipios, $resulSelectColonias, $step, $usuario);
			break;
	}
	$header_movil = $secciones->header_movil($dtEmpresa);
	$bar_resumen_movil = $secciones->bar_resumen_movil($TOTALES,$TIPOENTREGAINFO);
	$aside_html = $secciones->aside_html($PRODUCTOS, $TOTALES,$TIPOENTREGAINFO);
				// $form_seccion = $secciones->form_envio($dtEmpresa);
				// <!-- get select html -->

// 	print_r($resulSelectColonias) ;
// echo "<br>";
// print_r($resulSelectFormaPago) ;
					
					
// unset($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']['ENVIO']);

?>

<!DOCTYPE html>
<html lang="es" dir="ltr" class="no-js windows firefox desktop page--no-banner page--logo-main page--show page--show card-fields">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1">
		<meta name="viewport" content="width=device-width, initial-scale=1.0, height=device-height, minimum-scale=1.0, user-scalable=0">
		<meta name="referrer" content="origin">

		<title>Pantalla de pago</title>

		<meta data-browser="firefox" data-browser-major="76">
		<meta data-body-font-family="Source Sans Pro" data-body-font-type="google">
		<link rel="preload" href="<?php echo $template_ruta; ?>fonts/sourcesanspro_n4.woff2" as="font" type="font/woff2" crossorigin>
		<link rel="preload" href="<?php echo $template_ruta; ?>fonts/sourcesanspro_n6.woff2" as="font" type="font/woff2" crossorigin>
		<link rel="preload" href="<?php echo $template_ruta; ?>fonts/roboto_n4.woff2" as="font" type="font/woff2" crossorigin>
		<link rel="preload" href="<?php echo $template_ruta; ?>fonts/roboto_n5.woff2" as="font" type="font/woff2" crossorigin>
		<link rel="stylesheet" type="text/css" href="<?php echo $template_ruta; ?>css/style.css">


		<link rel="shortcut icon"  href="<?=$dtEmpresa['EMPPAGEICONO']?>">
		
		<!--[if lt IE 9]>
		<link rel="stylesheet" media="all" href="css/main_ie.css" />
		<![endif]-->
		<!--[if gte IE 9]><!-->
		<link rel="stylesheet" media="all" href="<?php echo $template_ruta; ?>css/main.css" />
		<link rel="stylesheet" media="all" href="<?php echo $template_ruta; ?>css/custom.css" />
		<link href="<?php echo $template_ruta; ?>css/select2.min.css" rel="stylesheet">
		<link href="<?php echo $template_ruta; ?>css/select2_bootstrap.css" rel="stylesheet">
		<!--<![endif]-->
		<script src="<?php echo $template_ruta; ?>js/custom.js" type="text/javascript"></script>
		<script src="<?php echo $template_ruta; ?>js/countries.js" crossorigin="anonymous"></script>
		<script src="<?php echo $template_ruta; ?>js/checkout.js" crossorigin="anonymous"></script>
		<!-- <script>window.ShopifyPaypalV4VisibilityTracking = true;</script> -->
		<script type="text/javascript">
			Shopify.clientAttributesCollectionEventName =
			"client_attributes_checkout";
			var DF_CHECKOUT_TOKEN = "09d615addbcc517298e0e429108c52e6";
		</script>
		<script id="__st">var __st={"a":21231605,"offset":-18000,"reqid":"135e8f8d-4b13-4155-9aa7-0c30b950d9fd","pageurl":"schutiqueshoes.com\/21231605\/checkouts\/09d615addbcc517298e0e429108c52e6?discount=","u":"565db0a4ed03","t":"checkout","offsite":1};</script>
			<meta id="in-context-paypal-metadata" data-shop-id="21231605" data-venmo-supported="false" data-environment="production" data-locale="es_ES" data-paypal-v4="true" data-currency="MXN">
		<link rel="stylesheet" href="<?php echo $urlRoot ?>component/jalert/jquery-confirm.min.css">
		<link rel="stylesheet" href="<?php echo $urlRoot ?>css/master.css">
	</head>
	
	<body>
		<!-- Pantalla de carga -->
		<div id="loader" class="">
			<div class="loaderBody"></div>
		</div>
		<?php 
			echo $header_movil; 
			echo $bar_resumen_movil;
		?>
		<div class="content" data-content>


			<div id="contenedor-page" class="wrap">
				<?php
					echo $form_seccion;
				?>
				<?php
					echo $aside_html;
				?>
			</div>
		</div>
		<script src="<?php echo $template_ruta; ?>js/jquery-3.5.1.min.js" type="text/javascript"></script>
		<script src="<?php echo $template_ruta; ?>js/select2.min.js" type="text/javascript"></script>
		<script src="<?php echo $template_ruta; ?>js/script.js" type="text/javascript"></script>

		<!-- Openpay -->
		<?php if($idcredopenpay!=NULL){ ?>
		<script type="text/javascript" src="https://openpay.s3.amazonaws.com/openpay.v1.min.js"></script>
		<script type="text/javascript" src="https://openpay.s3.amazonaws.com/openpay-data.v1.min.js"></script>

		<script type="text/javascript">
			$(document).ready(function() {

	            OpenPay.setId('<?php echo $wppid; ?>');
	            OpenPay.setApiKey('<?php echo $wppkeypublic; ?>');
	            OpenPay.setSandboxMode(true);
	            //Se genera el id de dispositivo
	            var deviceSessionId = OpenPay.deviceData.setup("finaliza_pedido", "deviceIdHiddenFieldName");
	        });
		</script>
		<?php } ?>

		<!-- scripts de configuracion general -->
		<script src="<?php echo $urlRoot; ?>js/config.js"></script>
		<script src="<?php echo $urlRoot; ?>js/master.js"></script>
		<script src="<?php echo $urlRoot; ?>component/jalert/jquery-confirm.min.js"></script>

		
	</body>
</html>
<?php 

 ?>