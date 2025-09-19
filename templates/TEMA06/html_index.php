<?php 
require_once($template_ruta.'classes/class.bll.php');

/* Variables disponibles
$pgweb - funciones para páginas web.
$dtEmpresa - arreglo con datos de la empresa.
$template_ruta - ruta de la plantilla.
$idsucursalEmpresa - Sucursal de la empresa.
*/

/*Inicialización de clase y varibles para elementos de la plantilla*/
$secciones = new Secciones();
$idempresa = $dtEmpresa['IDEMPRESA'];
$idtematipo = $dtEmpresa['IDTEMATIPO'];
$pagetitulo = $dtEmpresa['EMPPAGETITULO'];






$html_body='';
$resulEstados= $pgweb->getEstados();
$sucursalesEmpresa= $pgweb->getSucursalesEmpresa($dtEmpresa['IDEMPRESA']);

/*Construir banner*/

$tipoOrden='';
switch ($idOrdenamiento) {
	case 1:
		$tipoOrden='ASC';
		break;
	case 2:
		$tipoOrden='DESC';
		break;
}




$Sucursal = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
$menuImagenes = $pgweb->getGaleriaMenu($idempresa, $Sucursal);
if (empty($menuImagenes)) {
	$menuImagenes = $pgweb->getGaleriaMenu($idempresa);
}
//print_r($menuImagenes);
//echo $menuImagenes;







/*Footer*/
$footer = $secciones->footer($dtEmpresa);

?>
<!DOCTYPE html>
<html lang="es">
<head>
	<title><?php echo $pagetitulo; ?></title>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<meta http-equiv="X-UA-Compatible" content="IE=Edge">
	<meta name="viewport" content="width=device-width">
	<link href='<?php echo $template_ruta; ?>css/Ubuntu+Condensed.css' rel='stylesheet' type='text/css'>
	<link href="<?php echo $template_ruta; ?>css/style.css?<?php echo rand(); ?>" rel="stylesheet" type="text/css" media="all"/>
	<link href="<?php echo $template_ruta; ?>css/font-awesome.min.css" rel="stylesheet">
	<link href="<?php echo $template_ruta; ?>css/main.css" rel="stylesheet">
	<link href="<?php echo $template_ruta; ?>css/select2.min.css" rel="stylesheet">
	<link href="<?php echo $template_ruta; ?>css/select2_bootstrap.css" rel="stylesheet">
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/jquery-1.9.0.min.js"></script> 
	<script src="<?php echo $template_ruta; ?>js/jquery.openCarousel.js" type="text/javascript"></script>
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/easing.js"></script>
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/move-top.js"></script>
	
	<!-- Librerías para descripción de producto -->
	<script src="<?php echo $template_ruta; ?>js/easyResponsiveTabs.js" type="text/javascript"></script>
	<link href="<?php echo $template_ruta; ?>css/easy-responsive-tabs.css" rel="stylesheet" type="text/css" media="all"/>
   	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/etalage.css">
	<script src="<?php echo $template_ruta; ?>js/jquery.etalage.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/star-rating.js" type="text/javascript"></script>
	<!-- Librerías para descripción de producto -->
	


	<!-- Configuracion general -->
	<link rel="stylesheet" href="<?php echo $urlRoot ?>component/jalert/jquery-confirm.min.css">
	<link rel="stylesheet" href="<?php echo $urlRoot ?>css/master.css">
	<script async src="https://www.googletagmanager.com/gtag/js?id=UA-168991020-1"></script>
	

	<link rel="shortcut icon"  href="<?=$dtEmpresa['EMPPAGEICONO']?>">


	<link rel="stylesheet" href="<?php echo $urlRoot; ?>component/select2/css/select2.min.css" type="text/css">

	
	<!-- bin/jquery.slider.min.js -->
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/jshashtable-2.1_src.js"></script>
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/jquery.numberformatter-1.2.3.js"></script>

	<!-- CONTROL RANGO NUEVO -->

	<!-- SELECT 2 -->

	
	<!-- SELECT 2 -->
	<script>
  		window.dataLayer = window.dataLayer || [];
  		function gtag(){dataLayer.push(arguments);}
  		gtag('js', new Date());

  		gtag('config', 'UA-168991020-1');
	</script>

</head>

<body>
	<!-- Pantalla de carga -->
	<div id="loader" class="">
		<div class="loaderBody"></div>
	</div>

	<!------------End Header ------------>
       
    <div class="main">
    	<?php
    		foreach ($menuImagenes as $key => $value) {
    			$ruta = trim($value['VMGURLIMAGEN'], '..');
    			echo ' <div class="content imagenmenu">';
    			echo ' <img src="'.'/erpappV2/'.$ruta.'" alt="image" width="100%" height="auto"> ';
    			echo ' </div>';
    		}
    	?>
       

       
    </div>


	<div class="footer">
		<?php echo $footer; ?>
	</div>


	<!-- CONTROL RANGO PRECIOS -->
	 <script type="text/javascript" charset="utf-8">

    </script>

	<a href="#" id="toTop"> </a>
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/navigation.js"></script>

	<!-- scripts de configuracion general -->
	<script src="<?php echo $urlRoot; ?>component/select2/js/select2.js"></script>
	<script src="<?php echo $urlRoot; ?>js/config.js"></script>
	<script src="<?php echo $urlRoot; ?>js/master.js"></script>
	<script src="<?php echo $urlRoot; ?>component/jalert/jquery-confirm.min.js"></script>
	
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/funciones.js"></script>
</body>
</html>

