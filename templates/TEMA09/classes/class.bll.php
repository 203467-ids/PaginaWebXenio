<?php
class Secciones
{

	function getSeccion($seccionArt){
		$htmlSeccion = '';
		
		$htmlSeccion=$htmlSeccion.$this->bannerCarrusel($seccionArt);
			
		

		return $htmlSeccion;
	}
	function getSecciones($seccionArt){
		$htmlSeccion = '';
		foreach ($seccionArt as $key_art => $val_art) {
			$secciontipo = $val_art['IDSECCIONTIPOUSO'];
			switch ($secciontipo) {
				// case 1: /*Banner*/
				// 	$htmlSeccion=$htmlSeccion.$this->bannerCarrusel($seccionArt);
				// 	break;
				// case 2: /*Diseño 1*/
				// 	$htmlSeccion=$htmlSeccion.$this->seccionD1($val_art);
				// 	break;
				// case 5: /*Mapa*/
				// 	$htmlSeccion=$htmlSeccion.$this->mapa($val_art);
				// 	break;
				case 6: /*Contacto*/
					$htmlSeccion=$htmlSeccion.$this->formulario($val_art);
					break;
				// case 14:
				// 	$htmlSeccion=$htmlSeccion.$this->carrusel($seccioncreative, $datoscreative);
				// 	break;
				default:
					$htmlSeccion=$htmlSeccion.'';
					break;
			}
		}
		$secciontipomultiple = $seccionArt[0]['IDSECCIONTIPOUSO'];
		// print_r($seccionArt);
		switch($secciontipomultiple) {
			case 2: /*Diseño 1*/
				$htmlSeccion=$htmlSeccion.$this->seccionD1($seccionArt);
				break;
			case 5: /*Mapa*/
				$htmlSeccion=$htmlSeccion.$this->mapa($seccionArt);
				break;
		}

		return $htmlSeccion;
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
		$imagen[0] = $template_ruta."images/intro-bg.jpg";
		$imagen[1] = $template_ruta."images/overview-img.jpg";
		$imagen[2] = $template_ruta."images/contact-bg.jpg";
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

	function menu($opciones){
		$seccion = '';
		$seccion = $seccion .'
		<!-- navbar header -->
		<div class="navbar-header">
			<button class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
				<span class="icon icon-bar"></span>
				<span class="icon icon-bar"></span>
				<span class="icon icon-bar"></span>
			</button>
			<a href="" class="navbar-brand">Sitio</a>
		</div>
		<div class="collapse navbar-collapse">
			<ul class="nav navbar-nav navbar-right">';
			foreach ($opciones as $key => $vfopciones) {
				$seccion = $seccion .'<li><a href="'.$vfopciones['link'].'" class="">'.$vfopciones['opcion'].'</a></li>';
			}

			$seccion = $seccion .'</ul>
		</div>';
		return $seccion;
	}

	function menu_op($opciones,$dtEmpresa,$templateServicioExtra,$pgDominioServicio){
		global $httpRoot;
		$titulo = $dtEmpresa['EMPPAGETITULO'];
		$img = ($dtEmpresa['EMPPAGELOGO']!=NULL)?$dtEmpresa['EMPPAGELOGO']:"";
		if ($img == '') {
			$logo = '<a href="" class="navbar-brand" >'.$titulo.'</a>';
		}
		else{
			$titulo = '<img src="'.$img.'" class="img-size" >';
			$logo = '<a href="" class="navbar-brand img-padding">'.$titulo.'</a>';
		}
		$seccion ='
		<!-- navbar header -->
		<div class="navbar-header">
			<button class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
				<span class="icon icon-bar"></span>
				<span class="icon icon-bar"></span>
				<span class="icon icon-bar"></span>
			</button>
			'.$logo.'
		</div>
		<div class="collapse navbar-collapse">
			<ul class="nav navbar-nav navbar-right">';
			foreach ($opciones as $key => $vfopciones) {
				$link = "";
				if($vfopciones['IDMENUSECCION']!=NULL){
					$link = "#".$vfopciones['IDMENUSECCION'];
				}else{
					if($vfopciones['MENLINK']!=NULL){
						$link = $vfopciones['MENLINK'];
					}
				}
				$seccion = $seccion .'<li><a href="'.$link.'" class="">'.$vfopciones['MENTITULO'].'</a></li>';
			}
			$subdominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".":"";
			$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
			// $dominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".".$pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST']:$pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
			foreach ($templateServicioExtra as $key_serv => $value_serv) {
				// $url = ($value_serv['CWSPRINCIPAL']==1)?$httpRoot.$dominio:$httpRoot.$value_serv['CWSSERVICIO'].".".$dominio;
				$url = ($value_serv['CWSPRINCIPAL']==1)?$httpRoot.$subdominio.$dominio:$httpRoot.$subdominio.$value_serv['CWSSERVICIO'].".".$dominio;
				$seccion = $seccion.'<li><a href="'.$url.'">'.$value_serv['CWSTITULO'].'</a></li>';
			}
			$seccion = $seccion .'</ul>
		</div>';
		return $seccion;
	}


	function banner($banneropciones){
		$urlImagen = ($banneropciones['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($banneropciones['ARTIMAGEN'],'../'):$this->defaultImagen(0);
		$titulo = ($banneropciones['ARTTITULO']!=NULL)?$banneropciones['ARTTITULO']:"Título";
		$texto = ($banneropciones['ARTTEXTO']!=NULL)?$banneropciones['ARTTEXTO']:"Texto";
		$estilo = "background: url('".$urlImagen."') 50% 0 repeat-y fixed;";
		$seccion = '';
		$seccion = $seccion.'
		<section id="'.$banneropciones['IDMENUSECCION'].'" class="-section intro" style="'.$estilo.' ">
			<div class="fondo-oscuro-transparente-banner"></div>
			<div class="container">
				<div class="row">
					<div class="col-md-12 col-sm-12">
						<h3 class="wow bounceIn banner-titulo" data-wow-delay="0.9s">'.$titulo.'</h3>
						<h1 class="wow fadeInUp banner-texto" data-wow-delay="1.6s">'.$texto.'</h1>
					</div>
				</div>
			</div>
		</section>';
		return $seccion;
	}

	function bannerCarrusel($banneropciones){
		
		// print_r($banneropciones);
		// $estilo = "background: url('".$urlImagen."') 50% 0 repeat-y fixed;";
		$seccion = '';
		$ol = '';
		$slides = '';
		$contador = 0;
		foreach ($banneropciones as $key => $value) {
			$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):$this->defaultImagen(0);
			$titulo = ($banneropciones['ARTTITULO']!=NULL)?$banneropciones['ARTTITULO']:"";
			$texto = ($banneropciones['ARTTEXTO']!=NULL)?$banneropciones['ARTTEXTO']:"";

			$active = ($key == 0)? ' class="active"':'';
			$activeSlide = ($key == 0)? ' active':'';
			$ol = $ol.'<li data-target="#my-pics" data-slide-to="'.$contador.'" '.$active.'></li>';
			$slides = $slides.'
				<!-- Slide '.$contador.' -->
				<div class="item'.$activeSlide.'">
					<img src="'.$urlImagen.'" alt="">
					<div class="carousel-caption">
						<h3>'.$titulo.'</h3>
						<p>'.$texto.'</p>
					</div>
				</div>
			';
			$contador ++;
		}

		
		$seccion = $seccion.'
		<section id="'.$banneropciones['IDMENUSECCION'].'"  class=" speakers" style="padding-top: 0rem;">
			<!-- Carousel container -->
			<div id="my-pics" class="carousel slide" data-ride="carousel" style="margin:auto;">
				<!-- Indicators -->
				<ol class="carousel-indicators">
				 '.$ol.'	
				</ol>
				<!-- Content -->
				<div class="carousel-inner" role="listbox">
				'.$slides.'
				</div>
				<!-- Previous/Next controls -->
				<a class="left carousel-control" href="#my-pics" role="button" data-slide="prev">
					<span class="icon-prev" aria-hidden="true"></span>
					<span class="sr-only">Previous</span>
				</a>
				<a class="right carousel-control" href="#my-pics" role="button" data-slide="next">
					<span class="icon-next" aria-hidden="true"></span>
					<span class="sr-only">Next</span>
				</a>
			</div>
		</section>
		';
		return $seccion;
	}


	function seccionD1($opcion){

		$seccion = '';
		$contenido = '';

		
		// $urlImagen = ($opcion['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($opcion['ARTIMAGEN'],'../'):$this->defaultImagen(1);
		// $titulo = ($opcion['ARTTITULO']!=NULL)?$opcion['ARTTITULO']:"Título";
		// $texto = ($opcion['ARTTEXTO']!=NULL)?$opcion['ARTTEXTO']:"Texto";
		/* $seccion = '<section id="'.$opcion['IDMENUSECCION'].'" class="parallax-section overview">
			<div class="container">
				<div class="row">
					<div class="wow fadeInUp col-md-6 col-sm-6" data-wow-delay="0.6s">
						<h3>'.$titulo.'</h3>
						<p>'.$texto.'</p>
					</div>
					<div class="wow fadeInUp col-md-6 col-sm-6" data-wow-delay="0.9s">
						<img src="'.$urlImagen.'" class="img-responsive">
					</div>
				</div>
			</div>
		</section>'; */
		$n_opccion = count($opcion);
		if ($n_opccion == 1) {
			foreach ($opcion as $key => $value) {
				$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"";
				$texto = ($value['ARTTEXTO']!=NULL)?$value['ARTTEXTO']:"";
				$contenido = '<div class="wow fadeInUp col-md-12 col-sm-12" data-wow-delay="0.6s">
				<h3>'.$titulo.'</h3>
				<p>'.$texto.'</p>
			</div>';
			}
		} elseif ($n_opccion > 1) {
			foreach ($opcion as $key => $value) {
				$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"";
				$texto = ($value['ARTTEXTO']!=NULL)?$value['ARTTEXTO']:"";
				$contenido = $contenido.'<div class="wow fadeInUp col-md-6 col-sm-6" data-wow-delay="0.6s">
				<h3>'.$titulo.'</h3>
				<p>'.$texto.'</p>
			</div>';
			}
		}
		
		$seccion = $seccion.'<section id="'.$opcion[0]['IDMENUSECCION'].'" class="parallax-section overview">
			<div class="container">
				<div class="row">
					'.$contenido.'					
				</div>
			</div>
		</section>';

		return $seccion;
	}

	function mapa($opcion){

		// print_r($opcion);
		global $template_ruta;
		$ciudad = ($opcion[0]['EMPCIUDAD']!=NULL)?$opcion[0]['EMPCIUDAD']:"";
		$direccion = ($opcion[0]['EMPDIRECCION']!=NULL)?$opcion[0]['EMPDIRECCION']:"";
		$telefono = ($opcion[0]['EMPTELEFONO']!=NULL)?'Teléfono: '.$opcion[0]['EMPTELEFONO']:"";
		$email = ($opcion[0]['EMPGMAIL']!=NULL)?'Correo electrónico: '.$opcion[0]['EMPGMAIL']:"";
		$LATITUD = ($opcion[0]['EMPCOORDENADASALTITUD']!=NULL)?$opcion[0]['EMPCOORDENADASALTITUD']:"16.754368";
		$LONGITUD = ($opcion[0]['EMPCOORDENADASLONGITUD']!=NULL)?$opcion[0]['EMPCOORDENADASLONGITUD']:"-93.115602";
		$contenido = '';
		foreach ($opcion as $key => $value) {
			$titulo = ($value['ARTTITULO']!=NULL)?$value['ARTTITULO']:"";
			$texto = ($value['ARTTEXTO']!=NULL)?$value['ARTTEXTO']:"";
			$urlImagen = ($value['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($value['ARTIMAGEN'],'../'):'';
			$contenido = $contenido.'
			<div class="col-md-4 mx-auto">
			<div class="card" style="margin: 1rem;">
				<img class="card-img-top" src="'.$urlImagen.'" alt="Card image cap" style="width: 250px;">
				<div class="card-block">
					<p class="card-text " style="color: #fff;"><strong>'.$titulo.'</strong></p>
			 		<p class="card-text" style="color: #fff;">'.$texto.'</p>
				</div>
		  	</div>
			  </div>
		';
		}
		$contenido = $contenido.'';

		$urlImagen = $template_ruta."images/map1.png";
		$urlmapa = '<iframe src="https://maps.google.com/maps?q='.$LATITUD.','.$LONGITUD.'&z=14&output=embed&iwloc=0" width="600" height="450" frameborder="0" style="border:0;" allowfullscreen="" aria-hidden="false" tabindex="0"></iframe>';
		$estilo = " background: url('".$urlImagen."');background-position-y: center !important;";
		$seccion = '
		<section id="'.$opcion[0]['IDMENUSECCION'].'"   class="mapa parallax-section overview" style="'.$estilo.'">
        <div class="overlay">
            <div class="gmap-area">
                <div class="container">
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="gmap">
                                '.$urlmapa.'
                            </div>
                        </div>
                        <div class="col-sm-7 map-content">
                            <ul class="row">
                                <li class="col-sm-7">
                                    <address>
									<h5>Ubicación</h5>
									<p>'.$ciudad.'</p>
									<p>'.$direccion.'</p>
									<p>'.$telefono.'<br>
									'.$email.'</p>
								</address>

                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
		
    </section>
	<section style="background: linear-gradient(180deg, #C11731 50%, #005189 50%); color: #fff;">
	<div class="container" style="">
	<div class="row text-center">
		'.$contenido.'					
	</div>
</div>
	</section>';
    return $seccion;
	}





	function carrusel($seccioninfo, $opciones){
		$seccion = '';
		$seccion = $seccion.'<section id="" class="parallax-section speakers">
			<div class="container">
				<div class="row">
					<div class="col-md-12 col-sm-12 wow bounceIn">
						<div class="section-title">
							<h2>'.$seccioninfo['ARTTITULO'].'</h2>
							<p>'.$seccioninfo['ARTSUBTITULO'].'</p>
						</div>
					</div>
					<div id="owl-speakers" class="owl-carousel">';
						foreach($opciones as $key => $vfopcion){
						$seccion = $seccion.'<div class="item wow fadeInUp col-md-3 col-sm-3" data-wow-delay="0.9s">
							<div class="speakers-wrapper">
								<img src="'.$vfopcion['ARTIMAGEN'].'" class="img-responsive">
								<div class="speakers-thumb">
									<h3>'.$vfopcion['ARTTITULO'].'</h3>
									<h6>'.$vfopcion['ARTTEXTO'].'</h6>
								</div>
							</div>
						</div>';
						}
					$seccion = $seccion.'</div>
				</div>
			</div>
		</section>';
		return $seccion;
	}




	function formulario($opcion){


		$urlImagen = ($opcion['ARTIMAGEN']!=NULL)?FILE_ROOT.trim($opcion['ARTIMAGEN'],'../'):$this->defaultImagen(2);
		$titulo = ($opcion['ARTTITULO']!=NULL)?$opcion['ARTTITULO']:"Título";
		$subtitulo = ($opcion['ARTSUBTITULO']!=NULL)?$opcion['ARTSUBTITULO']:"Subtítulo";
		$texto = ($opcion['ARTTEXTO']!=NULL)?$opcion['ARTTEXTO']:"Texto";
		$estilo = " background: url('".$urlImagen."') 50% 0 repeat-y fixed;";
		$seccion ='
		<div  style="'.$estilo.' background-repeat: unset;" >
		<section id="'.$opcion['IDMENUSECCION'].'" class="parallax-section contact fondo-oscuro-transparente" >
			<div class="container">
				<div class="row">
				<div class="wow fadeInUp col-md-offset-1 col-md-5 col-sm-6" data-wow-delay="0.6s">
					<div class="contact_des">
						<h3 class="text-white">'.$titulo.'</h3>
						<p class="text-white">'.$texto.'</p>
					</div>
				</div>
				<div class="wow fadeInUp col-md-5 col-sm-6" data-wow-delay="0.9s">
					<div class="contact_detail">
						<div class="section-title">
							<h2>'.$subtitulo.'</h2>
						</div>
						<form action="index.php" class="form-mensajes" method="post">
                            <input name="name" type="text" class="form-control" id="name" required placeholder="*Nombre">
                            <input name="telefono" type="text" class="form-control" id="telefono" placeholder="Teléfono">
                            <input name="email" type="email" class="form-control" id="email" required placeholder="*Correo electroníco">
                            <textarea name="mensaje" rows="5" class="form-control" id="mensaje" required placeholder="*Mensaje"></textarea>
                            <div class="col-md-6 col-sm-10">
                                <input name="submit" type="submit" class="form-control" id="submit" value="ENVIAR">
                            </div>
                        </form>
					</div>
				</div>
			</div>
			</div>
		</section></div>';
		return $seccion;
	}


	function footer($footeropciones){

				/*boton de whatsapp*/
		$codigoDePais=$footeropciones['EMPCODIGODEPAISWA'];
		$codigoDeArea=$footeropciones['EMPCODIGODEAREAWA'];
		$mensaje= urlencode($footeropciones['EMPMENSAJEWA']);
		$numeroWhatsapp=$footeropciones['EMPNUMEROWHATSAPP'];

		$urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
		$botonWhatsApp=is_null($footeropciones['EMPNUMEROWHATSAPP'])?'':'<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fa fa-whatsapp whatsapp-icon"></i></a>';
		/*fin boton de whatsapp*/

		$seccion =
		$botonWhatsApp
		.'<ul class="social-icon">'
			.($footeropciones['EMPFACEBOOK']==null?'':'<li><a href="'.$footeropciones['EMPFACEBOOK'].'"  target="_blank" class="fa fa-facebook wow fadeInUp" data-wow-delay="1s"></a></li>')
			.($footeropciones['EMPTWITTER']==null?'':'<li><a href="'.$footeropciones['EMPTWITTER'].'" target="_blank" class="fa fa-twitter wow fadeInUp" data-wow-delay="1s"></a></li>')
			.($footeropciones['EMPYOUTUBE']==null?'':'<li><a href="'.$footeropciones['EMPYOUTUBE'].'" target="_blank" class="fa fa-youtube wow fadeInUp" data-wow-delay="1s"></a></li>')
			.($footeropciones['EMPINSTAGRAM']==null?'':'<li><a href="'.$footeropciones['EMPINSTAGRAM'].'" target="_blank" class="fa fa-instagram wow fadeInUp" data-wow-delay="1s"></a></li>')
		.'</ul>';
		return $seccion;
	}
}



?>
