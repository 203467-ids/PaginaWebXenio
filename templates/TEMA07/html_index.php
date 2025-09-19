<?php
require_once($template_ruta.'classes/class.bll.php');

/* Variables disponibles
$pgweb - funciones para páginas web.
$dtEmpresa - arreglo con datos de la empresa.
$template_ruta - ruta de la plantilla.
*/

/*Inicialización de clase y varibles para elementos de la plantilla*/
$secciones = new Secciones();
$idempresa = $dtEmpresa['IDEMPRESA'];
$idtematipo = $dtEmpresa['IDTEMATIPO'];
$pagetitulo = $dtEmpresa['EMPPAGETITULO'];

/*1 = onepage, 2 = multipage*/
// if($idtematipo==1){
	$html_body='';
	/*Menú de navegación*/
	$menu = $pgweb->getMenu_op($idempresa);
	$menuopciones = $secciones->menu_op($menu,$dtEmpresa,$templateServicioExtra,$pgDominioServicio);

	/*Banner*/
	$banner = $pgweb->getBannerCarrusel($idempresa);
	if($banner==NULL){
		$banner = $secciones->defaultBanner();
	}
	/*$util->pre($banner);
	exit();*/
	$html_banner = $secciones->getSecciones($banner);

	/*Cuerpo de plantilla - Secciones*/
	$girosEmpresa = $pgweb->getGirosEmpresa($idempresa);

	
	foreach ($menu as $key_menu => $val_menu) {
		$seccion_art = $pgweb->getSeccionArt($val_menu['IDMENU']);
		
		if($seccion_art){
			$html_body = $html_body.$secciones->getSecciones($seccion_art, $dtEmpresa, $girosEmpresa);
		}
	}

	/*Footer*/
	$footer = $secciones->footer($dtEmpresa);
	





?>

<!DOCTYPE html>
<html lang="es" class="no-js">
<head>
	<meta charset="UTF-8">
	<title><?php echo $pagetitulo; ?></title>

	
	<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
	<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
	<link rel="shortcut icon"  href="<?=$dtEmpresa['EMPPAGEICONO']?>">
	<!-- Bootstrap 3.3.2 -->
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/bootstrap.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/animate.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/font-awesome.min.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/slick.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>js/rs-plugin/css/settings.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/styles.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/font-awesome-4_7.min.css">

	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/modernizr.custom.32033.js"></script>

	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/domweb.css">
	<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/custom.css">

	
	<script type="text/javascript">var webloc='https://www.xenio.mx/web/webfiles';</script>
</head>
<body>
<div id="loader" class="">
	<div class="loaderBody"></div>
</div>
	<!-- Pluggin de chat online tawk.to -->
	<!--Start of Tawk.to Script-->
	
	<!--End of Tawk.to Script-->
	 <script type="text/javascript">

    var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();

    (function(){

    var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];

    s1.async=true;

    s1.src='https://embed.tawk.to/5de7fa42d96992700fcac4ac/default';

    s1.charset='UTF-8';

    s1.setAttribute('crossorigin','*');

    s0.parentNode.insertBefore(s1,s0);

    })();

    </script>
	<!-- Fin Pluggin de chat online tawk.to -->
	<!-- Pluggin de Facebook -->
	<div id="fb-root"></div>
	<script>(function(d, s, id) {
	  var js, fjs = d.getElementsByTagName(s)[0];
	  if (d.getElementById(id)) return;
	  js = d.createElement(s); js.id = id;
	  js.src = 'https://connect.facebook.net/es_ES/sdk.js#xfbml=1&version=v2.12';
	  fjs.parentNode.insertBefore(js, fjs);
	}(document, 'script', 'facebook-jssdk'));
	</script>
	<!-- Fin Pluggin de Facebook -->
	<div class="pre-loader">
		<div class="load-con">
			<div class="spinner">
			  <div class="bounce1"></div>
			  <div class="bounce2"></div>
			  <div class="bounce3"></div>
			</div>
		</div>
	</div>


	<header id="">
		<?php echo $menuopciones; ?>
		<div id="inicio"></div>
		<?php echo $html_banner; ?>
    </header>
		<?php 
	/*Secciones*/
	echo $html_body;
		// echo $btnwhatsapp;
		// echo $menuDigital;
		// echo $funcionalidades;
		// echo $seccionGiros;
		// echo $seccionClientes;

		// echo $seccionPlanes;
  //       echo $seccionContacto;
      echo $footer; ?>

<!-- ______________________________________________ -->
	<script src="<?php echo $template_ruta; ?>js/jquery-1.11.1.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/bootstrap.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/slick.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/placeholdem.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/rs-plugin/js/jquery.themepunch.plugins.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/rs-plugin/js/jquery.themepunch.revolution.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/waypoints.min.js"></script>
	<script src="<?php echo $template_ruta; ?>js/scripts.js"></script>
	<script>
		$(document).ready(function() {
			appMaster.preLoader();
		});
	</script>
	<!-- RESOURCE -->
	<script src="<?php echo $template_ruta; ?>js/domweb.js"></script>  
	<script src="<?php echo $template_ruta; ?>js/custom.js"></script>  
	<script src="<?php echo $template_ruta; ?>js/SweetAlert.js"></script>
	<script type="text/javascript">
		$(document).ready(function() {
			// showMsg(1, "hola");
			cargarDatosPage();
		});
	</script> 

	<!-- scripts de configuracion general -->
<script src="<?php echo $urlRoot; ?>js/config.js"></script>
<script src="<?php echo $urlRoot; ?>js/master.js"></script>
<script src="<?php echo $urlRoot; ?>component/jalert/jquery-confirm.min.js"></script>

</body>
</html>