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
				case 2: /*seccion Tienda en Línea*/
					$htmlSeccion=$htmlSeccion.$this->Seccion1($seccionArt);
					break;
				case 9: /*seccion Giros*/
					$htmlSeccion=$htmlSeccion.$this->Giros($seccionArt);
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
		$imagen[0] = $template_ruta."images/GS.png";
		$imagen[1] = $template_ruta."images/Xenio-Logotipo.png";
		$imagen[2] = $template_ruta."images/lap_xenio.png";
		$imagen[3] = $template_ruta."images/userguy.png";
//imagenes para carrucel
		$imagen[4] = $template_ruta."images/seccion1.jpg";
		$imagen[5] = $template_ruta."images/carr1.jpg";
		$imagen[6] = $template_ruta."images/carr2.jpg";

		$imagen[7] = $template_ruta."images/menu-digital.png";
		$imagen[8] = $template_ruta."images/pagina-web.png";
		$imagen[9] = $template_ruta."images/success_guy.png"; 
		$imagen[10] = $template_ruta."images/tienda-linea.png"; 
		$imagen[11] = $template_ruta."images/punto-venta.jpg"; 
		
		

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
	

	function Seccion1($opciones){
		$seccion = '';
		$seccion = $seccion.'
			
		<div class="container-fluid bg-dark " >
		<div class="row text-center py-2">
		  <p class="mb-0 text-white mt-5">Obtén un descuento especial en tu siguiente anualidad.<a  class="mx-2">Más información <i class="fas fa-chevron-right"></i></a></p> 
		</div>
	  </div>
	  
		';	
		return $seccion;
	}
	function secc2(){
		//inicializacion de variables
		$seccion ='';
		$seccion = '
			<div id="carousel" class="carousel slide" data-bs-ride="carousel">
				<div class="carousel-inner">
					<div class="carousel-item active" data-bs-interval="10000">
						<img src="'.$this->Images(4).'" class="d-block w-100" alt="Xenio Image">
					</div>
				<div class="carousel-item" data-bs-interval="2000">
					<img src="'.$this->Images(5).'" class="d-block w-100" alt="Xenio Image">
					
				</div>
				<div class="carousel-item">
					<img src="'.$this->Images(6).'" class="d-block w-100" alt="xenio Image">
					
				</div>
				</div>
				<button class="carousel-control-prev" type="button" data-bs-target="#carousel" data-bs-slide="prev">
					<span class="carousel-control-prev-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Previous</span>
				</button>
				<button class="carousel-control-next" type="button" data-bs-target="#carousel" data-bs-slide="next">
					<span class="carousel-control-next-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Next</span>
				</button>
			</div>
		 
		 <!--inicio contenedor-->
		 <div class="container-fluid" >
		';
		
		return $seccion;
	}



  function secc3(){
		$seccion = '';
		$seccion = '
		<div class="row justify-content-center  my-3 ">
           <div class="col bg-white">
		    	<div class="row justify-content-center">
					<div class="col-12 col-md-8 col-lg-8 col-xl-8 col-xxl-8 text-center">
						<h2 class="xenio-title fw-bold mb-0 mt-5">ERP</h2>
						<h3 class="xenio-subtitle mb-3">Funcionalidades <strong class="word">ideales</strong> para el control rápido e intuitivo de tu negocio</h3>
					</div>
				</div>
                <div class="row justify-content-center">
					<div class="col-12 col-md-4 col-lg-4 col-xl-4 col-xxl-4 text-center">
						<a href="https://xenioerp.xenio.mx">
							<img src="'.$this->Images(9).'" alt=""  class="img-fluid">
						</a>
					</div>
				</div>
					
           </div>
         </div>
		';

		return $seccion;
	}
//punto de venta
	function secc4(){
		$seccion = '';
		$seccion = '
	  <div class="row justify-content-center mb-3 ">
		<div class="col-12 col-md-6 col-lg-6 col-xl-6 col-xxl-6  px-0 text-center ">
			<div class="bg-white height-cont content-flex">

				<a href="https://puntoventa.xenio.mx">
					<img src="'.$this->Images(11).'" alt=""  class="image-fluid">
				</a>
			
			</div>
		</div>
		<div class="col-12 col-md-6 col-lg-6 col-xl-6 col-xxl-6  px-0 text-center column-padding">
			<div class="bg-white height-cont" >
					<img src="'.$this->Images(0).'" alt=""  class="img-fluid mt-3">
				
				<h2 class="xenio-title fw-bold mt-3 mx-2">Obtén un descuento <strong class="xenio-word">especial</strong> en tu siguiente anualidad!</h2>
				<p class="xenio-subtitle mx-2">Recomienda Xenio y obtén un descuento especial en su siguiente anualidad por cada recomendado que contrate.
				Además tus recomendados recibirán 10% de descuento en su plan contratado.</p>
			</div>
		</div>
	</div>
		';

		return $seccion;
	}
	//menu digital
	/** */
	function secc5(){
    $seccion='';
    $seccion='
	<div class="row justify-content-center  mb-3">
	<div class="col bg-white height-cont3">
	  <div class="row ">
		 <div class=" col-12 col-md-8 col-lg-8 col-xl-8 col-xxl-8 d-flex flex-column 
		 justify-content-center 
		 text-center pt-5">
		 	<div class="container-fluid ">
				<h1 class="dark fw-bold ">Tienda en línea</h1>
				<h3 class="xenio-subtitle mb-3">¡Abre tu <strong class="word">tienda online</strong> y llega a más clientes! </h3>
			
			 </div>
		 </div>
		 <div class="col-12 col-md-4 col-lg-4 col-xl-4 col-xxl-4 text-center d-flex 
		 flex-column justify-content-center ">
		   <div class="container-fluid">
		   	<a href="https://tienda.xenio.mx">
		   		<img src="'.$this->Images(10).'" alt=""  class="img-fluid">
			</a>
		   </div>
		 </div>
	  </div>
	</div>
  </div>';
    return $seccion;
  }
  function secc6(){
	  $seccion='';
	  $seccion='
	<div class="row justify-content-center mb-3 ">
	  <div class="col-12 col-md-6 col-lg-6 col-xl-6 col-xxl-6  px-0 text-center ">
		  <div class="bg-white height-cont2">
			<h1 class="dark fw-bold pt-2">Menú digital</h1>
			<h3 class="xenio-subtitle  mb-0">¡Digitaliza tu <strong class="word">menú</strong>! <br> Evita el contacto directo </h3>
			<div class="row justify-content-center">
				<div class="col-8 mb-3">
				<a href="https://menudigital.xenio.mx">
					<img src="'.$this->Images(7).'" alt=""  class="products-xenio">
				</a>
				</div>
			</div> 
		  </div>
	  </div>
	  <div class="col-12 col-md-6 col-lg-6 col-xl-6 col-xxl-6  px-0 text-center column-padding">
		  <div class="bg-white height-cont2" >
			<h1 class="dark fw-bold pt-2">Página web</h1>
	  		<h3 class="xenio-subtitle mb-0"><strong class="word">Impacta</strong> a tus clientes con un sitio web con un diseño profesional</h3>
			</h4>
			<div class="row justify-content-center">
				<div class="col-8">
					<a href="https://paginasweb.xenio.mx/">
						<img src="'.$this->Images(8).'" alt=""  class="img-fluid">
					</a>
				</div>
		  </div>
	  </div>
  </div>


	  ';
	return $seccion;
  }
  function testimonios(){
	  $section='';
	  $section='
	  
		<section id="testimonial" class="py-5 d-none" style="background-color:#17e6dd1a;">
			<div class="container">
				<div class="section-heading text-center mb-4">
					<div class="col-md-12 col-xs-12">
					<h1 class="xenio-title fw-bold mb-0 ">Clientes satisfechos</h1>
					<h3 class="xenio-subtitle ">Algunos de nuestros clientes que actualmente <strong class="word">disfrutan</strong> de nuestro servicio</h3>
					</div>
				</div>

				<div class="row">
					<div class="col-md-4 col-sm-12 block ">
						<div class="testimonial_box">
							<p>Lorem ipsum dolor sit amet sit legimus copiosae instructior ei ut vix denique fierentis ea saperet inimicu ut qui dolor oratio mnesarchum ea utamur impetus fuisset. </p>
						</div>
						<div class="arrow-down"></div>
						<div class="testimonial_user row">
							<div class="user-image col-4"><img src="'.$this->Images(3).'" alt="user" class="img-fluid rounded-circle"></div>
							<div class="user-info col">
							<h5 class="xenio-subtitle">Lorem Ipsum</h5>
							<p class="xenio-subtitle">Manager</p>
							</div>
						</div>
					</div>


					<div class="col-md-4 col-sm-12 block">
						<div class="testimonial_box">
							<p>Lorem ipsum dolor sit amet sit legimus copiosae instructior ei ut vix denique fierentis ea saperet inimicu ut qui dolor oratio mnesarchum ea utamur impetus fuisset. </p>
						</div>
						<div class="arrow-down"></div>
						<div class="testimonial_user row">
							<div class="user-image col-4">
								<img src="'.$this->Images(3).'" alt="user" class="img-fluid rounded-circle"></div>
							<div class="user-info col">
							<h5 class="xenio-subtitle">Lorem Ipsum</h5>
							<p class="xenio-subtitle">Manager</p>
							</div>
						</div>
					</div>

					<div class="col-md-4 col-sm-12 block">
						<div class="testimonial_box">
							<p>Lorem ipsum dolor sit amet sit legimus copiosae instructior ei ut vix denique fierentis ea saperet inimicu ut qui dolor oratio mnesarchum ea utamur impetus fuisset. </p>
						</div>
						<div class="arrow-down"></div>
						<div class="testimonial_user row">
							<div class="user-image col-4">
								<img src="'.$this->Images(3).'" alt="user" class="img-fluid rounded-circle">
							</div>
							<div class="user-info col">
								<h5 class="xenio-subtitle">Lorem Ipsum</h5>
								<p class="xenio-subtitle">Manager</p>
							</div>
						</div>
					</div>


				</div>
			</div>

		</section>';
	  return $section;
  }
	function footer($footeropciones){
    /*global $firmaEmpresa;
    $codigoDePais=$footeropciones['EMPCODIGODEPAISWA'];
    $codigoDeArea=$footeropciones['EMPCODIGODEAREAWA'];
    $mensaje= urlencode($footeropciones['EMPMENSAJEWA']);
    $numeroWhatsapp=$footeropciones['EMPNUMEROWHATSAPP'];
    
    $urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
    $botonWhatsApp=is_null($footeropciones['EMPNUMEROWHATSAPP'])?'':'<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fa fa-whatsapp whatsapp-icon"></i></a>';*/

    $codigoDePais="52";
    $codigoDeArea="1";
    $mensaje="¡Hola! Me interesa usar tu sistema en mi negocio, llámame";
    $numeroWhatsapp="9616105465";
    
    $urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
    $botonWhatsApp='<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fab fa-whatsapp whatsapp-icon"></i></a>';
    /*fin boton de whatsapp*/

		$seccion = '';
		$seccion = '
    '.$botonWhatsApp.'
		<footer>
			<div class="container-fluid bg-footer">
        <hr class="hr-footer">
				<div class="row justify-content-center pt-pb-2 mx-3 ">
					<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Dirección</h3>
							<div class="linea"></div>
							<h5 class="footer-texto">18 poniente sur 1667 col. El Zoque Tuxtla Gutiérrez, Chiapas México C.P. 29067.</h5>
						</div>
					</div>
					<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Menú</h3>
							<div class="linea"></div>
							<h5 class="footer-texto"><a href="#">ERP</a></h5>
							<h5 class="footer-texto"><a href="https://puntoventa.xenio.mx/">Punto de venta</a></h5>
							<h5 class="footer-texto"><a href="#">Tienda en línea</a></h5>
							<h5 class="footer-texto"><a href="#">Menú digital</a></h5>
							<h5 class="footer-texto"><a href="#">Página web</a></h5>
						</div>
					</div>
					<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Redes Sociales</h3>
							<div class="linea"></div>
							<h5 class="footer-texto"><a href="https://www.facebook.com/xenioerp/"><i class="fab fa-facebook mr-3"></i> Facebook</a></h5>
							<h5 class="footer-texto"><a href="https://www.youtube.com/channel/UCnvwlHyOlUrCiigMR4RIHCA"><i class="fab fa-youtube mr-3"></i> Youtube</a></h5>
							<h5 class="footer-texto"><a href="https://www.instagram.com/xeniomx/"><i class="fab fa-instagram mr-3"></i> Instagram</a></h5>
						</div>
					</div>
          <div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Contacto</h3>
							<div class="linea"></div>
							<h5 class="footer-texto"><a href="mailto:xenioerp@gmail.com"><i class="fas fa-envelope mr-3"></i>xenioerp@gmail.com</a></h5>
							<h5 class="footer-texto"><a href="tel:+529999036537"><i class="fas fa-phone-alt mr-3"></i>+529999036537</a></h5>
							<h5 class="footer-texto"><a href="tel:+529616105465"><i class="fas fa-phone-alt mr-3"></i>+529616105465</a></h5>
						</div>
					</div>
				</div>
        <hr class="hr-footer">
        <div class="row justify-content-center pt-pb-medio mx-3 ">
          <div class="col-12 col-sm-12 col-md-12 col-lg-12 col-xl-12 col-xxl-12">
            <div class="text-center subfooter">
              <p class="footer-texto"><a href="https://xenio.mx/erpappV2/files/Politicas/Politicas-XENIO.pdf" target="_blank">Políticas de privacidad</a> | <a href="https://xenio.mx/erpappV2/files/Politicas/Terminos-XENIO.pdf" target="_blank">Términos y condiciones</a> | Copyright 2021 Xenio</p>
            </div>
          </div>
        </div>
			</div>
		</footer> 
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

	
	
}
?>