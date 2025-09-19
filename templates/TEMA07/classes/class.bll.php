<?php
/**
 * 
 */
class Secciones
{
	function getSecciones($seccionArt, $dtEmpresa, $girosEmpresa){
		
		$htmlSeccion = '';
		$filtroDuplicados = array_unique($seccionArt); // filtrar para obtener una unica seccion
		// echo "<pre>";
		// print_r($filtroDuplicados);
		// echo "</pre>";
		foreach ($filtroDuplicados as $key_art => $val_art) {
			$secciontipo = $val_art['IDSECCIONTIPOUSO'];
			switch ($secciontipo) {
				case 1: /*Banner carrussel*/
					$htmlSeccion=$htmlSeccion.$this->bannerimg($seccionArt);
					break;
				case 6: /*Diseño seccion menu digital*/
					$htmlSeccion=$htmlSeccion.$this->seccionContacto($seccionArt, $dtEmpresa, $girosEmpresa);
					break;
				case 7: /*Diseño seccion menu digital*/
					$htmlSeccion=$htmlSeccion.$this->menuDigital($seccionArt);
					break;
				case 8: /*Diseño seccion funcionalidades xenio*/
					$htmlSeccion=$htmlSeccion.$this->funcionalidades($seccionArt);
					break;
				case 9: /*Diseñon seccion giros de empresas*/
					$htmlSeccion=$htmlSeccion.$this->seccionGiros($seccionArt);
					break;
				case 10: /*Diseño seccion clientes xenio*/
					$htmlSeccion=$htmlSeccion.$this->seccionClientes($seccionArt);
					break;
				case 11: /*Diseño seccion planes xenio*/
					$htmlSeccion=$htmlSeccion.$this->seccionPlanes($seccionArt);
					break;
				case 12: /*whatsapp boton*/
					$htmlSeccion=$htmlSeccion.$this->seccionFacturacion($seccionArt);
					break;

					$htmlSeccion=$htmlSeccion.'';
					break;
			}
		}

		return $htmlSeccion;
	}

	function elementosUnicos($array){
		$arraySinDuplicados = [];
		foreach($array as $indice => $elemento) {
			if (!in_array($elemento, $arraySinDuplicados)) {
				$arraySinDuplicados[$indice] = $elemento;
			}
		}
		return $arraySinDuplicados;
	}

	function defaultBanner(){
		global $template_ruta;
		$banner = array();
		$banner[0]['IDSECCIONTIPOUSO'] = 1;
		$banner[0]['ARTTITULO'] = 'Título banner';
		$banner[0]['ARTTEXTO'] = 'Texto banner';
		$banner[0]['ARTIMAGEN'] = NULL;
		return $banner;
	}

	function defaultImagen($index=0){
		global $template_ruta;
		$imagen[0] = $template_ruta."images/transparent.png";
		$imagen[1] = $template_ruta."images/proMenun2.png";
		$imagen[2] = $template_ruta."images/funcionalidades.png";
		$imagen[3] = $template_ruta."images/fondo.png";
		$imagen[4] = $template_ruta."images/carusel/chicaMobil.png";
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

	function menu_op($opciones,$dtEmpresa,$templateServicioExtra,$pgDominioServicio){
		global $httpRoot;
		$titulo = $dtEmpresa['EMPPAGETITULO'];
		$img = ($dtEmpresa['EMPPAGELOGO']!=NULL)?$dtEmpresa['EMPPAGELOGO']:"";
		$img2 = ($dtEmpresa['EMPPAGELOGO2']!=NULL)?$dtEmpresa['EMPPAGELOGO2']:"";
		if ($img == '' || $img2 == '') {
			$logo = '<a class="navbar-brand navtitulo" href="">'.$titulo.'</a>';
		}
		else{
			$titulo = '<img src="'.$img.'" alt="" class="logo logo1">
					<img src="'.$img2.'" alt="" class="logo logo2">';
			$logo = '<a class="navbar-brand" href="">'.$titulo.'</a>';
		}

		$seccion ='';
		$seccion ='

		<nav class="navbar navbar-default navbar-fixed-top" role="navigation">
			<div class="container">
				<!-- Brand and toggle get grouped for better mobile display -->
				<div class="navbar-header">
					<button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1">
						<span class="fa fa-bars fa-lg"></span>
					</button>
					'.$logo.'
				</div>
				<!-- Collect the nav links, forms, and other content for toggling -->
				<div class="collapse navbar-collapse" id="bs-example-navbar-collapse-1">
					<ul class="nav navbar-nav navbar-right">
						<li><a href="#" class="item-servicios" data-toggle="collapse" data-target="#collapse-top-navbar">Servicios</a></li>';
						foreach ($opciones as $key => $vfopciones) {
							$link = "";
							if($vfopciones['IDMENUSECCION']!=NULL){
								$link = "#".$vfopciones['IDMENUSECCION'];
								$target = '';
								$class = '';
							}else{
								if($vfopciones['MENLINK']!=NULL){
									$link = $vfopciones['MENLINK'];
									$target = 'target="_blank" ';
									$class = 'class="getApp" ';
								}
							}
							$seccion = $seccion .'<li><a '.$target.' href="'.$link.'" '.$class.'>'.$vfopciones['MENTITULO'].'</a></li>';
						}
						$subdominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".":"";
						$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
						foreach ($templateServicioExtra as $key_serv => $value_serv) {
							$url = ($value_serv['CWSPRINCIPAL']==1)?$httpRoot.$subdominio.$dominio:$httpRoot.$subdominio.$value_serv['CWSSERVICIO'].".".$dominio;
							$seccion = $seccion.'<li><a href="'.$url.'">'.$value_serv['CWSTITULO'].'</a></li>';
						}
					$seccion = $seccion.'</ul>
				</div>
			</div>
		</nav>
		';
		return $seccion;
	}

	function bannerimg($seccionArt){
		$seccion = '';
		$seccion = '
			<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
			<div class="tp-banner-container">
			<div class="tp-banner" >
				<ul>';
				$contador = 0;
				$marcador = 0;
				$datax = '';
				$baner = '';

				foreach ($seccionArt as $key => $value) {
					switch ($contador) {
						case 0:
							$datax = 'left';
						break;
						case 1:
							$datax = 'center';
						break;
						case 2:
							$datax = 'right';
						break;
					}
					if ($marcador == 0) {
						$contador++;
					} elseif ($marcador == 1) {
						$contador--;
					}
					if ($contador == 2) {
						$marcador = 1;
					} elseif ($contador == 0) {
						$marcador = 0;
					}

					$link = (!is_null($value['ARTLINK']))?'<a href="'.$value['ARTLINK'].'" class="btn btn-primary inverse btn-lg">Saber más</a>':'';
					$imageTransparent = $this->defaultImagen(0);
					$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->defaultImagen(4);
					$baner = $baner.'
						<li data-transition="'.($key==0?'fade':'zoomout').'" data-slotamount="7" data-masterspeed="1500" >
							<!-- MAIN IMAGE -->
							<img src="'.$imageTransparent.'"  alt="slidebg1"  data-bgfit="cover" data-bgposition="left top" data-bgrepeat="no-repeat">
							<!-- LAYERS -->
							<!-- LAYER NR. 1 -->
							

							<div class="tp-caption lfl fadeout hidden-xs"
								data-x="'.$datax.'"
								data-y="bottom"
								data-hoffset="30"
								data-voffset="50"
								data-speed="500"
								data-start="700"
								data-easing="Power4.easeOut">
								<img style="max-height: 600px;"  src="'.$urlImagen.'" alt="">
							</div>
							<div class="tp-caption lfl fadeout visible-xs"
								data-x="left"
								data-y="center"
								data-hoffset="100"
								data-voffset="0"
								data-speed="500"
								data-start="700"
								data-easing="Power4.easeOut">
								<img style="max-height: 600px;"  src="'.$urlImagen.'" alt="">
							</div>

							<div class="tp-caption large_white_bold sft" data-x="520" data-y="center" data-hoffset="0" data-voffset="-80" data-speed="500" data-start="1200" data-easing="Power4.easeOut">
								'.$value['ARTTITULO'].'<br><small>'.$value['ARTSUBTITULO'].'<small>
							</div>
							<div class="tp-caption large_white_light sfr" data-x="700" data-y="center" data-hoffset="0" data-voffset="-80" data-speed="500" data-start="1400" data-easing="Power4.easeOut">
								
							</div>
							<div class="tp-caption mediumlarge_light_white sft start" data-x="520" data-y="center" data-hoffset="0" data-voffset="0" data-speed="1000" data-start="1500" data-easing="Power4.easeOut">
								<br>'.$value['ARTTEXTO'].'<br>'.$value['ARTTEXTO2'].'
							</div>
							<div class="tp-caption large_white_light sfb" data-x="520" data-y="bottom" data-hoffset="0" data-voffset="0" data-speed="1000" data-start="1500" data-easing="Power4.easeOut">
								
							</div>
							<div class="tp-caption sfb hidden-xs" data-x="550" data-y="center" data-hoffset="0" data-voffset="85" data-speed="1000" data-start="1700" data-easing="Power4.easeOut">
								'.$link.'
							</div>
							<div class="tp-caption sfr hidden-xs" data-x="730" data-y="center" data-hoffset="0" data-voffset="85" data-speed="1500" data-start="1900" data-easing="Power4.easeOut">
								<!-- <a href="#getApp" class="btn btn-default btn-lg">GET APP</a> -->
							</div>
						</li>
					';
				}
				$seccion = $seccion.$baner;
				$seccion = $seccion.'</ul>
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

	function menuDigital($seccionArt){
		$imagen = (empty($seccionArt[0]['SECRUTAIMAGEN']) || $seccionArt[0]['SECRUTAIMAGEN'] == '')?$seccionArt[0]['ARTIMAGEN']:$seccionArt[0]['SECRUTAIMAGEN'];
		$urlImagen = ($imagen!=NULL)?FILE_ROOT.trim($imagen,'../'):$this->defaultImagen(2);
		$seccion = '';
		$seccion = '
		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<section id="about" class="fondo-blanco">
			<div class="container">
				<div class="section-heading scrollpoint sp-effect3">
					<h1>'.$seccionArt[0]['SECTITULO'].'</h1>
					<div class="divider"></div>
					<div class="row mt-5 ">
						<div class="col-md-7">
							<div class="descripcion-xenio">
								<ul>';
								foreach ($seccionArt as $key => $value) {
									$icono = (empty($value['ARTBOOTSICON']) || $value['ARTBOOTSICON'] == '')?'fa fa-check':$value['ARTBOOTSICON'];
									$seccion = $seccion.'<li> 
										<i class="fa-xenio '.$icono.' fa-2x"></i>
										<p>'.$value['ARTTITULO'].'</p>
									</li>';
								}
								$seccion = $seccion.'</ul>
							</div>
						</div>
						<div class="col-md-5 content-img-inicio">
							<img class="imagen-inicio" src="'.$urlImagen.'">
						</div>
					</div>
				</div>
			</div>
		</section>';

	return $seccion;
	}

	function funcionalidades($seccionArt){
		// $registros = count($seccionArt);
		$imagen = (empty($seccionArt[0]['SECRUTAIMAGEN']) || $seccionArt[0]['SECRUTAIMAGEN'] == '')?$seccionArt[0]['ARTIMAGEN']:$seccionArt[0]['SECRUTAIMAGEN'];
		$urlImagen = ($imagen!=NULL)?FILE_ROOT.trim($imagen,'../'):$this->defaultImagen(2);
		// echo $registros;
		$seccion1 = '';
		$seccion2 = '';
		$seccion3 = '';
		foreach ($seccionArt as $key => $value) {
			$icono = (empty($value['ARTBOOTSICON']) || $value['ARTBOOTSICON'] == '')?'fa fa-check':$value['ARTBOOTSICON'];
			if ($key <= 5) {
				$seccion1 = $seccion1.'
				<div class="media text-right feature">
					<a class="pull-right">
						<i class="'.$icono.' fa-2x"></i>
					</a>
					<div class="media-body">
						<h3 class="media-heading">'.$value['ARTTITULO'].'</h3>
					</div>
				</div>';
			} elseif ($key > 5 && $key <= 11) {
				$seccion2 = $seccion2.'
				<div class="media feature">
					<a class="pull-left">
						<i class="'.$icono.' fa-2x"></i>
					</a>
					<div class="media-body">
						<h3 class="media-heading">'.$value['ARTTITULO'].'</h3>
					</div>
				</div>';
			} else {
				$seccion3 = $seccion3.'
				<div class="col-md-3 col-sm-3 col-xs-6">
					<div class="about-item scrollpoint sp-effect2">
						<i class="'.$icono.' fa-2x"></i>
						<h3>'.$value['ARTTITULO'].'</h3>
					</div>
				</div>';
			}

		}
		$button = ($seccion3 != '')?'<button type="button" class="btn btn-primary btn-lg mt-5" data-toggle="modal" data-target="#modalFuncionalidades'.$seccionArt[0]['IDMENUSECCION'].'">
					 	Ver más
					</button>':'';
		$seccion = '
		<!-- Modal Giros -->
		<div class="modal fade"  id="modalFuncionalidades'.$seccionArt[0]['IDMENUSECCION'].'" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
			<div  class="modal-dialog modal-xl modal-dialog-scrollable" role="document">
				<div  class="modal-content">
		 	 		<div class="modal-header" align="center" >
						<div class="modal-header-row">
							<h2 class="header-text">'.$seccionArt[0]['SECTITULO'].'</h2>
							<button  type="button" class="btn-modal-close btn btn-secondary" data-dismiss="modal">X</button>
						</div>
					</div>
					<div class="modal-body">
						<section  class="about">
							<div class="inverse scrollpoint sp-effect3">
								<div class="divider"></div>
							</div>
							<div class="row my-5">
								'.$seccion3.'
							</div>
						</section>
		  			</div>
				</div>
			</div>
		</div>
		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<section id="features" class="fondo-gris">
			<div class="container">
				<div class="section-heading scrollpoint sp-effect3">
					<h1>'.$seccionArt[0]['SECTITULO'].'</h1>
					<div class="divider"></div>
					<p></p>
				</div>
				<div class="row">
					<div class="col-md-4 col-sm-4 scrollpoint sp-effect1">
						'.$seccion1.'
					</div>
					<div class="col-md-4 col-sm-4" >
						<img style="max-width: 250px;" src="'.$urlImagen.'" class="img-responsive scrollpoint sp-effect5" alt="">
					</div>
					<div class="col-md-4 col-sm-4 scrollpoint sp-effect2">
						'.$seccion2.'
					</div>
				</div>
				<div align="center" style="width: 100%">
					'.$button.'
				</div>
			</div>
		</section>
		';
		return $seccion;
	}


	function seccionGiros($seccionArt){
		// $registros = count($seccionArt);
		// echo $registros;
		$seccion1 = '';
		$seccion2 = '';
		foreach ($seccionArt as $key => $value) {
			$icono = (empty($value['ARTBOOTSICON']) || $value['ARTBOOTSICON'] == '')?'fa fa-check':$value['ARTBOOTSICON'];
			if ($key <= 7) {
				$seccion1 = $seccion1.'

				<div class="col-md-3 col-sm-3 col-xs-6">
					<div class="about-item scrollpoint sp-effect2">
						<i class="'.$icono.'  fa-2x"></i>
						<h3>'.$value['ARTTITULO'].'</h3>
						<!-- <p></p> -->
					</div>
				</div>';
			} else {
				$seccion2 = $seccion2.'
				<div class="col-md-3 col-sm-3 col-xs-6">
					<div class="about-item scrollpoint sp-effect2">
						<i class="'.$icono.' fa-2x"></i>
						<h3>'.$value['ARTTITULO'].'</h3>
					</div>
				</div>';
			}

		}
		$button = ($seccion2 != '')?'<button type="button" class="btn btn-primary btn-lg my-5" data-toggle="modal" data-target="#modalGiros'.$seccionArt[0]['IDMENUSECCION'].'">
					 	Ver más
					</button>':'';
		$seccion = '';
		$seccion = '
		<!-- Modal Giros -->
		<div class="modal fade"  id="modalGiros'.$seccionArt[0]['IDMENUSECCION'].'" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
	  		<div  class="modal-dialog modal-xl modal-dialog-scrollable" role="document">
				<div  class="modal-content">
		  			<div class="modal-header" align="center" >
						<div class="modal-header-row">
							<h2 class="header-text">'.$seccionArt[0]['SECTITULO'].'</h2>
							<button  type="button" class="btn-modal-close btn btn-secondary" data-dismiss="modal">X</button>
						</div>
					</div>
					<div class="modal-body">
						<section  class="about">
							<div class="inverse scrollpoint sp-effect3">
								<div class="divider"></div>
							</div>
							<div class="row my-5">
								'.$seccion2.'
							</div>
						</section>
					</div>
				</div>
			</div>
		</div>

		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<section id="about" class="fondo-blanco">
			<div class="container">
				<div class="section-heading scrollpoint sp-effect3">
					<h1>'.$seccionArt[0]['SECTITULO'].'</h1>
					<div class="divider"></div>
					<!-- <p>La solución de software para diferentes empresas</p> -->
				</div>
				<div class="row">
					'.$seccion1.'
				</div>
				<div align="center" style="width: 100%">
					'.$button.'
				</div>
			</div>
		</section>
		';
		return $seccion;
	}

	function subRecursivoclientes($seccionArt,  $idArticulo){
		$html = '';
		$htmlgiro = '';
		foreach ($seccionArt as $key => $value) {
			
			if((empty($value['IDARTPADRE']) || $value['IDARTPADRE'] == '') && empty($idArticulo)){
				$htmlempresa = '';
				$htmlgiro = '';
				$htmlgiro = $htmlgiro.'<div align="left" class="col-md-12">
					<ol class="breadcrumb">
						<li>
							<strong class="titulo-clientes breadcrumb-text">'.$value['ARTTITULO'].'</strong>
						</li>
					</ol>
				</div>';
				$htmlempresa = $this->subRecursivoclientes($seccionArt, $value['IDARTICULO']);
				$html = $html.$htmlgiro.$htmlempresa;
			}elseif (!empty($idArticulo) && $value['IDARTPADRE'] == $idArticulo) {
				$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->defaultImagen(3);
				$htmlgiro = '';
				$htmlempresa = '<div class="col-md-3">
					<div class="row card-body-modal animacion-zoom">
						<div class="">
							<img style="width: 100%;" src="'.$urlImagen.'" alt="" >
						</div>
						<div  class="col-md-12" style="background: #52B9B8;">
							<div align="center" class="review-comment-modal">
								<p>'.$value['ARTTITULO'].'</p>
							</div>
						</div>
					</div>
				</div>';
				$html = $html.$htmlgiro.$htmlempresa;
			}
		}
		// $html = $html.$htmlgiro.$htmlempresa;
		return $html;
	}

	function seccionClientes($seccionArt){
		
		$seccion1 = '';
		$seccion2 = '';
		$contador = 1;

		foreach ($seccionArt as $key => $value) {
			$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->defaultImagen(3);
			
			if (!empty($value['IDARTPADRE']) && $contador <= 4) {
				$seccion1 = $seccion1.'

				<div class="col-md-3   sp-effect3">
					<div class="review-filtering">
						<div class="review rollitin">
							<div class="row">
								<div class="col-md-12">
									<div class="review-person">
										<img style="height: 100px; width:  100px;" src="'.$urlImagen.'" alt="" class="img-responsive">
									</div>
								</div>
								<div class="col-md-12">
									<div align="center" class="review-comment">
										<p>'.$value['ARTTITULO'].'</p>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>';
				$contador++;
			} 
		}
		$seccion2 = $this->subRecursivoclientes($seccionArt);
		$button = ($seccion2 != '')?'<button type="button" class="btn btn-primary inverse btn-lg" data-toggle="modal" data-target="#exampleModal'.$seccionArt[0]['IDMENUSECCION'].'">
					 	Ver más
					</button>':'';
		$seccion = '';
		$seccion = '
		<div class="modal fade"  id="exampleModal'.$seccionArt[0]['IDMENUSECCION'].'" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
			<div  class="modal-dialog modal-xl modal-dialog-scrollable" role="document">
				<div  class="modal-content">
					<div class="modal-header" align="center">
						<div class="modal-header-row" >
							<h2 class="header-text">'.$seccionArt[0]['SECTITULO'].'</h2>
							<button type="button" class="btn-modal-close btn btn-secondary" data-dismiss="modal">X</button>
						</div>
					</div>
					<div class="modal-body">
						<section id="clientes-dark" >
							<div class="inverse scrollpoint sp-effect3">
								<div class="divider"></div>
							</div>
							<div class="row">
								<!-- giros -->
								'.$seccion2.'
								<!--fin giros -->
							</div>
						</section>
					</div>
				</div>
			</div>
		</div>



		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<section id="reviews" class="fondo-imagen-verde">
			<div class="container">
				<div class="section-heading inverse scrollpoint sp-effect3">
					<h1>'.$seccionArt[0]['SECTITULO'].'</h1>
					<div class="divider"></div>
					<p></p>
				</div>
				<div id="ItemsClientes" class="row">
					'.$seccion1.'
				</div>
				<div align="center" style="width: 100%">
					'.$button.'
				</div>
			</div>
		</section>
		';

	return $seccion;
	}


	function subRecursivoPlanes($seccionArt,  $idArticulo, $datosmodal, $color){
		$html = array();
		$tabla1 = '';
		$tabla2 = '';
		$modal = '';
		$contador = 1;
		foreach ($seccionArt as $key => $value) {
			$icono = (empty($value['ARTBOOTSICON']) || $value['ARTBOOTSICON'] == '')?'fa fa-check':$value['ARTBOOTSICON'];
			if ($contador < 12 && $value['IDARTPADRE'] == $idArticulo) {
				$tabla1 = $tabla1.'
				<tr>
					<td>
						<i style="color: '.$color.'" class="'.$icono.'"></i>
					</td>
					<td class="item-cantidad">
						'.$value['ARTTEXTO2'].'
					</td>
					<td>
						'.$value['ARTTEXTO'].'
					</td>
				</tr>';
				$contador++;
			}
		}
		foreach ($seccionArt as $key => $value) {
			$icono = (empty($value['ARTBOOTSICON']) || $value['ARTBOOTSICON'] == '')?'fa fa-check':$value['ARTBOOTSICON'];
			if ($contador >= 12 && $value['IDARTPADRE'] == $idArticulo) {
				$tabla2 = $tabla2.'
				<div class="col-md-6 item-funciones-modal" >
					<table class="table-price-modal">
						<tr>
							<td style="width: 20%;">
								<i style="color: '.$color.';" class="'.$icono.'  fa-2x"></i>
							</td>
							<td style="width: 25%; text-align: center;">
								<h4 class="item-cantidad">'.$value['ARTTEXTO2'].'</h4>
							</td>
							<td style="width: 50%">
								<h4 class="item-titulo">'.$value['ARTTEXTO'].'</h4>
							</td>
						</tr>
					</table>
				</div>';
			}
		}
		if (!empty($tabla2)) {
		$modal = '<div class="modal fade"  id="modalPlanes'.$idArticulo.'" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
			<div  class="modal-dialog modal-lg modal-dialog-scrollable" role="document">
				<div  class="modal-content">
		
					<div class="modal-header" style="background: '.$color.' !important;" align="center" >
						<div class="modal-header-row">
							<h2 class="header-text"><strong>'.$datosmodal[0].'</strong></h2>
							<button  type="button" class="btn-modal-close btn btn-secondary" data-dismiss="modal">X</button>
						</div>
					</div>
		
		
					<div class="modal-body">
						<div  class="about">
							<div class="inverse scrollpoint sp-effect3">
								<div class="divider"></div>
							</div>
							<div class="row">
								<div class="col-lg-12">
									<div class="mb-3 text-center">
										<p style="color: '.$color.'" class="">
											<strong style="font-size:35px">'.$datosmodal[1].'</strong> 
											<strong>'.$datosmodal[2].'</strong>
										</p>
										<strong style="color: '.$color.'">'.$datosmodal[3].'</strong><br>
									</div>
									<div class="panel-body">
										<div class="row tabla-funciones-modal">
											<div class="col-md-12">
												'.$tabla2.'
											</div>
										</div>
									</div>
								</div>
								<div class="col-md-12">
									<p align="justify">'.$seccionArt[0]['SECSUBTITULO'].'<br>
									'.$seccionArt[0]['SECTEXTO'].'</p>
								</div>  
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>';
		}
		$html['tabla1'] = $tabla1;
		$html['modal'] = $modal;
		return $html;
	}


	function seccionPlanes($seccionArt){
		// print_r($seccionArt);
		$seccion1 = '';
		$seccion2 = '';
		$seccionmodal = '';
		$boton = '';
		$theadFacturacion = '';
		$tbodyFacturacion = '';
		$contador = 1;
		$facTitulo = '';
		$facTexto = '';
		$color = '';

		$cursor = 0;
		$marcador = 0;
		$color = '';
		$baner = '';
			


		foreach ($seccionArt as $key => $value) {
			$seccion2 = '';
			$boton = '';
			if (empty($value['IDARTPADRE']) && $value['IDSECCIONTIPOUSO'] == 11) {
				switch ($cursor) {
					case 0:
						$color = '#a4a6a8';
					break;
					case 1:
						$color = '#3ccbda';
					break;
					case 2:
						$color = '#00c386';
					break;
				}
				if ($marcador == 0) {
					$cursor++;
				} elseif ($marcador == 1) {
					$cursor--;
				}
				if ($cursor == 2) {
					$marcador = 1;
				} elseif ($cursor == 0) {
					$marcador = 0;
				}
				$datosmodal = array($value['ARTTITULO'], $value['ARTSUBTITULO'], $value['ARTTEXTO'], $value['ARTTEXTO2'] );
				$seccion2 = $this->subRecursivoPlanes($seccionArt, $value['IDARTICULO'], $datosmodal, $color);
				$seccionmodal = $seccionmodal.$seccion2['modal'];
				if ($seccion2['modal'] != '') {
					$boton = '<button type="button" style="border-color: '.$color.'; color: '.$color.';" class="btn btn-primary btn-vermas  mb-3" data-target="#modalPlanes'.$value['IDARTICULO'].'" data-toggle="modal">
										Ver más
									</button>';
				}
				$seccion1 = $seccion1.'
					<div class="col-lg-4">
							<div class="panel price sombreado">
								<div class="panel-heading" style="background-color: '.$color.';">

									<p class="lead" style="font-size:40px"><strong>'.$value['ARTTITULO'].'</strong></p>
									<p class="">
										<strong style="font-size:35px">'.$value['ARTSUBTITULO'].'</strong> 
										<strong>'.$value['ARTTEXTO'].'</strong>
									</p>
									<strong>'.$value['ARTTEXTO2'].'</strong><br>
								</div>
								<div class="panel-body">
									<table class="table-price">
										<tbody>
											'.$seccion2['tabla1'].'
										</tbody>
									</table>
								</div>
								<div align="center" style="width: 100%;">
									'.$boton.'
								</div>
								<div class="panel-footer"><a style="background-color: '.$color.';" class="btn btn-primary-custom btn-lg btn-block" href="#Contacto"><strong>'.$value['ARTLINK'].'</strong></a>
								</div>
							</div>
						</div>
				';
			} 
		}

		// seccion de planes
		$seccion = '';
		$seccion = '
		<!-- Modal Planes -->
		'.$seccionmodal.'
		<!-- fin modal planes -->

		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<section id="planes" class="fondo-gris">
			<div class="container"> 
				<div class="section-heading scrollpoint sp-effect3">
					<h1>'.$seccionArt[0]['SECTITULO'].'</h1>
					<div class="divider"></div>
					<p></p>
				</div>
				<div class="row">
					<div class="col-lg-12 ">
						'.$seccion1.'
					</div>
					<div class="col-md-12">
						<p align="justify">'.$seccionArt[0]['SECSUBTITULO'].'<br>
									'.$seccionArt[0]['SECTEXTO'].'</p>
					</div>  
				</div>
			</div>
		</section>
		';

		if (array_search(12, array_column($seccionArt, 'IDSECCIONTIPOUSO'))) {
			$seccion = $seccion.$this->seccionFacturacion($seccionArt);
		}

		return $seccion;
	}

	function seccionFacturacion($seccionArt){
		// print_r($seccionArt);
		$contador = 1;
		$theadFacturacion = '';
		$tbodyFacturacion = '';
		$facTitulo = '';
		$facTexto = '';

		foreach ($seccionArt as $key => $value) {
			if ($value['IDSECCIONTIPOUSO'] == 12) {
				if ($contador == 1) {
					$theadFacturacion = $theadFacturacion.'
					<tr>
						<th>'.$value['ARTTITULO'].'</th>
						<th>'.$value['ARTSUBTITULO'].'</th>
						<th>'.$value['ARTTEXTO'].'</th>
						<th>'.$value['ARTTEXTO2'].'</th>
					</tr>';
					$facTitulo = $value['SECTITULO'];
					$facTexto = $value['SECSUBTITULO'];
					$contador++;
				} else {
					$tbodyFacturacion = $tbodyFacturacion.'
					<tr>
						<th>'.$value['ARTTITULO'].'</th>
						<th>'.$value['ARTSUBTITULO'].'</th>
						<th>'.$value['ARTTEXTO'].'</th>
						<th>'.$value['ARTTEXTO2'].'</th>
					</tr>';
				}
			}
		}


		$seccion = $seccion.'
		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<div id="refPaquetesTimbres"></div>
		<section id="planes2" class="fondo-gris">
			<div class="container"> 
				<div class="row">
					<div class="col-lg-12 ">
						<div class="panel price sombreado">
							<div class="panel-heading" style="background-image: linear-gradient(to right,#0794b9 , #37c8b8) !important;">
								<p class="lead" style="font-size:30px"><strong>'.$facTitulo.'</strong></p>
							</div>
							<div class="panel-body table-responsive">
								<table class="table-price table table-striped">
									<thead>
										'.$theadFacturacion.'
									</thead>
									<tbody>
										'.$tbodyFacturacion.'
									</tbody>
								</table>
							</div>
						</div>
					</div>
					<div class="col-md-12">
						<p align="justify">'.$facTexto.'</p>
					</div>  
				</div>
			</div>
		</section>';
		return $seccion;

	}



	function seccionContacto($seccionArt, $dtEmpresa, $girosEmpresa){
		$vTelefonos = explode(",", $dtEmpresa['EMPTELEFONO']);
		$tels = '';
		$facebook ='';
		$paginaweb = (!empty($dtEmpresa['EMPTELEFONO']))?'<div class="media">
							<a class="pull-left" href="index.html" >
								<i class="fa fa-globe fa-2x"></i>
								<!-- <i class="fa fa-map-marker fa-2x"></i> -->
							</a>
							<div class="media-body">
								<h4 class="media-heading">
									<a href="http://'.$dtEmpresa['EMPPAGINAWEB'].'"> '.$dtEmpresa['EMPPAGINAWEB'].'</a>
								</h4>
							</div>
						</div>':'';
		if ($dtEmpresa['EMPFACEBOOK']) {
			$facebook = '
			<div class="panel panel-primary contenedor-chat">
				<div class="panel-heading"><strong><i class="fa fa-commenting"></i></strong>&nbsp;&nbsp; Envíanos un mensaje</div>
				<div class="panel-body contenedor-chat-body">
					<div  class="fb-page"  data-height="250" data-href="'.$dtEmpresa['EMPFACEBOOK'].'" data-tabs="messages" data-small-header="true" data-adapt-container-width="false" data-hide-cover="true" data-show-facepile="true"><blockquote cite="'.$dtEmpresa['EMPFACEBOOK'].'" class="fb-xfbml-parse-ignore"><a href="'.$dtEmpresa['EMPFACEBOOK'].'">'.$dtEmpresa['EMPRAZONSOCIAL'].'</a></blockquote></div>
				</div>
			</div>';
		}
		foreach ($vTelefonos as $key => $value) {
			$tels = $tels.'
				<div class="media">
					<a class="pull-left" href="#" >
						<i class="fa fa-phone fa-2x"></i>
					</a>
					<div class="media-body">
						<h4 class="media-heading">‭
							<a href="tel:'.$value.'"> '.$value.'</a>
						</h4>
					</div>
				</div>';
            }

        $giros = '';
        foreach ($girosEmpresa as $key => $value) {
        	$giros = $giros.'<option value="'.$value['GIRO'] .'">'.$value['GIRO'] .'</option>';
        }

		$seccion = '';
		$seccion = '
		<div id="'.$seccionArt[0]['IDMENUSECCION'].'"></div>
		<div id="Contacto"></div>
		<section id="section-contact" class="fondo-blanco section appear clearfix">
			<div class="container-fluid">
				<div class="section-heading  scrollpoint sp-effect3">
					<h1>'.$seccionArt[0]['SECTITULO'].'</h1>
					<div class="divider"></div>
				</div>
				<div class="row">
					<div class="col-md-8 col-sm-8">
						<div class="col-md-2 col-sm-2"></div>
						<div class="col-md-10 col-sm-10 ">
							<div  id="mensaje"></div>
						</div>
					</div>
				</div>
				<div class="row" >
					<div class="col-md-8 col-sm-8">
						<div class="col-md-12 col-sm-12 scrollpoint sp-effect1">
							<div class="cform" id="contact-form">


								<form action="index.php" method="post" role="form" class="contactForm">
								<div class="col-md-2 col-sm-2 scrollpoint sp-effect1"></div>
								 <div class="col-md-8 col-sm-8 scrollpoint sp-effect1">
								  <div class="form-group">
									<!-- <label for="txtMailNombre">Nombre completo</label> -->
									<select class="form-control" name="selMailGiro" id="selMailGiro" data-rule="required" data-msg="Seleccione un giro">
										<option value="" >--Seleccione un giro</option>
											'.$giros.'
									</select>
									<div class="validation"></div>
								  </div>
								  <div class="form-group">
									<!-- <label for="txtMailNombre">Nombre completo</label> -->
									<p></p>
									<input type="text" name="txtMailNombre" class="form-control" id="txtMailNombre" placeholder="*Nombre completo o razón social" data-rule="maxlen:4" data-msg="Escribe el nombre completo o razón social" />
									<div class="validation"></div>
								  </div>
								  <div class="form-group">
									<!-- <label for="email">Correo electrónico</label> -->
									<br>
									<input type="email" class="form-control" name="txtMailCorreo" id="txtMailCorreo" placeholder="*Correo electrónico" data-rule="email" data-msg="Escribe un correo electrónico válido" />
									<div class="validation"></div>
								  </div>
								  <div class="form-group">
									<!-- <label for="subject">Asunto</label> -->
									<br>
									<input type="text" class="form-control" name="txtMailAsunto" id="txtMailAsunto" placeholder="*Asunto" data-rule="maxlen:4" data-msg="Escribe un asunto" />
									<div class="validation"></div>
								  </div>
								  <div class="form-group">
									<!-- <label for="message">Mensaje</label> -->
									<br>
									<textarea class="form-control" name="txtMailMensaje" id="txtMailMensaje" rows="10"  placeholder="Mensaje" data-msg="Escribe un mensaje."></textarea>
									<div class="validation"></div>
								  </div>
								 
								  <input name="submit" type="submit" id="submit" class="btn btn-primary btn-lg" value="ENVIAR">
								  </div>
								  <div class="col-md-2 col-sm-2 scrollpoint sp-effect1"></div>
								</form>
								<br>
							</div>
						</div>
						<div class="col-md-2 col-sm-2 scrollpoint sp-effect1"></div>
					</div>
					<div class="col-md-4 col-sm-4">
						
						'.$paginaweb.'
						<div class="media">
							<a class="pull-left" href="mailto:xenioerp@gmail.com" >
								<i class="fa fa-envelope fa-2x"></i>
							</a>
							<div class="media-body">
								<h4 class="media-heading">
									<a href="mailto:'.$dtEmpresa['EMPGMAIL'].'"> '.$dtEmpresa['EMPGMAIL'].'</a>
								</h4>
							</div>
						</div>
							'.$tels.'
						<br>

						'.$facebook.'

					</div>
				</div>
			</div>
		</section>
		';

		return $seccion;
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