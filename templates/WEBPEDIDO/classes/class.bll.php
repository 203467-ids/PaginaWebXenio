<?php
class Secciones
{
	/*Funciones generales*/
	function defaultImagen($index=0){
		global $template_ruta;
		$imagen[0] = $template_ruta."images/intro-bg.jpg";
		$imagen[1] = $template_ruta."images/producto-sin-imagen.png";
		return $imagen[$index];
	}

	function getUrlWeb(){
		$root = explode(".",HOST_ROOT);
		$url = '';
		foreach ($root as $key_root => $val_root) {
			if($key_root==0 || $key_root==1){
				$url = ($val_root=='store')?$url:$url.$val_root.".";
			}else{
				$url = $url.$val_root.".";
			}
		}
		$url = HTTP_ROOT.trim($url,".");
		return $url;
	}

	function actions($action,$idempresa){
		$html_action = '';
		switch ($action) {
			case 'cart':
				$html_action = '<h1>Hola</h1>';
			break;
		}
		return $html_action;
	}

	function getAction($action,$idempresa){
		$html_action = $this->actions($action,$idempresa);
		return $html_action;
	}


	// Funciones para secciones de formularios
	function header_movil($datos)
	{
		$img = ($datos['EMPPAGELOGO']!=NULL)?$datos['EMPPAGELOGO']:"";
		if ($img == '') {
			$logo = $datos['EMPPAGETITULO'];
		}
		else{
			$logo = '<img class="logo__image logo__image--medium" src="'.$datos['EMPPAGELOGO'].'" alt="" />';
		}
		$seccion = '';
		$seccion = $seccion .'<header class="banner" data-header role="banner">
			<div class="wrap">
				<a class="logo logo--left logo_color" href="/">'.$logo.'</a>
				<h1 class="visually-hidden">
					Información
				</h1>
			</div>
		</header>';
		return $seccion;
	}
	function bar_resumen_movil($totales,$TIPOENTREGAINFO)
	{
		global $_SISTEMA_SESION;
		if (isset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']) && !empty($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']) && $TIPOENTREGAINFO == '2') {
			$totales['TOTAL'] =  $totales['TOTAL'] + $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO'];
		}
		$seccion = '';
		$seccion = $seccion . '<aside role="complementary">
			<button class="order-summary-toggle order-summary-toggle--show shown-if-js" aria-expanded="false" aria-controls="order-summary" data-drawer-toggle="[data-order-summary]">
				<span class="wrap">
					<span class="order-summary-toggle__inner">
						<span class="order-summary-toggle__icon-wrapper">
							<svg width="20" height="19" xmlns="http://www.w3.org/2000/svg" class="order-summary-toggle__icon">
								<path d="M17.178 13.088H5.453c-.454 0-.91-.364-.91-.818L3.727 1.818H0V0h4.544c.455 0 .91.364.91.818l.09 1.272h13.45c.274 0 .547.09.73.364.18.182.27.454.18.727l-1.817 9.18c-.09.455-.455.728-.91.728zM6.27 11.27h10.09l1.454-7.362H5.634l.637 7.362zm.092 7.715c1.004 0 1.818-.813 1.818-1.817s-.814-1.818-1.818-1.818-1.818.814-1.818 1.818.814 1.817 1.818 1.817zm9.18 0c1.004 0 1.817-.813 1.817-1.817s-.814-1.818-1.818-1.818-1.818.814-1.818 1.818.814 1.817 1.818 1.817z" />
							</svg>
						</span>
						<span class="order-summary-toggle__text order-summary-toggle__text--show">
							<span>Mostrar resumen del pedido</span>
							<svg width="11" height="6" xmlns="http://www.w3.org/2000/svg" class="order-summary-toggle__dropdown" fill="#000"><path d="M.504 1.813l4.358 3.845.496.438.496-.438 4.642-4.096L9.504.438 4.862 4.534h.992L1.496.69.504 1.812z" /></svg>
						</span>
						<span class="order-summary-toggle__text order-summary-toggle__text--hide">
							<span>Ocultar resumen del pedido</span>
							<svg width="11" height="7" xmlns="http://www.w3.org/2000/svg" class="order-summary-toggle__dropdown" fill="#000"><path d="M6.138.876L5.642.438l-.496.438L.504 4.972l.992 1.124L6.138 2l-.496.436 3.862 3.408.992-1.122L6.138.876z" /></svg>
						</span>
						<span class="order-summary-toggle__total-recap total-recap" data-order-summary-section="toggle-total-recap">
							<span id="totalcarritomovil" class="total-recap__final-price skeleton-while-loading">
								$'.number_format($totales['TOTAL'],2).'
							</span>
						</span>
					</span>
				</span>
			</button>
		</aside>';
		return $seccion;
	}
	

	function header_nav_main($datos, $step, $datosform){
		global $_SISTEMA_SESION;
		$status = ($datosform['STATUS']!=NULL)?$datosform['STATUS']:'0';
		$img = ($datos['EMPPAGELOGO']!=NULL)?$datos['EMPPAGELOGO']:"";
		$logo = ($img == '')?$datos['EMPPAGETITULO']:'<img class="logo__image logo__image--medium"   src="'.$datos['EMPPAGELOGO'].'" alt="" />';
			$clase1 = ''; /*negritas*/
			$clase2 = ''; /*negritas*/
			$clase3 = ''; /*negritas*/
			$href1 = '';
			$href2 = '';
			$style2='';
			$style3='';
			$click2 = '';
			$click3 = '';
		$style='';
		switch ($_GET['step']) {
			case 'contact_information':
					$clase1 = 'font_select';
					if ($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == '1') {
						$style2=' style="cursor: pointer;"';
						$click2 = 'click2';
						
					}
					
				break;
			case 'shipping_method':
					$href1 = 'href="?step=contact_information"';
					$clase2 = 'font_select';
					if ($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['STATUS'] == '1') {
						$style3=' style="cursor: pointer;"';
						$click3 = 'click3';
					}
					if ($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == '0' || $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == '' || $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == NULL) {
						header('Location:/?step=contact_information');
						exit();
					}
				break;
			case 'payment_method':
					$href1 = 'href="?step=contact_information"';
					$href2 = 'href="?step=shipping_method"';
					$clase3 = 'font_select';
					if ($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == '0' || $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['STATUS'] == '0' || $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == '' || $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['STATUS'] == '' || $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == NULL || $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['STATUS'] == NULL) {
						header('Location:/?step=contact_information');
						exit();
					}
				break;
			
			default:
				# code...
				break;
		}
		$seccion = '';
		$seccion = $seccion .'<header class="main__header" role="banner">
			<a class="logo logo--left logo_color" href="/">'.$logo.'</a>
			<h1 class="visually-hidden">
				Envíos
			</h1>
			<nav aria-label="Ruta de navegación">
				<ul class="breadcrumb ">
					<li class="breadcrumb__item breadcrumb__item--completed">
						<a class="breadcrumb__link" href="?act=cart">Carrito</a>
						<svg class="icon-svg icon-svg--color-adaptive-light icon-svg--size-10 breadcrumb__chevron-icon" aria-hidden="true" focusable="false"> <use xlink:href="#chevron-right" /> </svg>
					</li>
					<li class="breadcrumb__item breadcrumb__item--completed">
						<a '.$href1.' class="breadcrumb__link '.$clase1.'" '.$style1.'>Información</a>
						<svg class="icon-svg icon-svg--color-adaptive-light icon-svg--size-10 breadcrumb__chevron-icon" aria-hidden="true" focusable="false"> <use xlink:href="#chevron-right" /> </svg>
					</li>
					<li class="breadcrumb__item breadcrumb__item--completed">
						<a '.$href2.' class="breadcrumb__link '.$clase2.' '.$click2.'" '.$style2.'>Envío</a>
						<svg class="icon-svg icon-svg--color-adaptive-light icon-svg--size-10 breadcrumb__chevron-icon" aria-hidden="true" focusable="false"> <use xlink:href="#chevron-right" /> </svg>
					</li>
					<li class="breadcrumb__item breadcrumb__item--completed">
						<a  class="breadcrumb__link '.$clase3.' '.$click3.'" '.$style3.'>Pago</a>
					</li>
				</ul>
			</nav>

			<div id="partial-icon-symbols" class="icon-symbols" data-tg-refresh="partial-icon-symbols" data-tg-refresh-always="true"><svg xmlns="http://www.w3.org/2000/svg"><symbol id="spinner-button"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20"><path d="M20 10c0 5.523-4.477 10-10 10S0 15.523 0 10 4.477 0 10 0v2c-4.418 0-8 3.582-8 8s3.582 8 8 8 8-3.582 8-8h2z"/></svg></symbol>
			<symbol id="chevron-right"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10"><path d="M2 1l1-1 4 4 1 1-1 1-4 4-1-1 4-4"/></svg></symbol>
			<symbol id="tags-filled"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 18 18"><path d="M17.78 3.09C17.45 2.443 16.778 2 16 2h-5.165c-.535 0-1.046.214-1.422.593l-6.82 6.89c0 .002 0 .003-.002.003-.245.253-.413.554-.5.874L.738 8.055c-.56-.953-.24-2.178.712-2.737L9.823.425C10.284.155 10.834.08 11.35.22l4.99 1.337c.755.203 1.293.814 1.44 1.533z" fill-opacity=".55"/><path d="M10.835 2H16c1.105 0 2 .895 2 2v5.172c0 .53-.21 1.04-.586 1.414l-6.818 6.818c-.777.778-2.036.782-2.82.01l-5.166-5.1c-.786-.775-.794-2.04-.02-2.828.002 0 .003 0 .003-.002l6.82-6.89C9.79 2.214 10.3 2 10.835 2zM13.5 8c.828 0 1.5-.672 1.5-1.5S14.328 5 13.5 5 12 5.672 12 6.5 12.672 8 13.5 8z"/></svg></symbol>
			<symbol id="down-arrow"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 12 12"><path d="M10.817 7.624l-4.375 4.2c-.245.235-.64.235-.884 0l-4.375-4.2c-.244-.234-.244-.614 0-.848.245-.235.64-.235.884 0L5.375 9.95V.6c0-.332.28-.6.625-.6s.625.268.625.6v9.35l3.308-3.174c.122-.117.282-.176.442-.176.16 0 .32.06.442.176.244.234.244.614 0 .848"/></svg></symbol>
			<symbol id="arrow"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16"><path d="M16 8.1l-8.1 8.1-1.1-1.1L13 8.9H0V7.3h13L6.8 1.1 7.9 0 16 8.1z"/></svg></symbol>
			<symbol id="close"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16"><path d="M15.1 2.3L13.7.9 8 6.6 2.3.9.9 2.3 6.6 8 .9 13.7l1.4 1.4L8 9.4l5.7 5.7 1.4-1.4L9.4 8"/></svg></symbol>
			<symbol id="spinner-small"><svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32"><path d="M32 16c0 8.837-7.163 16-16 16S0 24.837 0 16 7.163 0 16 0v2C8.268 2 2 8.268 2 16s6.268 14 14 14 14-6.268 14-14h2z"/></svg></symbol></svg></div>


			<div class="shown-if-js" data-alternative-payments>
			</div>
		</header>';
		return $seccion;
	}

	function main_formulario($empresa, $resulSelectEstados, $resulSelectMunicipios, $resulSelectColonias, $datos ,$usuario){
		$tipoemtregasession1 = '';
		$tipoemtregasession2 = '';
		if ( $datos['TIPOENTREGA'] == 2) {
			$tipoemtregasession1 = 'selected';
		}
		elseif ($datos['TIPOENTREGA'] == 3) {
		 	$tipoemtregasession2 = 'selected';
		}
		else{
		}
		if ($usuario > 0) {
			$stylesesion = 'style="display: none;"';
			$emailinput = 'class="field__input" disabled';
			$email = '<input type="hidden" value="'.$datos['CORREO'].'" name="CORREO" required/>';
		} else {
			$stylesesion = '';
			$emailinput = 'class="field__input emailregistro" type="email" name="CORREO"';
			$email = '';
		}
		// $colonias = $this->getSelectColonias($resulSelectEstados, $datos); 
		$estados = $this->getSelectEstados($resulSelectEstados, $datos);
		$municipios = $this->getSelectMunicipios($resulSelectMunicipios, $datos);
		$colonias = $this->getSelectColonias($resulSelectColonias, $datos);
		$seccion = '';
		$seccion = $seccion .'<main class="main__content" role="main">
			<div class="step" data-step="contact_information" data-last-step="false">
				<form class=" contact_info"  action="index.php?step=shipping_method" accept-charset="UTF-8" method="post">
					<div class="step__sections">
						<div class="section section--contact-information">
							<div class="section__header">
								<div class="layout-flex layout-flex--tight-vertical layout-flex--loose-horizontal layout-flex--wrap">
									<h2 class="section__title layout-flex__item layout-flex__item--stretch" id="main-header" tabindex="-1">
										Información de contacto
									</h2>
									<p class="layout-flex__item" '.$stylesesion.'>
										<span aria-hidden="true">¿Ya tienes una cuenta?</span>
										<a href="?act=login">
											<span class="visually-hidden">¿Ya tienes una cuenta?</span>
											Iniciar sesión
										</a>
									</p>
								</div>
							</div>
							<div class="section__content" data-section="customer-information" data-shopify-pay-validate-on-load="false">
								<div class="fieldset">
									<div data-shopify-pay-email-flow="false" class="field field--required">
												<label class="field__label" for="CORREO">*Correo electrónico</label>
												<div class="field__input-wrapper">
													<input autocomplete="off" placeholder="*Correo electrónico" '.$emailinput.' size="30" id="CORREOUSUARIO" value="'.$datos['CORREO'].'" required/>
													'.$email.'
												</div>
											</div>
										</div> 						
									</div> 
								</div> 
								<div class="section section--shipping-address" data-shipping-address>
									<div class="section__header">
										<h2 class="section__title">
											Dirección de envío
										</h2>
									</div>
									<div class="section__content">
										<div class="fieldset">
											<div class="address-fields" data-address-fields>


												<div class="field field--required field--third field--show-floating-label" data-address-field="first_name">
													<label class="field__label" for="NOMBRE">*Nombre completo</label>
													<div class="field__input-wrapper">
														<input placeholder="*Nombre completo" class="field__input" size="30" type="text" name="NOMBRE" id="NOMBRE" value="'.$datos['NOMBRE'].'" required/>
													</div>
												</div>
												<div class="field field--required field--third field--show-floating-label" data-address-field="last_name">
													<label class="field__label" for="APELLIDOP">*Apellido paterno</label>
													<div class="field__input-wrapper">
														<input placeholder="*Apellido paterno" autocorrect="off" class="field__input" size="30" type="text" name="APELLIDOP" id="APELLIDOP" value="'.$datos['APELLIDOP'].'" required/>
													</div>
												</div>
												<div class="field field--required field--third field--show-floating-label" data-address-field="last_name">
													<label class="field__label" for="APELLIDOM">*Apellido materno</label>
													<div class="field__input-wrapper">
														<input placeholder="*Apellido materno" autocorrect="off" class="field__input" size="30" type="text" name="APELLIDOM" id="APELLIDOM" value="'.$datos['APELLIDOM'].'" required/>
													</div>
												</div>

												'.
												/*<div class="field field--required"  data-autocomplete-field-container="true">
													<label class="field__label" for="TIPOENTREGA">* Modo de entrega</label>
													<div class="field__input-wrapper field__input-wrapper--select">
														<select size="1" class="field__input field__input--select" aria-required="true" name="TIPOENTREGA" id="TIPOENTREGA" required>
															<option value="">*Seleccionar modo de entrega</option>
															<option '.$tipoemtregasession1.' value="2">Domicilio</option>
															<option '.$tipoemtregasession2.' value="3">Sucursal</option>
														</select>
														<div class="field__caret">
															<svg class="icon-svg icon-svg--color-adaptive-lighter icon-svg--size-10 field__caret-svg" role="presentation" aria-hidden="true" focusable="false"> <use xlink:href="#caret-down" /> </svg>
														</div>
													</div>
												</div>*/'

												<div data-address-field="address2" class="field field--required formDomicilio">
													<label class="field__label" for="CODIGOPOSTAL">*Código postal</label>
													<div class="field__input-wrapper">
														<input placeholder="*Código postal" class="field__input inputDomicilio codigo_postal" aria-required="true" size="30" type="text" name="CODIGOPOSTAL" id="CODIGOPOSTAL" value="'.$datos['CODIGOPOSTAL'].'" maxlength="5" required/>
													</div>
												</div>

												<!-- Domicilio -->
												

												'.$estados.'

												'.$municipios.'

												'.$colonias.'

												<div data-address-field="address2" class="field field--required field--third field--show-floating-label formDomicilio">
													<label class="field__label" for="CALLE">*Calle</label>
													<div class="field__input-wrapper">
														<input placeholder="*Calle" class="field__input inputDomicilio" aria-required="true" size="30" type="text" name="CALLE" id="CALLE" value="'.$datos['CALLE'].'" required/>
													</div>
												</div>

												<div data-address-field="address2" class="field field--required field--third field--show-floating-label formDomicilio">
													<label class="field__label" for="NUMEROEXT">*Número exterior</label>
													<div class="field__input-wrapper">
														<input placeholder="*Número exterior" class="field__input inputDomicilio" aria-required="true" size="30" type="text" name="NUMEROEXT" id="NUMEROEXT" value="'.$datos['NUMEROEXT'].'" required/>
													</div>
												</div>

												<div data-address-field="address2" class="field field--third field--show-floating-label formDomicilio">
													<label class="field__label" for="NUMEROINT">Número interior</label>
													<div class="field__input-wrapper">
														<input placeholder="Número interior" class="field__input " size="30" type="text" name="NUMEROINT" id="NUMEROINT" value="'.$datos['NUMEROINT'].'" />
													</div>
												</div>

												<div data-address-field="address2" class="field--half field field--required formDomicilio">
													<label class="field__label" for="REFERENCIA">Referencia</label>
													<div class="field__input-wrapper">
														<input placeholder="Referencia" class="field__input" aria-required="true" size="30" type="text" name="REFERENCIA" id="REFERENCIA" value="'.$datos['REFERENCIA'].'" />
													</div>
												</div>


												<!-- Input -->

												<div data-address-field="address2" class="field--half field field--required" id="formPhone">
													<label class="field__label" for="TELEFONO">*Número de contacto</label>
													<div class="field__input-wrapper">
														<input placeholder="*Telefono" class="field__input" aria-required="true" size="30" type="text" name="TELEFONO" id="TELEFONO" value="'.$datos['TELEFONO'].'" required/>
													</div>
												</div>
												
												<!-- Sucursal -->

												'.
												/*<div data-address-field="address2" class="field--half field field--required" id="formEmp">
													<label class="field__label" for="DIRECCIONEMPRESA">Dirección de la empresa</label>
													<div class="field__input-wrapper">
														<input placeholder="Dirección de la empresa" class="field__input" aria-required="true" size="30" type="text" name="DIRECCIONEMPRESA" id="DIRECCIONEMPRESA" value="'.$empresa['DIRECCIONEMPRESA'].'" disabled/>
													</div>
												</div>*/
												'


										</div> 
									</div> 
								</div>
							</div>
							<div class="step__footer" data-step-footer>
								<button  name="button" type="submit" id="continue_button" class="step__footer__continue-btn btn" aria-busy="false">
									<span class="btn__content" data-continue-button-content="true">Continuar con el envío</span>
									<svg class="icon-svg icon-svg--size-18 btn__spinner icon-svg--spinner-button" aria-hidden="true" focusable="false"> 
										<use xlink:href="#spinner-button" /> </svg>
								</button>
								<a class="" href="?act=cart"><svg focusable="false" aria-hidden="true" class="icon-svg icon-svg--color-accent icon-svg--size-10 previous-link__icon" role="img" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10"><path d="M8 1L7 0 3 4 2 5l1 1 4 4 1-1-4-4"/></svg><span class="step__footer__previous-link-content">Volver al carrito</span></a>
							</div>
						</div>
					</form>
				</div>
			</main>';
		return $seccion;
	}

	function footer_main($banner_datos){
		global $_POLITICASPRIVACIDAD,$_TERMINOSCONDICIONES;
		$seccion = '';
		$seccion = $seccion .'<footer class="main__footer" role="contentinfo">
			<ul class="policy-list" >
				<li class="policy-list__item" style="font-size:16px;">
					<a href="'.$_POLITICASPRIVACIDAD.'" target="_blank">Políticas de privacidad</a>
				</li>
				<li class="policy-list__item" style="font-size:16px;">
					<a href="'.$_TERMINOSCONDICIONES.'" target="_blank">Términos y condiciones</a>
				</li>
			</ul>
				
		</footer>';
		return $seccion;
	}

	function sidebar_header($banner_datos){
		$seccion = '<div class="sidebar__header">
			<a class="logo logo--left" href=""><img alt="" class="logo__image logo__image--medium" src="" /></a>
			<h1 class="visually-hidden">
				Información
			</h1>
		</div>';
		$seccion = $seccion .'';
		return $seccion;
	}

	function tabla_productos($productos){
		global $_SISTEMA_SESION;
		
		$seccion = '';
		$seccion = $seccion .'<div class="order-summary__section order-summary__section--product-list">
									<div class="order-summary__section__content">
										<table class="product-table">
											<caption class="visually-hidden">Carrito de compras</caption>
											<thead class="product-table__header">
												<tr>
													<th scope="col"><span class="visually-hidden">Imagen del producto</span></th>
													<th scope="col"><span class="visually-hidden">Descripción</span></th>
													<th scope="col"><span class="visually-hidden">Cantidad</span></th>
													<th scope="col"><span class="visually-hidden">Precio</span></th>
												</tr>
											</thead>
											<tbody data-order-summary-section="line-items">';
											foreach ($productos as $key => $vlProductos) {
												if (isset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['CFVPRECIOSCONIVA']) && $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['CFVPRECIOSCONIVA'] == 1 ) {
			$precio = number_format($vlProductos['IMPORTECONNIMPUESTO'],2);
		} else {
			$precio = number_format($vlProductos['IMPORTESINIMPUESTO'],2);
		}
												$urlImagen = ($vlProductos['PROFOTO']!=NULL)?FILE_ROOT.trim($vlProductos['PROFOTO'],'../'):$this->defaultImagen(1);
							$seccion = $seccion .'<tr class="product" data-product-id="" data-variant-id="" data-product-type="" data-customer-ready-visible>
													<td class="product__image">
														<div class="product-thumbnail ">
															<div class="product-thumbnail__wrapper">
																<img alt="" class="product-thumbnail__image" src="'.$urlImagen.'" />
															</div>
															<span class="product-thumbnail__quantity" aria-hidden="true">'.$vlProductos['CANTIDAD'].'</span>
														</div>

													</td>
													<th class="product__description" scope="row">
														<span class="product__description__name order-summary__emphasis">'.$vlProductos['PRODESCRIPCIONOL'].'</span>
													</th>
													<td class="product__quantity visually-hidden">
														'.$vlProductos['CANTIDAD'].'
													</td>
													<td class="product__price">
														<span class="order-summary__emphasis skeleton-while-loading">$'.$precio.'</span>
													</td>
												</tr>';
											}
						$seccion = $seccion .'</tbody>
										</table>
										<div class="order-summary__scroll-indicator" aria-hidden="true" tabindex="-1">
											Desplázate para ver mas artículos
											<svg aria-hidden="true" focusable="false" class="icon-svg icon-svg--size-12"> <use xlink:href="#down-arrow" /> </svg>
										</div>
									</div>
								</div>';
		return $seccion;
	}


	function tabla_totales($totales, $TIPOENTREGAINFO){
		global $_SISTEMA_SESION;
		$envio ='$0.00';
		if (isset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']) && !empty($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']) && $TIPOENTREGAINFO == '2') {
			$envio ='$'.number_format($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO'],2);
			$totales['TOTAL'] =  $totales['TOTAL'] + $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO'];

		}
		$seccion = '';
		$seccion = $seccion .'<div class="order-summary__section order-summary__section--total-lines" data-order-summary-section="payment-lines">
									<table class="total-line-table">
										<caption class="visually-hidden">Resumen de costos</caption>
										<thead>
											<tr>
												<th scope="col"><span class="visually-hidden">Descripción</span></th>
												<th scope="col"><span class="visually-hidden">Precio</span></th>
											</tr>
										</thead>
										<tbody class="total-line-table__tbody">
											<tr class="total-line total-line--subtotal">
												<th class="total-line__name" scope="row">Subtotal</th>
												<td class="total-line__price">
													<span class="order-summary__emphasis skeleton-while-loading" >
													$'.number_format($totales['SUBTOTAL'],2).'
													</span>
												</td>
											</tr>

											<tr class="total-line total-line--subtotal">
												<th class="total-line__name" scope="row">Impuesto</th>
												<td class="total-line__price">
													<span class="order-summary__emphasis skeleton-while-loading" >
														$'.number_format($totales['IMPUESTO'],2).'
													</span>
												</td>
											</tr>

											<tr class="total-line total-line--shipping">
												<th class="total-line__name" scope="row">
													<span>
														Envíos
													</span>
												</th>
												<td class="total-line__price">
													<span  id="enviocarrito" class="skeleton-while-loading order-summary__small-text">
														'.$envio.'
													</span>
												</td>
											</tr>
										</tbody>
										<tfoot class="total-line-table__footer">
											<tr class="total-line">
												<th class="total-line__name payment-due-label" scope="row">
													<span class="payment-due-label__total">Total</span>
													
												</th>
												<td class="total-line__price payment-due" data-presentment-currency="MXN">
													<span class="payment-due__currency remove-while-loading">MXN</span>
													<span  id="totalcarrito" class="payment-due__price skeleton-while-loading--lg" data-checkout-payment-due-target="">
														$'.number_format($totales['TOTAL'],2).'
													</span>
												</td>
											</tr>
										</tfoot>
									</table>
								</div>';
		return $seccion;
	}

	function total_final($banner_datos){
		$seccion = '';
		$seccion = $seccion .'<div class="visually-hidden" data-order-summary-section="accessibility-live-region">
			<div aria-live="polite" aria-atomic="true" role="status">
				Precio total actualizado:
				<span data-checkout-payment-due-target="">
				$0.00
				</span>
			</div>
		</div>';
		return $seccion;
	}

	function aside_html($productos, $totales, $TIPOENTREGAINFO){
		$sidebar_header = $this->sidebar_header();
		$tabla_productos = $this->tabla_productos($productos);
		$tabla_totales = $this->tabla_totales($totales, $TIPOENTREGAINFO);
		$total_final = $this->total_final($totales);
		$seccion = '';
		$seccion = $seccion .'<aside class="sidebar" role="complementary">
				'.$sidebar_header.'
			<div class="sidebar__content">
				<div id="order-summary" class="order-summary order-summary--is-collapsed" data-order-summary>
					<h2 class="visually-hidden-if-js">Resumen del pedido</h2>
					<div class="order-summary__sections">
							'.$tabla_productos.'
							'.$tabla_totales.'
					</div>
				</div>
					'.$total_final.'
			</div>
		</aside>';
		return $seccion;
	}

	function form_contacto($dtEmpresa, $datosform, $resulSelectEstados, $resulSelectMunicipios, $resulSelectColonias, $step, $usuario){
		
		$main_header = $this->header_nav_main($dtEmpresa, $step, $datosform);
		$main_formulario = $this->main_formulario($dtEmpresa, $resulSelectEstados, $resulSelectMunicipios, $resulSelectColonias, $datosform, $usuario);
		$footer_main = $this->footer_main($dtEmpresa);
		$seccion = '';
		$seccion = $seccion .'<div class="main">
			'.$main_header.'
			'.$main_formulario.'
			'.$footer_main.'
		</div>';
		return $seccion;
	}


	

	function seccion_informacion($information, $dtEmpresa){
		global $_SISTEMA_SESION;
		$CALLE = ( isset($information['CALLE']) )?$information['CALLE'].' ':'';
		$NUMEROEXT = ( isset($information['NUMEROEXT']) )?$information['NUMEROEXT'].' ':'';
		$NUMEROINT = ( isset($information['NUMEROINT']) )?$information['NUMEROINT'].', ':'';
		$CODIGOPOSTAL =( isset($information['CODIGOPOSTAL']) )?'C.P. '.$information['CODIGOPOSTAL'].', ':'';
		$COLONIA = ( isset($information['NOMBRECOLONIA']) )?$information['NOMBRECOLONIA'].', ':'';
		$NOMBREMUNICIPIO = ( isset($information['NOMBREMUNICIPIO']) )?' '.$information['NOMBREMUNICIPIO']:'';
		$estado = ( isset($information['NOMBREESTADO']) )?' '.$information['NOMBREESTADO']:'';
		$estado = $estado.', México';

		
			$dirección = $CALLE.$NUMEROEXT.$NUMEROINT.$CODIGOPOSTAL.$COLONIA.$NOMBREMUNICIPIO.$estado;
		
		
		$dirección = trim($dirección,', ');
		$seccion = '';
		$seccion = $seccion .'<div role="table" class="content-box__row content-box__row--tight-spacing-vertical">
								<div role="row" class="review-block">
									<div class="review-block__inner">
										<div role="rowheader" class="review-block__label">
											Contacto
										</div>
										<div role="cell" class="review-block__content">
											<bdo dir="ltr">'.$information['CORREO'].'</bdo>
												</div>
											</div>
											<div role="cell" class="review-block__link">
												<a class="link--small" href="index.php?step=contact_information">
													<span aria-hidden="true">Cambiar</span>
													<span class="visually-hidden">Cambiar información de contacto</span>
												</a>
											</div>
										</div>
										<div role="row" class="review-block">
											<div class="review-block__inner">
												<div role="rowheader" class="review-block__label">
													Enviar a
												</div>
												<div role="cell" class="review-block__content">
													<address class="address address--tight">
														'.$dirección.'
													<address>
												</div>
											</div>
											<div role="cell" class="review-block__link">
												<a class="link--small" href="index.php?step=contact_information">
													<span aria-hidden="true">Cambiar</span>
													<span class="visually-hidden">Cambiar dirección de envío</span>
												</a>
											</div>
										</div>';
									if ($_SESSION[$_SISTEMA_SESION]['VIEW']['step'] == 'payment_method' && $_GET['step'] == 'payment_method') {
									$seccion = $seccion .'
										<div role="row" class="review-block">
											<div class="review-block__inner">
												<div role="rowheader" class="review-block__label">
													Envío
												</div>
												<div role="cell" class="review-block__content" data-review-section="shipping-cost">

													'.$information['MODOENTREGA'].'
													 
												</div>
											</div>
											<div role="cell" class="review-block__link">
												<a href="?step=shipping_method">
													<span aria-hidden="true">Cambiar</span>
													<span class="visually-hidden">Cambiar método de envío</span>
												</a>
											</div>
										</div>';
									}

									$seccion = $seccion .'</div>
								</div>
							</div>';
		return $seccion;
	}

	
	function form_pago($dtEmpresa, $contact_information, $payment_method, $resulSelectFormaPago){
		$metodoPago =  $this->getSelectFormasPago($resulSelectFormaPago, $payment_method);
		$header_nav_main = $this->header_nav_main($dtEmpresa);
		$seccion_informacion = $this->seccion_informacion($contact_information, $dtEmpresa);
		$footer_main = $this->footer_main($dtEmpresa);
		$seccion = '';
		$submit = 'type="submit"';
		if ($resulSelectFormaPago == NULL || $resulSelectFormaPago == '') {
		$submit = 'type="button" disabled';
		}

		$seccion = $seccion .'<div class="main">
		'.$header_nav_main.'
		<main class="main__content" role="main">
			<div class="step" data-step="payment_method" data-last-step="true">
				<div class="step__sections">
					<div class="section">
						<div class="content-box">
							'.$seccion_informacion.'
							
							<form id="finaliza_pedido" class="edit_checkout  finaliza_pedido" data-payment-form="" action="" accept-charset="UTF-8" method="post">
								<input type="hidden" name="_method" value="patch" />
								<input type="hidden" name="authenticity_token" value="df" />
								<input type="hidden" name="previous_step" id="previous_step" value="payment_method" />
								<input type="hidden" name="step" />
								<input type="hidden" name="s" id="s" />
								<div class="section section--payment-method" data-payment-method>
									<div class="section__header">
										<h2 class="section__title" id="main-header" tabindex="-1">Pago</h2>
										
									</div>
									<div class="section__content">
										<div data-payment-subform="required">
											<fieldset class="content-box">
												<legend class="visually-hidden">Selecciona un método de pago</legend>
													'.$metodoPago.'
											</fieldset>
										</div> 
										<div data-payment-subform="gift_cards" class="hidden">
											
											<div class="content-box blank-slate">
												<div class="content-box__row">
													<i class="blank-slate__icon icon icon--free-tag"></i>
													<p></p>
												</div>
											</div>
										</div>
										<div data-payment-subform="free" class="hidden"></div>
									</div> 
								</div>
							
								<div class="step__footer" data-step-footer>
									<input type="hidden" name="complete" value="1" />
									<div class="shown-if-js">
										<button name="button" '.$submit.' id="continue_button" class="step__footer__continue-btn btn" aria-busy="false"><span class="btn__content" data-continue-button-content="true">Finalizar el pedido</span><svg class="icon-svg icon-svg--size-18 btn__spinner icon-svg--spinner-button" aria-hidden="true" focusable="false"> <use xlink:href="#spinner-button" /> </svg></button>
									</div>
									
									<a class="step__footer__previous-link" href="?step=shipping_method">
										<svg focusable="false" aria-hidden="true" class="icon-svg icon-svg--color-accent icon-svg--size-10 previous-link__icon" role="img" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10">
											<path d="M8 1L7 0 3 4 2 5l1 1 4 4 1-1-4-4"/>
										</svg>
										<span class="step__footer__previous-link-content">Volver a envío</span></a>
								</div>
							</form>
						</div>
					</div>
			</main>
				'.$footer_main.'
		</div>';
		return $seccion;
	}

	function formasDeEnvio($enviosArray){
		global $_SISTEMA_SESION;
		$seccion = '';
		$select_input = '';
		$findTabulador = 0;
		$selecion_session = ($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'] > 0)?$_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR']:0;
		
		// $selecion_session = $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'];

		$checked = ($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'] == '0')?'checked="checked"':'';
		$seccion = '<div class="content-box__row">
						<div class="radio-wrapper">
							<div class="radio__input">
								<input class="input-radio shipping_class" type="radio" name="ENVIO" id="0" value="0" '.$checked.' required>
							</div>
							<label class="radio__label" aria-hidden="true" for="1">
								<span class="radio__label__primary" data-shipping-method-label-title="Envío a Domicilio ">
									Recoger en tienda
								</span>
								<span class="radio__label__accessory">
									<span class="content-box__emphasis">
										Gratis
									</span>
								</span>
							</label>
						</div> <!-- /radio-wrapper-->
					</div>';
		
		foreach ($enviosArray as $key => $vfvalue) {
			if ($selecion_session == $vfvalue['IDTABULADOR']) {
				$select_input = 'checked="checked"';
				$findTabulador = 1;
			}
			$vfvalue['COLONIA'] = (!empty($vfvalue['COLONIA']))?'('.$vfvalue['COLONIA'].')':'';
			$seccion = $seccion . '
			<div class="content-box__row">
				<div class="radio-wrapper">
					<div class="radio__input">
						<input class="input-radio shipping_class" type="radio" name="ENVIO" id="'.$vfvalue['IDTABULADOR'].'" value="'.$vfvalue['IDTABULADOR'].'" '.$select_input.' required>
					</div>
					<label class="radio__label" aria-hidden="true" for="14">
						<span class="radio__label__primary" data-shipping-method-label-title="Envío a Domicilio ">
							 '.$vfvalue['NOMBREPROVEEDOR_TIPO'].' '.$vfvalue['COLONIA'].'
						</span>
						<span class="radio__label__accessory">
							<span class="content-box__emphasis">
								'.$vfvalue['TABPRECIOVENTA$'].'
							</span>
						</span>
					</label>
				</div> <!-- /radio-wrapper-->
			</div> ';
			$select_input = '';
		}

		


		return $seccion;
	}

	function form_envios($dtEmpresa, $contact_information, $payment_method, $resultFormasEnvio){
		$metodoPago =  $this->getSelectFormasPago($resulSelectFormaPago, $payment_method);
		$header_nav_main = $this->header_nav_main($dtEmpresa);
		$seccion_informacion = $this->seccion_informacion($contact_information, $dtEmpresa);
		$footer_main = $this->footer_main($dtEmpresa);
		$tiposenvio = $this->formasDeEnvio($resultFormasEnvio);
		$seccion = '';
		

		$seccion = $seccion .'<div class="main">
		'.$header_nav_main.'
		<main class="main__content" role="main">
			<div class="step" data-step="payment_method" data-last-step="true">
				<div class="step__sections">
					<div class="section">
						<div class="content-box">
							'.$seccion_informacion.'
							
							<form class="shipping_info" data-payment-form="" action="" accept-charset="UTF-8" method="post">
								
								<div class="section section--payment-method" style="padding-top:42px;">
									<div class="section__header">
										<h2 class="section__title" id="main-header" tabindex="-1">Envío</h2>
										
									</div>
									

									<div class="section__content">
										<fieldset class="content-box" data-shipping-methods="">
											<legend class="visually-hidden">Selecciona un método de envío</legend>

											

											'.$tiposenvio.'

											
											
										</fieldset>
									</div>

									

								</div>
							
								<div class="step__footer" data-step-footer>
									<input type="hidden" name="complete" value="1" />
									<div class="shown-if-js">
										<button name="button" type="submit" id="continue_pago" class="step__footer__continue-btn btn" aria-busy="false">Continuar con el pago</button>
									</div>
									
									<a class="step__footer__previous-link" href="?step=contact_information"><svg focusable="false" aria-hidden="true" class="icon-svg icon-svg--color-accent icon-svg--size-10 previous-link__icon" role="img" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10"><path d="M8 1L7 0 3 4 2 5l1 1 4 4 1-1-4-4"/></svg><span class="step__footer__previous-link-content">Volver a información</span></a>
								</div>
							</form>
						</div>
					</div>
			</main>
				'.$footer_main.'
		</div>';
		return $seccion;
	}


	function banner($banner_datos){
		$seccion = '';
		$seccion = $seccion .'';
		return $seccion;
	}

	function getSelectEstados($rstData, $optionSeleccionado)
	{/*Construye html para select colonias*/
		$idSelect='ESTADO';
		$etiquetaSelect='*Estado';

		$selectedDefault=is_null($optionSeleccionado)?'selected':'';

		/*contruye las opciones*/
		$html_options='<option '.$selectedDefault.' value="">*Seleccionar estado</option>';
		foreach ($rstData as $key => $value) {
			$selected=$value['IDESTADO']==$optionSeleccionado['ESTADO']?'selected':'';

			$html_options.='<option '.$selected.' value="'.$value['IDESTADO'].'">'.$value['NOMBREESTADO'].'</option>';
		}

		$seccion='
        <div class="field field--required field--third formDomicilio"  data-autocomplete-field-container="true">
            <label class="field__label" for="'.$idSelect.'">'.$etiquetaSelect.'</label>
            <div class="field__input-wrapper field__input-wrapper--select">

                <select size="1" class="field__input field__input--select select_buscador selectestados getdomicilio" aria-required="true" name="'.$idSelect.'" id="'.$idSelect.'" required>
                    '.$html_options.'
                </select>
                <input type="hidden" name="NOMBREESTADO" id="NOMBREESTADO" value=""/>
                
                <div class="field__caret">
                    <svg class="icon-svg icon-svg--color-adaptive-lighter icon-svg--size-10 field__caret-svg" role="presentation" aria-hidden="true" focusable="false"> <use xlink:href="#caret-down"></use> </svg>
                </div>
            </div>
        </div>

		';
		return $seccion;
	}

	function getSelectMunicipios($rstData, $optionSeleccionado)
	{/*Construye html para select colonias*/
		$idSelect='MUNICIPIO';
		$etiquetaSelect='*Municipio';

		$selectedDefault=is_null($optionSeleccionado)?'selected':'';

		/*contruye las opciones*/
		$html_options='<option '.$selectedDefault.' value="">*Seleccionar municipio</option>';
		foreach ($rstData as $key => $value) {
			$selected=$value['IDMUNICIPIO']==$optionSeleccionado['MUNICIPIO']?'selected':'';

			$html_options.='<option '.$selected.' value="'.$value['IDMUNICIPIO'].'">'.$value['NOMBREMUNICIPIO'].'</option>';
		}

		$seccion='
        <div class="field field--required field--third formDomicilio"  data-autocomplete-field-container="true">
            <label class="field__label" for="'.$idSelect.'">'.$etiquetaSelect.'</label>
            <div class="field__input-wrapper field__input-wrapper--select">

                <select size="1" class="field__input field__input--select select_buscador selectmunicipios getdomicilio" aria-required="true" name="'.$idSelect.'" id="'.$idSelect.'" required>
                    '.$html_options.'
                </select>
                <input type="hidden" name="NOMBREMUNICIPIO" id="NOMBREMUNICIPIO" value=""/>
                
                <div class="field__caret">
                    <svg class="icon-svg icon-svg--color-adaptive-lighter icon-svg--size-10 field__caret-svg" role="presentation" aria-hidden="true" focusable="false"> <use xlink:href="#caret-down"></use> </svg>
                </div>
            </div>
        </div>

		';
		return $seccion;
	}

	function getSelectColonias($rstData, $optionSeleccionado)
	{/*Construye html para select colonias*/
		$idSelect='COLONIA';
		$etiquetaSelect='*Colonia';

		$selectedDefault=is_null($optionSeleccionado)?'selected':'';

		/*contruye las opciones*/
		$html_options='<option '.$selectedDefault.' value="">*Seleccionar colonia</option>';
		foreach ($rstData as $key => $value) {
			$selected=$value['IDCOLONIA']==$optionSeleccionado['COLONIA']?'selected':'';

			$html_options.='<option '.$selected.' value="'.$value['IDCOLONIA'].'">'.$value['COLONIA'].'</option>';
		}

		$seccion='
        <div class="field field--required field--third formDomicilio"  data-autocomplete-field-container="true">
            <label class="field__label" for="'.$idSelect.'">'.$etiquetaSelect.'</label>
            <div class="field__input-wrapper field__input-wrapper--select">

                <select style="height: 50px !important;" size="1" class="select2-buscador field__input field__input--select select_buscador selectcolonias " aria-required="true" name="'.$idSelect.'" id="'.$idSelect.'" required>
                    '.$html_options.'
                </select>

                <input type="hidden" name="NOMBRECOLONIA" id="NOMBRECOLONIA" value=""/>
                <div class="field__caret">
                    <svg class="icon-svg icon-svg--color-adaptive-lighter icon-svg--size-10 field__caret-svg" role="presentation" aria-hidden="true" focusable="false"> <use xlink:href="#caret-down"></use> </svg>
                </div>
            </div>
        </div>

		';
		return $seccion;
	}

	function getSelectFormasPago($rstData, $optionSeleccionado)
	{/*Construye html para select forma de pago*/
		$seccion='';
		$idSelect='SELECTFORMAPAGO';
		$etiquetaSelect='* Forma de pago';

		$selectedDefault=is_null($optionSeleccionado)?'selected':'';

		/*contruye las opciones*/
		$html_options='<option '.$selectedDefault.' value="">Seleccionar</option>';
		foreach ($rstData as $key => $value) {
			$estilo='';
			/*Servicios de pago*/
			if($value['IDFORMAPAGOPROVEEDOR']!=NULL && $value['IDFORMAPAGOPROVEEDOR']>0){
				$html_ServicioPago = $this->getServicioPago($value['IDFORMAPAGOPROVEEDOR']);
				$estilo='';
			}else{
				$html_ServicioPago = '';
			}
			$seleccion = ( $value['IDFORMAPAGO'] == $optionSeleccionado['FORMAPAGO'] )?'checked':'';

			$classcheck = ( $value['IDFORMAPAGO'] == $optionSeleccionado['FORMAPAGO'] )?'classcheck':'';
			$selectedDefault=is_null($optionSeleccionado['FORMAPAGO'])?'selected':

			

			$seccion=$seccion.'
	        
	        <div class="radio-wrapper content-box__row " data-gateway-group="manual." data-gateway-name="manual" data-select-gateway="'.$key.'">
				<div class="radio__input">
					<input class="input-radio payment_class" id="'.$value['IDFORMAPAGOMENSAJE'].'" aria-expanded="true" type="radio" value="'.$value['IDFORMAPAGO'].'" name="FORMAPAGO" '.$seleccion.' required/>
				</div>
				<div class="radio__label">
					<label for="'.$value['IDFORMAPAGOMENSAJE'].'" class="radio__label__primary content-box__emphasis">
						'.$value['FORMAPAGO'].'
					</label>
				</div>
				
			</div>
			<div class="'.$classcheck.' radio-wrapper content-box__row content-box__row--secondary" data-subfields-for-gateway="'.$key.'" id="payment-gateway-subfields-'.$key.'">

				<div class="blank-slate" data-order-summary-section="manual" '.$estilo.'>
					<p>'.$value['MENSAJE'].'</p>
				</div>
				<div class="content-payment-form" >
					<input type="hidden" id="serviciopago_'.$value['IDFORMAPAGOMENSAJE'].'" value="'.$value['IDFORMAPAGOPROVEEDOR'].'">
					'.$html_ServicioPago.'

				</div>
			</div>
			';
		}
		return $seccion;

	}

	function getServicioPago($idformapagoproveedor){
		global $template_ruta;
		$html_ServicioPago = '';
		switch ($idformapagoproveedor) {
			
			case 1:
			$html_ServicioPago = '
			<div class="">
				<input type="hidden" name="token_id" id="token_id">
				<div class="section__header">
					<h2 class="section__title text-center"></h2>
					<div class="top_card_info">
						<img src="wdv2/templates/WEBPEDIDO/image/cards3.png">
		            </div>
				</div>
				<div class="section__content">
					<div class="fieldset">
						<div class="address-fields" data-address-fields="">
							<!-- tarjeta -->
							<!-- Nombre titular -->

							<div class="field--half field field--show-floating-label ">
								<div class="field__input-wrapper">
									<label class="box_label">Nombre del titular</label>
						
									<input required placeholder="Como aparece en la tarjeta" class="field__input box_input" type="text" autocomplete="off" data-openpay-card="holder_name">
								</div>
							</div>
							
							<!-- Numero de tarjeta -->
							<div class="field--half field field--show-floating-label ">
								<div class="field__input-wrapper">
									<label class="box_label">Número de tarjeta</label>
						
									<input placeholder="" class="field__input box_input input-number" size="30" type="text" required="" autocomplete="off" data-openpay-card="card_number" maxlength="16">
								</div>
							</div>
							<!-- mes Año -->
							<div class="field--half field field--show-floating-label ">
								<div class="field__input-wrapper">
									<label class="box_label">Fecha de expiración</label>
									<input required placeholder="Mes" class="field__input_twin box_input input-number" type="text" data-openpay-card="expiration_month" autocomplete="off" maxlength="2">					
									<input placeholder="Año" class="field__input_twin float_right box_input input-number" type="text" required data-openpay-card="expiration_year" autocomplete="off" maxlength="2">
								</div>
							</div>

							<!-- digitos imagen -->
							<div class="field--half field field--show-floating-label ">
								<div class="field__input-wrapper">
									<label class="box_label">Código de seguridad</label>
									<input placeholder="3 dígitos" class="field__input_twin box_input input-number"  type="text" required autocomplete="off" data-openpay-card="cvv2" maxlength="4">
									<label class="label_spacing float_right"></label>
						
								</div>
							</div>


							<div class="field--half field field--show-floating-label ">
								<div class="field__input-wrapper">
									<div class="logo_servicio" style="background-image:url(wdv2/templates/WEBPEDIDO/image/openpay.png)">
											Transacciones realizadas vía:
									</div>
								</div>
							</div>
							
							<!-- Numero de tarjeta -->
							<div class="field--half field field--show-floating-label ">
								<div class="field__input-wrapper">
									<div class="shield_servicio" style="background-image:url(wdv2/templates/WEBPEDIDO/image/security.png)">
		                            		Tus pagos se realizan de forma segura con encriptación de 256 bits

		                        	</div>
								</div>
							</div>



							

						</div> 
					</div> 
				</div>
			</div> ';
			
			break;
			
		}
		return $html_ServicioPago;
	}



}

?>