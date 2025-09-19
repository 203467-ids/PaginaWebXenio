<?php
/**
 * 
 */
class Secciones
{
	//funcion que retorna el html de acurdo al tipo de seccion de la empresa
	function getSecciones($seccionArt){
		
			
		$htmlSeccion = '';
		$filtroDuplicados = array_unique($seccionArt); // filtrar para obtener una unica seccion
		
		foreach ($filtroDuplicados as $key_art => $val_art) {
			$secciontipo = $val_art['IDSECCIONTIPOUSO'];
			switch ($secciontipo) {
				case 2: /*seccion ERP*/
					$htmlSeccion=$htmlSeccion.$this->Principal($seccionArt);
					break;
				case 11: /*Diseño seccion planes*/
					$htmlSeccion=$htmlSeccion.$this->plans($seccionArt);
					break;
				
					$htmlSeccion=$htmlSeccion.'';
					break;
			}
		}

		return $htmlSeccion;
	}


	function Images($index=0){
		global $template_ruta;
		$imagen[0] = $template_ruta."images/transparent.png";
		$imagen[1] = $template_ruta."images/proMenun2.png";
		$imagen[2] = $template_ruta."images/funcionalidades.png";
		$imagen[3] = $template_ruta."images/fondo.png";
		$imagen[4] = $template_ruta."images/carusel/chicaMobil.png";
		$imagen[5] = $template_ruta."images/iconoXwhite.png";
		
		$imagen[6] = $template_ruta."images/devices.png";
		$imagen[7] = $template_ruta."images/logo-xenio.png";
		$imagen[8] = $template_ruta."images/logoBlancoXenio.png";
		$imagen[9] = $template_ruta."images/GS.png";
		$imagen[10]=$template_ruta."images/Compras-tienda-en-linea.png";
		$imagen[11]=$template_ruta."images/pagina-web.png";
		$imagen[12]=$template_ruta."images/POS.png";
		$imagen[13]=$template_ruta."images/iconoX.png";
		//erp
		$imagen[14]=$template_ruta."images/erp/bussines_man.png";
		$imagen[15]=$template_ruta."images/erp/lap_xenio.png";
		$imagen[16]=$template_ruta."images/erp/man-lap.png";
		$imagen[17]=$template_ruta."images/erp/success_guy.png";
		
		//icons erp
		$imagen[18]=$template_ruta."images/erp/icon_erp/produccion.png";
		$imagen[19]=$template_ruta."images/erp/icon_erp/recursos_h.png";
		$imagen[20]=$template_ruta."images/erp/icon_erp/egreso.png";
		$imagen[21]=$template_ruta."images/erp/icon_erp/admin.png";
		$imagen[22]=$template_ruta."images/erp/icon_erp/inventario.png";
		//MENU 
		$imagen[22]=$template_ruta."images/menu-digital/menu_celphones.png";
		//clientes
		$imagen[23] =$template_ruta."images/clientes/cliente1.png";
		$imagen[24] =$template_ruta."images/pagina_web/pw-s1.png";
		//falta imagen pw-s2

		return $imagen[$index];
	}

	function getUrlStore(){
		$root = explode(".",HOST_ROOT);
		$url = '';
		foreach ($root as $key_root => $val_root) {
			if($key_root==0){
				$url = ($val_root=='www')?$url.$val_root.".store.":$url."store.".$val_root.".";
			}else{
				$url = $url.$val_root.".";
			}
		}
		$url = HTTP_ROOT.trim($url,".");
		return $url;
	}
	
	//funcion para obtener el tipo de menu
	function getMenuPrincipal($opciones){
		$seccion='';
		$cabecera='';
		$lista='';
		$img='';
		$link='';
		$submenu='';
		$btn='';
		foreach($opciones as $key => $value ){
			if( empty($value['IDMENUPADRE'])  ){//SI LA OPCION DE MENU TIENE UN ID MENUPADRE VACIO ENTONCES ES UNA OPCION PADRE
				$img=($value['MENIMAGEN'] != null)? $value['MENIMAGEN']:$this-> Images(13);
				$link=($value['MENLINK'] != NULL)? $value['MENLINK']:"#".$vfopciones['IDMENUSECCION'];
				if($value['MENORDEN'] == 0){
					$btn='	<li>
								<button class="botton-log  btn btn-light mt-2 mb-2" href="'.$link.'"> '.$value['MENTITULO'].'</button>
							</li>
					';
				}elseif($value['MENORDEN'] == 1){
					
					$cabecera=$cabecera.'
					<a class="color-ul_top " href="'.$link.'" >
						<img src="'.$img.'" alt="" style=" width: auto; height: 29px;" class="display">
					</a>
					';
				}elseif($value['MENORDEN']==2){
					$cabecera=$cabecera.'
					<a href="'.$link.'">
					<i class="'.$value['MENICONO'].' display icon"  aria-hidden="true" ></i>
					</a> 
				
					';
				}elseif($value['MENORDEN'] ==3){
					$lista=$lista.'
					<li>
						<a class="hide-xenio" href="'.$link.'" >
							<img src="'.$img.'" alt="" style=" width: auto;
							height: 20px; ">
						</a>
					 </li>
					';
				}elseif($value['MENORDEN']>=4){
					$lista=$lista.'
					<li><a class=" " href="'.$link.'" >'.$value['MENTITULO'].'</a></li>
					';
				}
				$submenu=$this->submenu_op($opciones, $value['IDMENU']);
			
			}
			
		}
		$seccion=$seccion.'<nav class="navbar navbar-default navbar-fixed-top" role="navigation">
			<div class="top-container " style="">
				<div class="navbar-header">
					<button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#collapse-top-navbar">
						<span class="fa fa-bars fa-lg"></span>
					</button>'.$cabecera.'
				</div>
				<div class="navbar-header top_header_container">
					<div class="collapse navbar-collapse navbar-collapse2 top_header_container" id="collapse-top-navbar">
						<ul class="nav navbar-nav top_nav_container top_ul_containe">
							'.$lista.'
							'.$btn.'
						</ul>
					</div>
				</div>
			</div>
			<div class="container-fluid p-0">
				<!-- here goes chapternav -->
				'.$submenu.'

			</div>
		</nav>';
		
		return $seccion;
	}

	function submenu_op($opciones,$idPadre){
	
		$link='';
		$lista='';
		foreach($seccionArt as $key => $value ){
			if( $value['IDMENUPADRE'] == $idPadre){
				echo $options['MENTEXTO'];
					$link = "#".$options['IDMENUSECCION'];//agrega al variable link
					$lista=$lista.'
					<li class="chapternav-item chapternav-item-'.$options['MENTEXTO'].'">
						<a class="chapternav-link" href="'.$link.'">
							<figure class="chapternav-icon"></figure>
							<span class="chapternav-label" role="text">'.$options['MENTITULO'].'</span>
						</a>
					</li>
					';
			}
		}
		$seccion='
		<nav id="chapternav" class="chapternav with-paddles">
			<div class="chapternav-wrapper">
				<ul class="chapternav-items">
				'.$lista.'
				</ul>
			</div>
		</nav>';
		return $seccion;
	}

	function Principal($opciones){
		$seccion = '';
		$seccion = '
		
			';
			foreach($opciones as $key => $value) {

				if($key < 1) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(6);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
					<!--Seccion1-->
			        <div class="row-container mt-100">
						<div class=" text-center  mr-auto">
							<p class="txt-one mb-0"><strong>'.$titulo.'</strong></p>
							<p class="txt-gris txt-subtitle">Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce nec faucibus sem.</p>
							<a class="mr-5">'.$value['ARTTEXTO'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>
							<a class="ml-5">'.$value['ARTTEXTO2'].'<i class="ml-2 fSize '.$value['ARTBOOTSICON'].'" aria-hidden="true"></i></a>
						</div>
						<div class="animation-container col-container mr-auto">
						
								<img src="'.$urlImagen.'" class=" img-device-xenio">
							
							
							<div class="contenedor-animacion">
								<video class="video-story" autoplay="" playsinline="" muted="" loop="">
									<source src="https://www.w3schools.com/html/mov_bbb.mp4" type="video/mp4">
									
									<source src="https://youtu.be/VUlSkC1ydHQ" type="video/mp4">
									
								</video>
							</div>
							
						</div>
					</div>
					';
				}elseif ($key > 0 && $key <= 1) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(2);
					$urlImagen2 = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(5);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
						<!--ERP-->
						<div class="row-container  degradedBG mb-3 mr-ml">
							
							<div class="m-tb col-container ">
								<img src="'.$urlImagen.'" alt="" class="img">
							</div>
							<div class="mt-containerERP col-container mr-auto">
								<div class="row-tex ml-5">
									<img src="'.$urlImagen2.'" alt="" style="    width: 9%;
									height: 100%; " class="mt-image">
									<p class="txt-two ml-2 mb-0"><strong>'.$titulo.'</strong></p>
								</div>
								
									<h2 class="mt-0 ml-5 blue">'.$value['ARTSUBTITULO'].'</h2>
									<a href="'.$value['ARTLINK'].'" class="mr-3 ml-5 more-inf">'.$value['ARTTEXTO'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>

							</div>
						</div>
					';
				}elseif ($key > 1 && $key <= 2) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(5);
					$urlImagen2 = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(12);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
						<!--PUNTO DE VENTA-->
						<div class="grid-container-public mb-3"> 
						
							
							<div class="text-center card">
								<div class="row-tex ml-5" style="
								justify-content: center;">
										
									<img src="'.$urlImagen.'" alt="" style="    width: 6%;
									height: 100%; " class="mt-image">
									<p class="txt-one ml-3 mb-0"><strong>'.$titulo.'</strong></p>
								
								</div>
								<h2 class="mt-0 ml-5 blue">'.$value['ARTSUBTITULO'].'</h2>
								<a href="'.$value['ARTLINK'].'" class="mr-3 ml-5">'.$value['ARTTEXTO'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>
								<img src="'.$urlImagen2.'" alt="" class="img-public mt-5 mb-5">
							
							
					';
				}elseif ($key > 2 && $key <= 3) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(10);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
							</div>
							<div class="text-center  mr-auto card">
							
								<p class="txt-two mb-0 ml-5"><strong>'.$titulo.'</strong></p>
								<h2 class="mt-0 ml-5 blue">'.$value['ARTSUBTITULO'].'</h2>
								<a href="'.$value['ARTLINK'].'" class="mr-3 ml-5 more-inf">'.$value['ARTTEXTO'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>
							
								<img src="'.$urlImagen.'" alt="" class="img">
							</div>
						</div>
						<!--TIENDA EN LINEA-->
				
					';
				}elseif ($key > 3 && $key <= 4) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(5);
					$urlImagen2 = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(1);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
						<!--MENU DIGITAL-->
						<div class=" grey mb-3 row-container ">
							<div class=" text-center mt-containerPv col-container mr-auto">
								<div class="row-tex ml-5" style="justify-content: center;">
									<img src="'.$urlImagen.'" alt="" style="    width: 7%; height: 100%; " class="mt-image">
							
									<p class="txt-one ml-3 mb-0"><strong>'.$titulo.'</strong></p>	
								</div>
								<h2 class="mt-0 blue ml-5">'.$value['ARTSUBTITULO'].'</h2>
								<a href="'.$value['ARTLINK'].'" class="mr-3 ml-5">'.$value['ARTTEXTO'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>
							
							</div>
							<div class="m-tb  col-container">
								<img src="'.$urlImagen2.'" alt="" class="img">
							</div>

						</div>
					';
				}elseif ($key > 4 && $key <= 5) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(11);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
						<!--PAGINA WEB-->
						<div class="row-container   degradedBG mb-3">
							<div class="mt-containerPv col-container">
								<img src="'.$urlImagen.'" alt="" class="img-public m-webpage">
							</div>
							<div class=" text-left mt-containerERP col-container mr-auto">
								<p class="txt-two mb-0 ml-5"><strong>'.$titulo.'</strong> </p>
								<h2 class="mt-0 ml-5 blue">'.$value['ARTSUBTITULO'].'</h2>
								<a href="'.$value['ARTLINK'].'" class="mr-3 ml-5 more-inf">'.$value['ARTTEXTO'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>
							
							</div>

						</div>
					';
				}elseif ($key > 5 && $key <= 6) {
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->Images(9);
					$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"Titulo";
					$texto = ($value['ARTTEXTO']!=NULL)?htmlspecialchars_decode($value['ARTTEXTO']):"Texto";

					$seccion = $seccion.'
						<!--Seccion anuncio-->
						<div class="row-container mb-3">
							<div class="col-container text-center degradedBg-public p-5">
							<img src="'.$urlImagen.'" class="img-public">
							<h3 class="txt-two  "> <strong>'.$titulo.'</strong> </h3>
							<p class="mb-0 text-white"> '.$value['ARTSUBTITULO'].' </p>
							<p class="mb-0 text-white"> '.$value['ARTTEXTO'].' </p>
							<a class="mr-3 ml-5 more-inf">'.$value['ARTTEXTO2'].'<i class="'.$value['ARTBOOTSICON'].' fSize ml-2" aria-hidden="true"></i></a>
							 
							
							</div>
							<div class="col-container  ">
							</div>

						</div>
					';
				}

			}
			
			
		return $seccion;
	}
	function Giros(){
		$seccion = '';
		$seccion = '

		<!--Giros-->
		<div class="gp-100 text-center degradedBG mb-3 mt-container-100">
			<div class="mt-containerERP mb-20">
				<p class="txt-two mb-0"><strong>Software para diferentes giros de empresa</strong> </p>
			</div>
			<div class="container py-3">
				<div class="carousel slide" data-ride="carousel" data-interval="5000">
					<div class="carousel-inner">
						<div class="carousel-item active">
							<div class="row text-center">
								<div class="col-12 col-md-3">
									<i class="fa fa-utensils fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Restaurantes</h3>
								</div>
								<div class="col-12 col-md-3">
									<i class="fa fa-beer fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Bares</h3>
								</div>
								<div class="col-12 col-md-3">
									<i class="fa fa-truck fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Food Truck</h3>
								</div>
								<div class="col-12 col-md-3">
									<i class="fa fa-birthday-cake fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Pastelerías</h3>
								</div>
							</div>
						</div>
						<div class="carousel-item">
							<div class="row text-center">
								<div class="col-12 col-md-3">
									<i class="fa fa-cut fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Papelerías</h3>
								</div>
								<div class="col-12 col-md-3">
									<i class="fa fa-futbol fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Jugueterías</h3>
								</div>
								<div class="col-12 col-md-3">
									<i class="fa fa-shopping-basket fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Consumo local</h3>
								</div>
								<div class="col-12 col-md-3">
									<i class="fa fa-drumstick-bite fa-2x icons-giros mt-15"></i>
									<h3 class="mt-15 blue">Carnicerías</h3>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

		';
		return $seccion;
	}

	function Clientes(){
		$seccion = '';
		$seccion = '

		<!--Clientes-->
		<div class="gp-100 text-center mb-3 mt-container-100">
			<div class="mt-containerERP mb-20">
				<p class="txt-one mb-0"><strong>Clientes</strong> </p>
			</div>
			<div class="container py-3 img-clientes">
				<div class="carousel slide" data-ride="carousel" data-interval="5000">
					<div class="carousel-inner">
						<div class="carousel-item active">
							<div class="row text-center">
								<div class="col-12 col-md-4">
									<div class="mt-containerPv mt-15">
										<img src="'.$this->Images(23).'" alt="" class="img-public">
									</div>
									<h4 class="mt-15 blue">Frutty</h4>
								</div>
								<div class="col-12 col-md-4">
									<div class="mt-containerPv mt-15">
										<img src="'.$this->Images(23).'" alt="" class="img-public">
									</div>
									<h4 class="mt-15 blue">Imperial</h4>
								</div>
								<div class="col-12 col-md-4">
									<div class="mt-containerPv mt-15">
										<img src="'.$this->Images(23).'" alt="" class="img-public">
									</div>
									<h4 class="mt-15 blue">Sanguínea Mezcalería</h4>
								</div>
							</div>
						</div>
						<div class="carousel-item">
							<div class="row text-center">
								<div class="col-12 col-md-4">
									<div class="mt-containerPv mt-15">
										<img src="'.$this->Images(23).'" alt="" class="img-public">
									</div>
									<h4 class="mt-15 blue">Casa de los Bizcochos</h4>
								</div>
								<div class="col-12 col-md-4">
									<div class="mt-containerPv mt-15">
										<img src="'.$this->Images(23).'" alt="" class="img-public">
									</div>
									<h4 class="mt-15 blue">Punto Tuxtleco</h4>
								</div>
								<div class="col-12 col-md-4">
									<div class="mt-containerPv mt-15">
										<img src="'.$this->Images(23).'" alt="" class="img-public">
									</div>
									<h4 class="mt-15 blue">Grupo Hecang</h4>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

		';
		return $seccion;
	}

	

	function facebookPlugin($seccionArt){
		$secciones = '';
		$secciones = '
		<script type="text/javascript">
			var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();
			(function(){
				var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];
				s1.async=true;
				s1.src="https://embed.tawk.to/5de7fa42d96992700fcac4ac/default";
				s1.charset="UTF-8";
				s1.setAttribute("crossorigin","*");
				s0.parentNode.insertBefore(s1,s0);
		})();
		</script>';
		return $secciones;
	}

	
	function footer($footeropciones){
		global $firmaEmpresa;
		$codigoDePais=$footeropciones['EMPCODIGODEPAISWA'];
		$codigoDeArea=$footeropciones['EMPCODIGODEAREAWA'];
		$mensaje= urlencode($footeropciones['EMPMENSAJEWA']);
		$numeroWhatsapp=$footeropciones['EMPNUMEROWHATSAPP'];
		
		$urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
		$botonWhatsApp=is_null($footeropciones['EMPNUMEROWHATSAPP'])?'':'<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fa fa-whatsapp whatsapp-icon"></i></a>';
		/*fin boton de whatsapp*/

		$seccion = '';
		$seccion = '
		'.$botonWhatsApp.'
		<footer>
			<div class="container">
				<div class="social">
				
					'
					.($footeropciones['EMPFACEBOOK']==null?'':'<a href="'.$footeropciones['EMPFACEBOOK'].'"  target="_blank" class="scrollpoint sp-effect3" ><i class="fa fa-facebook fa-lg"></i></a>')
					.($footeropciones['EMPTWITTER']==null?'':'<a href="'.$footeropciones['EMPTWITTER'].'" target="_blank" class="oculto scrollpoint sp-effect3" ><i class="fa fa-twitter fa-lg"></i></a>')
					.($footeropciones['EMPYOUTUBE']==null?'':'<a href="'.$footeropciones['EMPYOUTUBE'].'" target="_blank" class="scrollpoint sp-effect3" ><i class="fa fa-youtube fa-lg"></i></a>')
					.($footeropciones['EMPINSTAGRAM']==null?'':'<a href="'.$footeropciones['EMPINSTAGRAM'].'" target="_blank" class="oculto scrollpoint sp-effect3" ><i class="fa fa-instagram fa-lg"></i></a>')
					.'
				</div>
				<div class="rights">
					<!-- <p>Copyright &copy; 2014</p> -->
					
					<a style="color: white; text-decoration: none;" >Copyright © '.$footeropciones['EMPPAGETITULO'].'  | '.$firmaEmpresa.'</a>
				</div>
			</div>
		</footer>  ';

		return $seccion;
	}
}
?>