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
	$banner = $pgweb->getBanner($idempresa);
	if($banner==NULL){
		$banner = $secciones->defaultBanner();
	}
	/*$util->pre($banner);
	exit();*/
	$html_banner = $secciones->getSecciones($banner);

	/*Cuerpo de plantilla - Secciones*/
	foreach ($menu as $key_menu => $val_menu) {
		$seccion_art = $pgweb->getSeccionArt($val_menu['IDMENU']);
		
		if($seccion_art){
			$html_body = $html_body.$secciones->getSecciones($seccion_art);
		}
	}

	/*Footer*/
	$footer = $secciones->footer($dtEmpresa);
// }

?>

<!DOCTYPE html>
<html lang="es">
<head>

<title><?php echo $pagetitulo; ?></title>
<meta name="description" content="">
<meta name="author" content="">
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/bootstrap.min.css">
<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/animate.css">
<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/font-awesome.min.css">
<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/owl.theme.css">
<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/owl.carousel.css">
<!-- Main css -->
<link rel="stylesheet" href="<?php echo $template_ruta; ?>css/style.css">
<!-- Google Font -->
<link href='<?php echo $template_ruta; ?>css/Poppins.css' rel='stylesheet' type='text/css'>

<link rel="shortcut icon"  href="<?=$dtEmpresa['EMPPAGEICONO']?>">

<!-- Configuracion general -->
<link rel="stylesheet" href="<?php echo $urlRoot ?>component/jalert/jquery-confirm.min.css">
<link rel="stylesheet" href="<?php echo $urlRoot ?>css/master.css">
	<script async src="https://www.googletagmanager.com/gtag/js?id=UA-168991020-1"></script>
	<script>
  		window.dataLayer = window.dataLayer || [];
  		function gtag(){dataLayer.push(arguments);}
  		gtag('js', new Date());

  		gtag('config', 'UA-168991020-1');
	</script>
</head>
<body data-spy="scroll" data-offset="50" data-target=".navbar-collapse">
<!-- Pantalla de carga -->
<div id="loader" class="">
	<div class="loaderBody"></div>
</div>
<!-- =========================
     PRE LOADER       
============================== -->
<div class="preloader">
	<div class="sk-rotating-plane"></div>
</div>
<!-- =========================
     NAVIGATION LINKS     
============================== -->
<div class="navbar navbar-fixed-top custom-navbar" role="navigation">
	<div class="container">
		<?php echo $menuopciones; ?>
	</div>
</div>

<?php 
	/*Banner*/
	echo $html_banner;
	/*Secciones*/
	echo $html_body;

?>
		
<footer>
	<div class="container">
		
		<div class="row">

			<div class="col-md-12 col-sm-12">
				<p class="wow fadeInUp" data-wow-delay="0.6s">Copyright © <?php echo $pagetitulo; ?> | <?php echo $firmaEmpresa; ?></p>

					<?php echo $footer; ?>
					
			</div>
			
		</div>
	</div>
</footer>


<!-- Back top -->
<a href="#back-top" class="go-top"><i class="fa fa-angle-up"></i></a>


<!-- =========================
     SCRIPTS   
============================== -->


<script src="<?php echo $template_ruta; ?>js/jquery.js"></script>
<script src="<?php echo $template_ruta; ?>js/bootstrap.min.js"></script>
<script src="<?php echo $template_ruta; ?>js/jquery.parallax.js"></script>
<script src="<?php echo $template_ruta; ?>js/owl.carousel.min.js"></script>
<script src="<?php echo $template_ruta; ?>js/wow.min.js"></script>
<script src="<?php echo $template_ruta; ?>js/custom.js"></script>

<!-- scripts de configuracion general -->
<script src="<?php echo $urlRoot; ?>js/config.js"></script>
<script src="<?php echo $urlRoot; ?>js/master.js"></script>
<script src="<?php echo $urlRoot; ?>component/jalert/jquery-confirm.min.js"></script>

</body>
</html>