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
$clasificacion =(isset($_GET['cl']))?$_GET['cl']:'';
$productomd5 =(isset($_GET['pd']))?$_GET['pd']:'';
$getAction =(isset($_GET['act']))?$_GET['act']:'';
$busqueda=(isset($_GET['sh']))?$_GET['sh']:'';
$colorMenu = 'menu-purple';
$tipoOrden='';
$htmlBannerSlider = '';
$muestraBannerSlider = 0;

$filtroPrecioMin=-1;
$filtroPrecioMax=10;
$filtroMarcas ='';
$marcasSeleccionadas ='';
$idMarcasSeleccionadas ='';
$idOrdenamiento ='';
$sliderRangoValue ='0;10';
$sliderRangoPrecioMin=0;
$sliderRangoPrecioMax=10;

$sesSliderPrecioMin=-1;
$sesSliderPrecioMax=-1;
$tipoCatalogo='';

if (!isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO'])) {
	$_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']='';
}

if (isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['IDORDEN'])) {
	$idOrdenamiento=$_SESSION[$_SISTEMA_SESION]['FILTROS']['IDORDEN'];
}
switch ($idOrdenamiento) {
	case 1:
	$tipoOrden='ASC';
	break;
	case 2:
	$tipoOrden='DESC';
	break;
}

if (isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ARRAYSELECCIONADOS']) || isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['QUERYFILTRO']) || isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ETIQUETAS'])) {
	$filtroMarcas =$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['QUERYFILTRO'];
	$marcasSeleccionadas =$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ETIQUETAS'];
	$idMarcasSeleccionadas =$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ARRAYSELECCIONADOS'];
}

/*Validar carrito de compras*/
$pgUsarCarrito = ($pgweb->SearchTemplateServicio($pgWebServicioPago,$pgEmpresaServicios)!=NULL)?1:0; 

$html_body='';
$resulEstados= $pgweb->getEstados();
$sucursalesEmpresa= $pgweb->getSucursalesEmpresa($dtEmpresa['IDEMPRESA']);

/*Construir banner*/
$banner=$secciones->banner($dtEmpresa, $_SESSION[$_SISTEMA_SESION], $sucursalesEmpresa, $idsucursalEmpresa,$pgUsarCarrito);

/*Construir menu*/
if($getAction=='cart'){
	$colorMenu = 'menu-orange';
}else if($productomd5!=''){
	$colorMenu = 'menu-blue';
}
$menuoptions = $pgweb->getMenuClasifica($idempresa);
//$pgweb->pre($menuoptions);
$menu=$secciones->menu($menuoptions,$templateServicioExtra,$pgDominioServicio,$colorMenu);


/*Construir cuerpo*/
if($getAction!=''){
	if($pgUsarCarrito==1){
		$html_body=$secciones->getAction($getAction,$idempresa,$_SESSION[$_SISTEMA_SESION],$resulEstados);
	}else{
		header("Location:/");
		exit();
	}
}else if($productomd5!=''){
	$rstProducto = $pgweb->getProducto($productomd5,$idempresa,$idsucursalEmpresa);
	$rstRelProductos = $pgweb->getProductosRelacionados($productomd5,$idempresa,$idsucursalEmpresa);

	$idClasificacion = $rstProducto['IDCLASIFICACION'];
	$nivelesNavegacion = $pgweb->getNivelesNavegacion($idempresa, $idClasificacion);

	$html_body=$secciones->product_preview($rstProducto, $nivelesNavegacion,$pgUsarCarrito);
	if(count($rstRelProductos)>0){
		$html_body=$html_body.$secciones->relProducts($rstRelProductos);
	}

}else if($clasificacion!=''){

	$tipoCatalogo='clasficacion';
	if ($_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']!=$tipoCatalogo) {
		$_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']=$tipoCatalogo;
		$idMarcasSeleccionadas='';
		$filtroMarcas='';
		unset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']);
	}

	$rstMarcasEmpresa = $pgweb->getMarcasClasificacion($idempresa,$clasificacion,$idsucursalEmpresa);
	$rstProductosClasi = $pgweb->getProductosClasificacion($idempresa, $clasificacion,$idsucursalEmpresa, $tipoOrden, $filtroMarcas);


	$clasiNombre = $rstProductosClasi[0]['CLASIFICACION'];
	
	$idClasificacion = $rstProductosClasi[0]['IDCLASIFICACION'];

	if($clasificacion!=NULL){
		$nivelesNavegacion = $pgweb->getNivelesNavegacionMD5($idempresa,$clasificacion);
	}

	$catTitulo = 'PRODUCTO:';
	$html_body=$secciones->catalogos($rstProductosClasi,$nivelesNavegacion,$catTitulo, $rstMarcasEmpresa, $idOrdenamiento, $idMarcasSeleccionadas, $sliderRangoValue);
}else if ($_GET['sh']) {
	/*Productos buscador*/
	$tipoCatalogo='buscador';
	if ($_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']!=$tipoCatalogo) {
		$_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']=$tipoCatalogo;
		$idMarcasSeleccionadas='';
		$filtroMarcas='';
		unset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']);
	}


	$clavesh = $_GET['sh'];
	$rstMarcasEmpresa = $pgweb->getMarcasProductosBuscador($idempresa,$clavesh,$idsucursalEmpresa);
	$rstProductosMasVendidos = $pgweb->getProductosBuscar($idempresa,$clavesh,$idsucursalEmpresa, $tipoOrden, $filtroMarcas, $filtroPrecioMin, $filtroPrecioMax);

	$clasiNombre[0]['CLASIFICACION'] = $clavesh;
	$catTitulo = 'Resultado de:';
	$html_body=$secciones->catalogos($rstProductosMasVendidos,$clasiNombre,$catTitulo, $rstMarcasEmpresa, $idOrdenamiento, $idMarcasSeleccionadas, $sliderRangoValue);
}else{
	/*productos inicio*/
	$tipoCatalogo='masvendidos';
	if ($_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']!=$tipoCatalogo) {
		$_SESSION[$_SISTEMA_SESION]['FILTROS']['TIPOCATALOGO']=$tipoCatalogo;
		$idMarcasSeleccionadas='';
		$filtroMarcas='';
		unset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']);
	}

	$rstMarcasEmpresa = $pgweb->getMarcasClasificacion($idempresa,$clasificacion,$idsucursalEmpresa);

	$rstProductosMasVendidos = $pgweb->getProductosInicio($idempresa, $clasificacion,$idsucursalEmpresa, $tipoOrden, $filtroMarcas);

	$clasiNombre[0]['CLASIFICACION'] = $filtroMarcas==''? 'Productos más vendidos': $marcasSeleccionadas;
	$catTitulo=$filtroMarcas==''?'PRODUCTO:': 'Marcas:';

	$html_body=$secciones->catalogos($rstProductosMasVendidos,$clasiNombre,$catTitulo, $rstMarcasEmpresa, $idOrdenamiento, $idMarcasSeleccionadas, $sliderRangoValue);

	/*Crear banner slider*/
	$bannerSlider = $pgweb->getBannerSlider($idempresa,$idsucursalEmpresa);
	if(count($bannerSlider)>0){
		$htmlBannerSlider=$secciones->bannerSlider($bannerSlider);
	}

	/*Crear marcas slider*/
	$marcasSlider = $pgweb->getMarcasSlider($idempresa);
	if(count($marcasSlider)>0){
		$htmlmarcasSlider=$secciones->marcasSlider($marcasSlider);
	}
}

/*Footer*/
$footer = $secciones->footer($dtEmpresa);

?>
<!DOCTYPE html>
<html lang="es">
<head>
	<title><?php echo $pagetitulo; ?></title>
	<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
	<meta http-equiv="X-UA-Compatible" content="IE=Edge">
	<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
	<link href='<?php echo $template_ruta; ?>css/Ubuntu+Condensed.css' rel='stylesheet' type='text/css'>
	<link href="<?php echo $template_ruta; ?>css/style.css?<?php echo rand(); ?>" rel="stylesheet" type="text/css" media="all"/>
	<link href="<?php echo $template_ruta; ?>css/font-awesome.min.css" rel="stylesheet">
	<link href="<?php echo $template_ruta; ?>css/main.css?<?php echo rand(); ?>" rel="stylesheet">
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

	<!--photoswipe cdn-->
	
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/photoswipe/4.1.1/photoswipe.min.css"> 
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/photoswipe/4.1.1/default-skin/default-skin.min.css"> 
	<!--owl carrucel-->
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/owl-carousel/1.3.3/owl.carousel.min.css">
	
	<!-- Librería para select buscador -->
	<script src="<?php echo $template_ruta; ?>js/select2.min.js" type="text/javascript"></script>

	<!-- Booststrap 4 -->
	<link rel="stylesheet" href="<?php echo $urlRoot ?>component/bootstrap/bootstrap-grid.min.css">

	<!-- Configuracion general -->
	<link rel="stylesheet" href="<?php echo $urlRoot ?>component/jalert/jquery-confirm.min.css">
	<link rel="stylesheet" href="<?php echo $urlRoot ?>css/master.css?<?php echo rand(); ?>">
	<script async src="https://www.googletagmanager.com/gtag/js?id=UA-168991020-1"></script>
	

	<link rel="shortcut icon"  href="<?=$dtEmpresa['EMPPAGEICONO']?>">


	<!-- CONTROL RANGO NUEVO -->
	<!-- <link rel="stylesheet" href="<?php echo $urlRoot; ?>component/jslider/css/jslider.css" type="text/css">
	<link rel="stylesheet" href="<?php echo $urlRoot; ?>component/jslider/css/jslider.blue.css" type="text/css">
	<link rel="stylesheet" href="<?php echo $urlRoot; ?>component/jslider/css/jslider.plastic.css" type="text/css">
	<link rel="stylesheet" href="<?php echo $urlRoot; ?>component/jslider/css/jslider.round.css" type="text/css">
	<link rel="stylesheet" href="<?php echo $urlRoot; ?>component/jslider/css/jslider.round.plastic.css" type="text/css"> -->
	<!-- end -->
	<!-- <link rel="stylesheet" href="<?php echo $urlRoot; ?>component/select2/css/select2.min.css" type="text/css"> -->

	
	<!-- bin/jquery.slider.min.js -->
	<!-- <script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/jshashtable-2.1_src.js"></script>
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/jquery.numberformatter-1.2.3.js"></script>
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/tmpl.js"></script>
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/jquery.dependClass-0.1.js"></script>
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/draggable-0.1.js"></script>
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/jslider/js/jquery.slider.js"></script> -->
	<!-- CONTROL RANGO NUEVO -->

	<!-- SELECT 2 -->

	
	<!-- SELECT 2 -->
	<!-- <script>
		window.dataLayer = window.dataLayer || [];
		function gtag(){dataLayer.push(arguments);}
		gtag('js', new Date());

		gtag('config', 'UA-168991020-1');
	</script> -->

</head>

<body>
	<!-- Pantalla de carga -->
	<div id="loading">
  		<img id="loading-image" src="<?php echo $template_ruta; ?>images/loading.gif" alt="Loading..." />
	</div>

	<!-- barra de navegacion y banner -->
	<div class="header">
		<div class="wrap">
			<!-- logo e iconos -->
			<div class="header_top">
				<?php echo $banner; ?>
				<div class="clear"></div>
			</div>

		</div>
	</div>
	<!-- Barra de navegacion -->
	<?php echo $menu; ?>
	<!------------End Header ------------>

	<div class="main">
		<div class="content">

			<div class="content_bottom">
				<div class="wrap" id="contenedor-page">
					<?php echo $htmlBannerSlider; ?>
					<?php echo $html_body; ?>
					<?php echo $htmlmarcasSlider?>
				</div>
			</div>
		</div>
	</div>

	<div class="footer">
		<?php echo $footer; ?>
	</div>

	<!-- <div class="" style="background: grey">
		<div class="row">
			<div class="col-4">
				Hola mundo 1
			</div>
			<div class="col-4">
				Hola mundo 2
			</div>
			<div class="col-4">
				Hola mundo 3
			</div>
		</div>
	</div> -->

	<script type="text/javascript">
		$('.rg-input').on('blur', function(event){
			var PRECIOMIN= $('#rgPrecioMin').val();
			var PRECIOMAX= $('#rgPrecioMax').val();
			$("#Slider1").slider("value", PRECIOMIN, PRECIOMAX);
		});
	</script>
	<!-- CONTROL RANGO PRECIOS -->
	<script type="text/javascript" charset="utf-8">
		// var	sliderRangoPrecioMin=<?php echo $sliderRangoPrecioMin; ?>;
		// var	sliderRangoPrecioMax=<?php echo $sliderRangoPrecioMax; ?>;

		// var sliderRangoEscala=[];
		// var diferenciaRango=sliderRangoPrecioMax - sliderRangoPrecioMin;
		// var shortScala=diferenciaRango/5;

		// var sliderRangeTiempoEjecuta=null;
		// var ejecucionInicio=0;

	 //    $(document).ready(function(){
	 //    	$("#Slider1").slider(
	 //        { from: sliderRangoPrecioMin, 
	 //          to: sliderRangoPrecioMax, 
	 //          step: 1,
	 //          dimension: "&nbsp;$", 
	 //          skin: "round",
	 //          onstatechange: function( value ){
	 //          	ejecucionInicio=ejecucionInicio+1;
	 //            var valoresRango = value.split(";");
		// 		var PRECIOMIN=parseInt(valoresRango[ 0 ]);
	 //        	var PRECIOMAX=parseInt(valoresRango[ 1 ]);

	 //        	if (PRECIOMIN==PRECIOMAX) {
	 //        		var difMax=sliderRangoPrecioMax- PRECIOMAX;
	 //        		var difMin=PRECIOMIN- sliderRangoPrecioMin;
	 //        		isPointerAlaIzquierda=difMax>difMin;
  //       			$('.jslider_round').find('.jslider-pointer').each(function(indexCelda, elementCelda) {
		// 				isPointerTo=$(this).hasClass("jslider-pointer-to");
		// 				if (isPointerTo) {
		// 				$(this).css("z-index", (isPointerAlaIzquierda ? "2": "1"));
		// 				}else{
		// 				$(this).css("z-index", (isPointerAlaIzquierda ? "1": "2"));
		// 				}
		// 		    });
	 //            }

	 //        	$('#rgPrecioMin').val(PRECIOMIN);
	 //    		$('#rgPrecioMax').val(PRECIOMAX);


	 //            if (sliderRangeTiempoEjecuta!=null) {
	 //            	clearTimeout(sliderRangeTiempoEjecuta);
	 //            }
	 //            if (ejecucionInicio>2) {
		//             sliderRangeTiempoEjecuta=setTimeout(function(){ 
		//             	setFiltroRangoPrecios(PRECIOMIN, PRECIOMAX);
		//             }, 2000);
	 //            }
	 //          } 

	 //        });




	 //    });
	</script>
	<!-- CONTROL RANGO PRECIOS -->

	<script type="text/javascript">
		$(document).ready(function () {
			$('#horizontalTab').easyResponsiveTabs({
	            type: 'default', //Types: default, vertical, accordion           
	            width: 'auto', //auto or any width like 600px
	            fit: true   // 100% fit in a container
	        });

			var anchoPantalla=screen.width;
			var altoPantalla=screen.height;

			var anchoImage= anchoPantalla<768?320:450;
			var altoImage= anchoPantalla<768?320:450;

			$('#etalage').etalage({
				// thumb_image_width: 390,
				// thumb_image_height: 200,
				// source_image_width: 900,
				// source_image_height: 900,
				// show_hint: true,
					thumb_image_width: 315, // area de miniatura de imagen
					thumb_image_height: 260,
					source_image_width: 1200, // area de imagen ampliada
					source_image_height: 571,
					// zoom_area_width: 400, // cuadrito del zoom
					// zoom_area_height: 286,
					show_hint: true,
					click_callback: function(image_anchor, instance_id){
						alert('Callback example:\nYou clicked on an image with the anchor: "'+image_anchor+'"\n(in Etalage instance: "'+instance_id+'")');
					}
				});
			
			$().UItoTop({ easingType: 'easeOutQuart' });
		});
	</script>
	<a href="#" id="toTop"> </a>
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/navigation.js"></script>

	<!-- scripts de configuracion general -->
	<script src="<?php echo $urlRoot; ?>component/select2/js/select2.js"></script>
	<script src="<?php echo $urlRoot; ?>js/config.js"></script>
	<script src="<?php echo $urlRoot; ?>js/master.js"></script>
	<script src="<?php echo $urlRoot; ?>component/jalert/jquery-confirm.min.js"></script>
	<script src="<?php echo $urlRoot; ?>component/datatables/jquery.dataTables.js"></script>
	<!--owl carrusel-->
	<script src="https://cdnjs.cloudflare.com/ajax/libs/owl-carousel/1.3.3/owl.carousel.min.js"></script>
	<!--photoswipe js cdn-->
	
	<script src="https://cdnjs.cloudflare.com/ajax/libs/photoswipe/4.1.1/photoswipe.min.js"></script> 
    <script src="https://cdnjs.cloudflare.com/ajax/libs/photoswipe/4.1.1/photoswipe-ui-default.js"></script> 

	
	<script type="text/javascript" src="<?php echo $template_ruta; ?>js/funciones.js"></script>

	<!-- Banner Slider -->
	<script type="text/javascript" src="<?php echo $urlRoot; ?>component/bannerslider/slider.js"></script>
</body>
</html>

