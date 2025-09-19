<?php  


class Secciones
{
	/*Funciones generales*/
	function defaultImagen($index=0){
		global $template_ruta;
		$imagen[0] = $template_ruta."images/intro-bg.jpg";
		$imagen[1] = $template_ruta."images/producto-sin-imagen.png";
		//imagenes por default carrucel
		$imagen[2] =$template_ruta."images/ubiquiti.png";
		$imagen[3] =$template_ruta."images/cisco.png";
		$imagen[4] =$template_ruta."images/panasonic.png";
		$imagen[5] =$template_ruta."images/tenda.png";

		//Images Slider
		$imagen[6] =$template_ruta."images/slider/MQC1S.png";
		$imagen[7] =$template_ruta."images/slider/MQC2S.png";
		$imagen[8] =$template_ruta."images/slider/MQC3S.png";
		$imagen[9] =$template_ruta."images/slider/MQC4S.png";

		// nav
		$imagen[10] = $template_ruta."images/Recursos_pagina/icono_lupa.png";
		$imagen[11] = $template_ruta."images/Recursos_pagina/ic_user.png";
		$imagen[12] = $template_ruta."images/Recursos_pagina/ic_carrito.png";
		$imagen[13] = $template_ruta."images/tarjetas.png";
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

	function actions($action,$idempresa,$sistemaSesion,$rstdata){
		$html_action = '';
		switch ($action) {
			case 'cart':
			$linkFinPedido=$sistemaSesion['VIEW']['step']==null?'contact_information':$sistemaSesion['VIEW']['step'];

			$subtotal=$sistemaSesion['CART']['TOTALES']['SUBTOTAL'];
			$impuesto=$sistemaSesion['CART']['TOTALES']['IMPUESTO'];
			$total=$sistemaSesion['CART']['TOTALES']['TOTAL'];

			$msgImpuesto=$sistemaSesion['CART']['DATOSEMPRESA']['MENSAJEIMPUESTO'];
			$incluyeImpuesto=$sistemaSesion['CART']['DATOSEMPRESA']['CFVPRECIOSCONIVA'];

			$html_productos='';
			foreach ($sistemaSesion['CART']['PRODUCTOS'] as $key => $value) {
				$idProMd5=$key;
				$importe=$incluyeImpuesto==1?$value['IMPORTECONNIMPUESTO']: $value['IMPORTESINIMPUESTO'];
				$precio=$incluyeImpuesto==1?$value['PRECIOCONIMPUESTO']: $value['PRECIOSINIMPUESTO'];
				$formato= ($value['IDFORMATO'] == 1)?'formato':'';
				$urlImagen = ($value['PROFOTO']!=NULL)?FILE_ROOT.trim($value['PROFOTO'],'../'):$this->defaultImagen(1);
				$html_productos.='
					<tr class="row-carlist">
						<td class="row-carlist" style="display: inline-flex;">
							<div class="content-carlist-img">
								<a href="?pd='.$idProMd5.'">
									<img class="carlist-img"  src="'.$urlImagen.'">
								</a>
							</div>
							<div class="content-carlist-producto">
								<h2 class="carlist-titulo">'.$value['PRODESCRIPCIONOL'].'</h2>
								<button class="btn btn-secondary carr-btn-color remove-producto" id="'.$idProMd5.'">Quitar</button>
							</div>
						</td>
						<td class="row-carlist">$'.number_format($precio, 2).'</td>
						<td class="row-carlist">
							<input class="input-white cantidad-producto '.$formato.'" id="'.$idProMd5.'" type="number" value="'.$value['CANTIDAD'].'" min="1">
						</td>
						<td class="row-carlist text-right">$'.number_format($importe, 2).'</td>
					</tr>

				';

			}


			$html_action = '
			<section id="carrito-compra">
				<div class="content-seccion-titulo"><h1 class="seccion-titulo">Detalle del pedido</h1></div>
				<div class="table-responsive">
					<table id="tCarrito" class="table">
						<thead>
							<tr class="row-carlist">
								<th>Producto</th>
								<th>Precio</th>
								<th>Cantidad</th>
								<th class="text-right">Importe</th>
							</tr>
						</thead>
						<tbody>
							'.$html_productos.'
						</tbody>
					</table>
				</div>
				<div class="content-totales-carrito">
					<table class="table-totales">
						<tbody>
							<tr>
								<td><div>Subtotal: </div></td>
								<td><div>$ '.number_format($subtotal, 2).' </div></td>
							<tr>
							<tr>
								<td><div>Impuesto: </div></td>
								<td><div>$ '.number_format($impuesto, 2).' </div></td>
							<tr>
							<tr>
								<td><div>Total: </div></td>
								<td><div>$ '.number_format($total, 2).' </div></td>
							<tr>
						</tbody>
					</table>
					<br><p>'.$msgImpuesto.'</p>
				</div>
				<div class="btn-actions-carrito ">
					<a href="/" class="btn btn-secondary carr-btn-color" style="margin-right:10px;">Seguir comprando</a>
					<a href="?step='.$linkFinPedido.'" class="btn btn-secondary carr-btn-color">Finalizar pedido</a>
				</div>
			</section>
			';

			break;

			case 'login':
				if ($sistemaSesion['USER']['IDUSUARIOOL'] != NULL && $sistemaSesion['USER']['IDUSUARIOOL'] > 0) {
					header("Location:/");
					exit();
				} else {
					$html_action = $this->login_formulario();
				}
			break;

			case 'registro':
				if ($sistemaSesion['USER']['IDUSUARIOOL'] != NULL && $sistemaSesion['USER']['IDUSUARIOOL'] > 0) {
					header("Location:/");
					exit();
				} else {
					$html_action = $this->registro_formulario($rstdata);
				}
			break;

			case 'ok':
				$html_action = $this->succes_ok();
			break;
			case 'fault':
				$html_action = $this->dontpanic_ok();
			break;
		}
		return $html_action;
	}

	function succes_ok(){
		global $_SISTEMA_SESION;
		if (!isset($_SESSION[$_SISTEMA_SESION]['OKMETODO'])) {
			header("Location:/");
		}
		$seccion = '';
		$seccion = $seccion.'
		<div class="section group">
			<div class="screen_ok">
				<h2 class="h2_ok">
					¡Gracias por su compra!
				</h2>
				<h5 class="h5_ok">Se realizó el pedido con éxito</h5>
				<a href="/" class="btn-gnral">Regresar a menú</a>
			</div> <!-- end login -->
		</div> ';
		unset($_SESSION[$_SISTEMA_SESION]['OKMETODO']);
		return $seccion;
	}

	function dontpanic_ok(){
		$seccion = '';
		$seccion = $seccion.'
		<div class="section group">
			<div class="screen_ok">
				<h2 class="h2_ok">
					¡Ooops lo sentimos!
				</h2>
				<h5 class="h5_ok">Porfavor vuelva a realizar el proceso de pago</h5>
				<a href="/?step=contact_information" class="btn-gnral">Volver a intentar</a>
			</div> <!-- end login -->
		</div> ';
		return $seccion;
	}

	function login_formulario(){
		$seccion = '';
		$seccion = $seccion.'
		<div class="section group">
			<div class="login login_sesion">
				<h2 class="h2_login">
					Ingresar
				</h2>
				<form id="login" action="index.php" method="POST" class="form-login">
					<fieldset class="fieldset_login">
						<p class="p_loggin ">
							<label for="CORREO">
								*Correo electrónico
							</label>
						</p>
						<p class="p_loggin ">
							<input type="email" name="CORREO" id="CORREO" required>
						</p>
						<p class="p_loggin ">
							<label for="CONTRASENA">
								*Contraseña
							</label>
						</p>
						<p class="p_loggin ">
							<input type="password" name="CONTRASENA" id="CONTRASENA" required>
						</p>
						<p class="p_loggin ">
							<input type="submit" value="Entrar">
						</p>
						<p class="p_loggin ">
							<a href="?act=registro" class="link_cuenta">¡Crear cuenta!</a>
						</p>
					</fieldset>
				</form>
			</div> <!-- end login -->
		</div> ';
		return $seccion;
	}

	function pre($dato,$tipoExit = null){
		echo "<pre class='pre-scrollable'><br>";
		print_r($dato);
		echo "<br></pre>";
		if ($tipoExit == 1) {
			exit();
		}
	}
	function getOptionSelect($etiquetaSelect, $campoId, $campoEtiqueta, $rstData, $optionSelected=null)
	{
		$html_options='<option value="">'.$etiquetaSelect.'</option>';
		foreach ($rstData as $key => $value) {
			$selected=$optionSelected==$value[$campoId]?'selected':'';
			$html_options.='<option '.$selected.' value="'.$value[$campoId].'">'.$value[$campoEtiqueta].'</option>';
		}
		return $html_options;
	}
	function getOptionstEstados($rstdata)
	{
		return $this->getOptionSelect('*Selecionar un estado','IDESTADO', 'NOMBREESTADO', $rstdata);
	}
	function getOptionstMunicipios($rstdata)
	{
		return $this->getOptionSelect('*Selecionar un municipio','IDMUNICIPIO', 'NOMBREMUNICIPIO', $rstdata);
	}
	function getOptionstColonias($rstdata)
	{
		return $this->getOptionSelect('*Selecionar una colonia','IDCOLONIA', 'COLONIA', $rstdata);
	}
	function registro_formulario($rstdata){

		$optionsEstados =$this->getOptionstEstados($rstdata);
		// $optionsEstados = $this->getSelectColonias($rstdata); 
		$seccion = '';
		$seccion = $seccion.'
		<div class="container-fluid carrito">
			<div class="row_login_login">
				<div class="col-form_login mx-auto text-center" id="registroF">
					<div class="form-margin1 login" >
						<h2 class="h2_login">Crear cuenta</h2>
						<div>
							<form id="FormRegistroUsuario" method="post" action="index.php" class="form-crear-cuenta-login">
								<div class="form-group row_login">
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="require form-control" name="NOMBRE" placeholder="* Nombre" required>
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="require form-control" name="APELLIDOP" placeholder="* Apellido paterno" required>
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="require form-control" name="APELLIDOM" placeholder="* Apellido materno" required>
										<br>
									</div>
								</div>
								<div class="form-group row_login">
									<div class="col-md-4_login mx-auto text-center">
										<input type="email" class="require form-control" name="CORREO"  placeholder="* Correo electrónico" required>
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center">
										<input type="password" class="require form-control setpassw" name="CONTRASENA" id="CONTRASENA" placeholder="* Contraseña" required>
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center">
										<input type="password" class="require form-control setpasswc" name="CONTRASENACONFIRMA" id="CONTRASENACONFIRMA" placeholder="* Confirmar contraseña" required>
										<br>
									</div>
								</div>
								<div class="form-group row_login">
									<div class="col-md-4_login mx-auto text-center content-select2">
										<select class="select2-buscador form-control" name="SELIDESTADO" id="SELIDESTADO" required>
											'.$optionsEstados.'
										</select>
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center content-select2">
										<input type="hidden" id="TXTMUNICIPIO" name="TXTMUNICIPIO">
										<select class="select2-buscador form-control"  name="SELIDMUNICIPIO" id="SELIDMUNICIPIO" required>
											<option value="">*Selecionar un municipio</option>
										</select>
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center content-select2">
										<select class="select2-buscador form-control" name="SELIDCOLONIA" id="SELIDCOLONIA" required>
											<option value="">*Selecionar una colonia</option>
										</select>
										<br>
									</div>
								</div>
								<div class="form-group row_login">
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="require form-control" id="CODIGOPOSTAL" name="CODIGOPOSTAL" placeholder="* Código postal" minlength="5" maxlength="5" required="">
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="require form-control" id="CALLE" name="CALLE" placeholder="* Calle" required="">
										<br>
									</div>
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="require form-control" id="NUMEROEXT" name="NUMEROEXT" placeholder="* Número exterior" required="">
										<br>
									</div>
								</div>
								<div class="form-group row_login">
									<div class="col-md-4_login mx-auto text-center">
										<input type="text" class="form-control" id="NUMEROINT" name="NUMEROINT" placeholder=" Número interior" >
										<br>
									</div>
									<div class="col-md-4_login text-center">
										<input type="text" class="require form-control" id="TELEFONO" name="TELEFONO" placeholder="* Teléfono de contacto" required="">
										<br>
									</div>
									<div class="col-md-4_login text-center">
										<input type="text" class="form-control" id="REFERENCIA" name="REFERENCIA" placeholder="Referencia"/>
										<br>
									</div>
								</div>
								<div class="form-group row_login">
									<div class="col-md-4_login mx-auto text-center">
										<input type="submit"  class="btn btn-gnral" value="Regístrate">
									</div>
								</div>
							</form>
						</div>
					</div>
				</div>
			</div>
		</div>
		';
		return $seccion;
	}

	function getSelectColonias($rstData)
	{/*Construye html para select colonias*/
		$idSelect='SELECTCOLONIAS';
		$etiquetaSelect='*Colonia';


		/*contruye las opciones*/
		$seccion='<option '.$selectedDefault.' value="">* Selecionar colonia</option>';
		foreach ($rstData as $key => $value) {
			$selected='';

			$seccion.='<option '.$selected.' value="'.$value['IDTABULADOR'].'">'.$value['COLONIA'].'</option>';
		}
		return $seccion;
}

	function getAction($action,$idempresa,$sistemaSesion,$rstdata){
		$html_action = $this->actions($action,$idempresa,$sistemaSesion,$rstdata);
		return $html_action;
	}

	/*Funciones para carrito de compras*/

	/*Funciones para tienda online*/
	function banner($banner_datos, $sistemaSesion, $sucursalesEmpresa, $idsucursalEmpresa,$pgUsarCarrito=NULL){
		/*
		$html_selectSucursales='';
		if (count($sucursalesEmpresa)>1) {
			$optionsSucursales='<option value="-1">Selecciona una sucursal</option>';
			foreach ($sucursalesEmpresa as $key => $value) {
				$selected=$idsucursalEmpresa==$value['IDSUCURSAL']?'selected':'';
				$optionsSucursales.='<option '.$selected.' value="'.$value['IDSUCURSAL'].'">'.$value['SUCURSAL'].'</option>';
			}

			$html_selectSucursales.='
				<div class="content-select-nav">
					<select id="SELECTSUCURSALES" class="select-nav">
				        '.$optionsSucursales.'
				    </select>
			    </div>';
		}*/
 
		$iconCarrito = '';
		$countCarrito=count($sistemaSesion['CART']['PRODUCTOS']);
		$titulo = $banner_datos['EMPPAGETITULO'];
		$img = ($banner_datos['EMPPAGELOGO']!=NULL)?$banner_datos['EMPPAGELOGO']:"";
		if ($img == '') {
			$logo = '<a href="/" class="navbar-brand" >'.$titulo.'</a>';
		}
		else{
			$logo = '<a href="/"><img class="img-logo" src="'.$banner_datos['EMPPAGELOGO'].'" alt="" /></a>';
		}
		$indicador = ($sistemaSesion['USER']['IDUSUARIOOL'] > 0)?'<span class="indicador-login fa-lg has-badge contador" ></span>':"";
		$info_user = ($sistemaSesion['USER']['IDUSUARIOOL'] > 0)?'<div class="dropdown-content" id="user_info"><a>'.$sistemaSesion['VIEW']['contact_information']['NOMBRECOMPLETO'].'</a><a href="#" class="sesionlogout">Cerrar sesión</a></div>':"";
		$iddatosusuario = ($sistemaSesion['USER']['IDUSUARIOOL'] > 0)?'id="user_acount"':"";
		$href = ($sistemaSesion['USER']['IDUSUARIOOL'] <= 0)?' href="?act=login"':"";

		if($pgUsarCarrito==1){
			$iconUser = '<spam class="spam-button-top">
						<a '.$href.' '.$iddatosusuario.' class="btn-top user ">
						
							<img class="" src="'.$this->defaultImagen(11).'" alt="" style="
							width: 35px;"/>
    						<!-- <i class="fa-color fa fa-2x fa-user divposicion"> -->
    							'.$indicador.'
    						<!-- </i> -->
						</a>
    					'.$info_user.'
					</spam>';
			$iconCarrito = '<spam class="spam-button-top">
						<a href="?act=cart" class="btn-top img-nav-carr" >
							<img class="" src="'.$this->defaultImagen(12).'" alt="" />
								<span id="contador" class="contador-car fa-lg has-badge contador" data-count="1">'.$countCarrito.'</span>
    					
						</a>
					</spam>';
		}
		

		$seccion = '';
		$seccion = $seccion .'<div class="logo">
			'.$logo.'
		</div>
		<div class="header_top_right">
			<div class="search_box">
				<form class="form-buscador">
					<button type="submit">
						<img class="" src="'.$this->defaultImagen(10).'" alt="" />
					</button>
					<input type="text" value="" placeholder="¿Qué estas buscando?" name="sh" required>
					
					'.$iconUser.'
					'.$iconCarrito.'
				</form>
			</div>
		</div>
		'/*.$html_selectSucursales.*/
		;
		return $seccion;
	}

	function submenu($menu){
		$htmlMenu = '';
		foreach ($menu as $key_menu => $val_menu) {
			
			if(isset($val_menu['SUBMENU'])){
				$href = 'href="?cl='.$val_menu['MD5IDCLASIFICACION'].'"';
				$htmlSubmenu = '<ul>'.$this->submenu($val_menu['SUBMENU']).'</ul>';
				$cssclase = 'class="li-submenu"';
				if($val_menu['IDCLAPADRE']==0){
					$urlImagen = ($val_menu['CLAIMAGEN'] !=NULL)?FILE_ROOT.trim($val_menu['CLAIMAGEN'],'../'):'';
					$iconClass=($val_menu['CLAICONOCLASS'] != null )? '<i class="'.$val_menu['CLAICONOCLASS'].'"></i>':'<img class="img-nav" src="'.$urlImagen.'" alt="">';
				}
			}else{
				$href = 'href="?cl='.$val_menu['MD5IDCLASIFICACION'].'"';
				$htmlSubmenu = '';
				$cssclase = '';
				if($val_menu['IDCLAPADRE']==0){
					$urlImagen = ($val_menu['CLAIMAGEN'] !=NULL)?FILE_ROOT.trim($val_menu['CLAIMAGEN'],'../'):'';
					$iconClass=($val_menu['CLAICONOCLASS'] != null )? '<i class="'.$val_menu['CLAICONOCLASS'].'"></i>':'<img class="img-nav" src="'.$urlImagen.'" alt="">';
					$cssclase = 'class="li-menu"';
				}
			}
			$htmlMenu = $htmlMenu.'<li '.$cssclase.'>
			'.$iconClass.'
			<a '.$href.'>'.$val_menu['CLASIFICACION'].'</a>'.$htmlSubmenu.'
			
			</li>';
			// $htmlMenu = $htmlMenu.'<li '.$cssclase.'><a '.$href.'>'.$val_menu['IDCLASIFICACION'].$val_menu['CLASIFICACION'].'</a>'.$htmlSubmenu.'</li>';
		}
		return $htmlMenu;
	}

	function menu($menuopciones,$templateServicioExtra,$pgDominioServicio,$colorMenu){
		global $httpRoot;
		$menu = $this->submenu($menuopciones);
		$subdominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".":"";
		$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
		foreach ($templateServicioExtra as $key => $value) {
			$url = ($value['CWSPRINCIPAL']==1)?$httpRoot.$subdominio.$dominio:$httpRoot.$subdominio.$value['CWSSERVICIO'].".".$dominio;
			$menu = $menu.'<li><a href="'.$url.'">'.$value['CWSTITULO'].'</a></li>';
		}
		$htmlMenu = '<div class="navigation '.$colorMenu.'"><a class="toggleMenu" href="#">MENÚ</a><ul class="nav">'.$menu.'</ul></div>';
		return $htmlMenu;
	}
	
	function menu_secundario($menuarticulos){
		$seccion = '';
		$seccion = $seccion .'<ul>
			<h3>Browse All Categories</h3>';
			foreach ($menuarticulos as $key => $vfmenu) {
				$seccion = $seccion .'<li><a href="'.$vfmenu['href'].'">'.$vfmenu['opcion'].'</a></li>';
			}
		$seccion = $seccion .'</ul>';
		return $seccion;
	}

	function catalogo_nav($clasificacion=NULL,$idclasificacion=NULL,$catTitulo='Productos:'){
		$nav = '';
		if($idclasificacion!=NULL){
			/*$nav = '<ul class="back-links">
					<li>Categoría:</li>
					<li><a href="#">Productos</a> ::</li>
					<li><a href="#">Nombre de producto</a></li>
					<div class="clear"></div>
				</ul>';*/
			$nav = '<ul class="back-links">
				<li>'.$catTitulo.'</li>
				<li><a href="?cl='.$idclasificacion.'">'.$clasificacion.'</a></li>
				<div class="clear"></div>
			</ul>';
		}else if($clasificacion!=NULL){
			$nav = '<ul class="back-links">
						<li>'.$catTitulo.'</li>
						<li><a>'.$clasificacion.'</a></li>
						<div class="clear"></div>
					</ul>';
		}
		return $nav;
	}

	function getHtmlNivelesNavegacion($catTitulo, $nivelesNavegacion)
	{
		$html_options='';
		foreach ($nivelesNavegacion as $key => $value) {
			$link=is_null($value['MD5IDCLASIFICACION'])?'':'href="?cl='.$value['MD5IDCLASIFICACION'].'"';
			$separador=$key==0?'':' &nbsp:: ';
			$html_options.='<li>'.$separador.'<a '.$link.'>  '.$value['CLASIFICACION'].'</a></li>';
			//echo $value['CLASIFICACION'];

		}
		$html_nav = '<ul class="back-links">
						<li>'.$catTitulo.'</li>
						'.$html_options.'
						<div class="clear"></div>
					</ul>';
		return $html_nav;
	}

	function getFiltrosProducto($rstData, $etiquetaFiltro, $campoId, $campoEtiqueta, $idCheckBox, $valoresDefault)
	{	
		$html_filtro_opciones='';
		foreach ($rstData as $key => $value) {
			$valorCheck=md5($value[$campoId]);
			$etiquetaCheck=$value[$campoEtiqueta];
			
			$checked='';
			if ($valoresDefault!=''){
				foreach ($valoresDefault as $keyDefault => $valueDefault) {
					if ($valueDefault==$valorCheck) $checked='checked="checked"';
				}
			} 

			$html_filtro_opciones.='
			<li>
				<a>
				<input  type="checkbox" '.$checked.' class="'.$idCheckBox.'" name="'.$idCheckBox.'" id="'.$valorCheck.'">'.$etiquetaCheck.'
				</a>
			</li>';
		}

		$html_filtro='
        <div class="categories content-filtro">
           <h3 class=""><div>'.$etiquetaFiltro.'</div></h3>
           <ul class="">
     			'.$html_filtro_opciones.'
            </ul>
        </div>      
		';
		return $html_filtro;
	}
	function getContentOrdenamiento($idOrdenamiento)
	{
		$html_filtro='
        <div class="categories content-filtro">
           <h3 class=""><div>Ordenar por</div></h3>
           <ul class="">
     			<li> <a ><input type="radio" '.($idOrdenamiento==1?'checked':'').' class="radioOrdenamiento" name="rdOrdenamiento" id="rdOrdenamiento" value="1">Precio: Menor a mayor</a></li>
     			<li> <a ><input type="radio" '.($idOrdenamiento==2?'checked':'').' class="radioOrdenamiento" name="rdOrdenamiento" id="rdOrdenamiento" value="2">Precio: Mayor a menor</a></li>
            </ul>
        </div>      
		';
		return $html_filtro;
	}

	function getContentFiltroPrecio($rangoPreciosValue)
	{
		$html_filtro='
        <div class="categories content-filtro">
           	<h3 class=""><div>Rango de precios</div></h3>
			<div class="content-slider-range">
	            <!-- etiqueta resultados -->
	            <input type="number" class="input-text rg-input" id="rgPrecioMin"  name="range" /> <label>-</label> 
	            <input type="number" class="input-text rg-input" id="rgPrecioMax"  name="range" />
	            <!-- control rango -->
	            <br>
	            <div class="layout-slider" style="width: 100%">
			      <span style="width: 100%;"><input id="Slider1" type="slider" name="price" value="'.$rangoPreciosValue.'" /></span>
			    </div>
	        </div>

        </div>      
		';
		return $html_filtro;
	}
	function catalogos($productos,$nivelesNavegacion,$catTitulo='', $rstMarcasEmpresa,  $idOrdenamiento, $marcasSeleccionadas, $rangoPreciosValue){
		//$this->pre($productos);
		
		$sinProductos= (count($productos)==0 || is_null($productos));

		$filtro_marcas=$this->getFiltrosProducto($rstMarcasEmpresa, 'Marcas ', 'IDMARCA', 'MARCA', 'checkMarcas', $marcasSeleccionadas);
		$filtro_ordenamiento=$this->getContentOrdenamiento($idOrdenamiento);
		// $filtro_rangoprecio=$this->getContentFiltroPrecio($rangoPreciosValue);

		/*CONTENEDOR DE LA SECCION IZQUIERDA*/
		$html_filtros='
		<button class="btn-menu-filtro btn btn-secondary accordion">FILTRAR POR</button>';

		$html_filtros.='<div class="content-bottom-left panel-accordion">';
		$html_filtros.=$filtro_ordenamiento;
		// $html_filtros.=$filtro_rangoprecio;
		$html_filtros.=$filtro_marcas;
		$html_filtros.='</div>';

		/*CONTENEDOR DE LA SECCION DERECHA*/
		$nav =$this->getHtmlNivelesNavegacion($catTitulo, $nivelesNavegacion);



		$html_productos='';
		
		//$count=0;
		foreach ($productos as $key => $provalores) {
			//echo $key;

			$html_precio='<p><span class="rupees">'.$provalores['PROPRECIOVENTAOL$'].'</span></p>';
			$margen='margin-top:29px;';
			if ($provalores['PRODESCUENTOACTIVOOL']==1) {
				$html_precio='<p class="text-subrayado">'.$provalores['PROPRECIOVENTAOL$'].'</p>'.
				'<p><span class="rupees">'.$provalores['PROPRECIOVENTADESCUENTOOL$'].'</span></p>';
				$margen='';
			}

			$nombre = $provalores['PRODESCRIPCIONOL'];
			$precio = $provalores['PRODESCUENTOACTIVOOL']==1?$provalores['PROPRECIOVENTADESCUENTOOL$']:$provalores['PROPRECIOVENTAOL$'];
			$md5producto = $provalores['MD5IDPRODUCTO'];
			$urlImagen = ($provalores['PROFOTO']!=NULL)?FILE_ROOT.trim($provalores['PROFOTO'],'../'):$this->defaultImagen(1);
			
			$count++;
			//$row='<div class="row" >';
			if($count===1){
				$row='<div class="row" >';
			}elseif($count >=0 && $count < 4){
				$row='';
			}
			elseif($count >= 4){
				//$row=($key%4 ==0)? '</><div class="row" >':'';
				if($key%4 ==0 ){
					$row='</div><div class="row" >';
				}else{
					$row='';
				}
			}else {
				$row='';
			}

			$html_productos .=$row.'
			<div class="col-6 col-md-3 col-lg-3 col-xl-3 card-product">
				<div class="images_1_of_4">
					<h4><a href="?pd='.$md5producto.'">'.$nombre.'</a></h4>

					<div class="img-pro">
						<a href="?pd='.$md5producto.'"><img src="'.$urlImagen.'" alt="" ></a>
					</div>
					<div class="row">
						<div class="col" style="padding: 0 !important;">
							<div class="price-details">
								<div class="price-number" style="'.$margen.'">
									'.$html_precio.'
								</div>
								<div class="add-cart">								
									<h4><a href="?pd='.$md5producto.'">Ver más</a></h4>
								</div>
								<div class="clear"></div>
							</div>
						</div>
					</div>
					
				</div>
									 
			</div>';
		}

		$seccion = '
		<div class="content-panel-filtro">
			'.$html_filtros.'
			<div class="content-bottom-right">
				'.$nav.'
				<div class="section group">
					'.($sinProductos?$this-> msgSinResultados(): $html_productos.'</div>').'
					
					<div class="clear"></div>
				</div>
			</div>
		</div>
		';

		return $seccion;
	}
	function CarruselFoter(){
		$seccion='';

		$seccion='
		<script>
			$(".slideshow-container > div:gt(0)").hide();

			setInterval(function() { 
			  $(".slideshow-container > div:first")
			  .fadeOut(1000)
			  .next()
			  .fadeIn(1000)
			  .end()
			  .appendTo(".slideshow-container");
			}, 3000);
		</script>
		<div class="slideshow-container">

			<div class="slide fade">
				<div class="flex">
					<img src="'.$this->defaultImagen(5).'" style="width:20%">
					<img src="'.$this->defaultImagen(4).'" style="width:20%">
					<img src="'.$this->defaultImagen(3).'" style="width:20%">
					<img src="'.$this->defaultImagen(2).'" style="width:20%">
				</div>
				
			</div>

			<div class="slide fade">
				<div class="flex">
					<img src="'.$this->defaultImagen(2).'" style="width:20%">
					<img src="'.$this->defaultImagen(3).'" style="width:20%">
					<img src="'.$this->defaultImagen(4).'" style="width:20%">
					<img src="'.$this->defaultImagen(5).'" style="width:20%">
				</div>
				
			</div>

			<div class="slide fade">
				<div class="flex">
					<img src="'.$this->defaultImagen(2).'" style="width:20%">
					<img src="'.$this->defaultImagen(3).'" style="width:20%">
					<img src="'.$this->defaultImagen(4).'" style="width:20%">
					<img src="'.$this->defaultImagen(5).'" style="width:20%">
				</div>
			</div>

		</div>

		';
		return $seccion;
	}

	function footer($varfooter){
		// $this->pre($varfooter);
		/*boton de whatsapp*/
		
		
		$codigoDePais=$varfooter['EMPCODIGODEPAISWA'];
		$codigoDeArea=$varfooter['EMPCODIGODEAREAWA'];
		$mensaje= urlencode($varfooter['EMPMENSAJEWA']);
		$numeroWhatsapp=$varfooter['EMPNUMEROWHATSAPP'];
		
		$urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
		$botonWhatsApp=is_null($varfooter['EMPNUMEROWHATSAPP'])?'':'<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fa fa-whatsapp whatsapp-icon"></i></a>';
		//fin boton de whatsapp

		global $firmaEmpresa;
		//$idtematipo = $varfooter['IDTEMATIPO'];
		$pagetitulo = $varfooter['EMPPAGETITULO'];
		$EMPRAZONSOCIAL = $varfooter['EMPRAZONSOCIAL'];
		$EMPDIRECCION = $this->saltoslinea($varfooter['EMPDIRECCION']);
		$EMPTELEFONO = $varfooter['EMPTELEFONO'];
		$seccion_social = 
		 ($varfooter['EMPFACEBOOK']==null?'':'<a href="'.$varfooter['EMPFACEBOOK'].'"  target="_blank" class="ic fa fa-facebook wow fadeInUp" data-wow-delay="1s"></a>')
		 .($varfooter['EMPINSTAGRAM']==null?'':'<a href="'.$varfooter['EMPINSTAGRAM'].'" target="_blank" class="ic fa fa-instagram wow fadeInUp" style=" margin-right: 50px; margin-left:50px;" data-wow-delay="1s"></a>')
		.($varfooter['EMPYOUTUBE']==null?'':'<a href="'.$varfooter['EMPTWITTER'].'" target="_blank" class="ic fa fa-youtube-play wow fadeInUp" data-wow-delay="1s"></a>');
		$seccion = '';
		$seccion='
		<div class="row footer-row">
		'.$botonWhatsApp.'
			<div class="col-12 col-sm-12 col-md-4 col-lg-4 col-xl mb-sm-8" style="text-align: center;">
				<h1 class="text">BIENVENIDAS TARJETAS</h1>
				<div class="row border  m-auto " style="justify-content:center;">
					<div class="container" >
						<img src="'.$this->defaultImagen(13).'" alt="" >
					</div>
				</div>
			</div>
			<div class="col-12 col-sm-12 col-md-4 col-lg-4 col-xl border-r-l mb-sm-8">
				<div class="container" style="padding: 0% 10%;">
					<h3>'.$EMPRAZONSOCIAL.'<br>
					'.$EMPDIRECCION.'<br><br>
					Tel: '.$EMPTELEFONO.'</h3>
				</div>
			</div>
			<div class="col-12 col-sm-12 col-md-4 col-lg-4 col-xl" style="margin: auto;">
				<div class="row" style="justify-content:center;">
					'.$seccion_social.'
				</div>
			</div>
		</div>';
		
		return $seccion;
	}

	function product_navegacion($rutas){
		$seccion = '';
		$seccion = $seccion .'<ul class="back-links">';
			foreach ($rutas as $key => $vfrutas) {
				$seccion = $seccion .'<li><a href="'.$vfrutas['directorio'].'">'.$vfrutas['nombre'].'</a> ::</li>';
			}
		$seccion = $seccion .'<div class="clear"> </div>
		</ul>';
		return $seccion;
	}
//galeria producto
	function galeria_de_producto($galeria,$imgPrincipal = null){
		$thumbs='';
		$count=1;
		$seccion = '<div class="col-12 col-sm-12 col-md-6 col-lg-6 col-xl-6">
		<div class="product-gallery">
		<div  class=" product-carousel"  >
			
			<ul class="owl-carousel owl-theme">';
				if ($imgPrincipal) {
					$urlImagen = ($imgPrincipal!=NULL)?FILE_ROOT.trim($imgPrincipal,'../'):$this->defaultImagen(1);
					$seccion = $seccion.'<li class="gallery-item"  >
					<a href="'.$urlImagen.'"     data-size="700x500" >
						<img src="'.$urlImagen.'"  >
					</a>
				</li>';
				$thumbs=$thumbs.'<li>
				<a  data-item="0" class="thumb">
				  <img src="'.$urlImagen.'"  >
				</a>
			  </li>';
				}
				foreach ($galeria as $key => $vfgaleria) {
					$urlImagen = ($vfgaleria['GLRURLIMAGEN']!=NULL)?FILE_ROOT.trim($vfgaleria['GLRURLIMAGEN'],'../'):$this->defaultImagen(1);
					$seccion = $seccion.'<li class="gallery-item"  >
					<a href="'.$urlImagen.'"     data-size="700x500" >
						<img src="'.$urlImagen.'"  >
					</a>
				</li>';
				$thumbs=$thumbs.'<li>
				<a  data-item="'.$count.'" class="thumb">
				  <img src="'.$urlImagen.'"  >
				</a>
			  </li>';
			  $count++;
				}
				if (!$imgPrincipal && !$galeria ) {
					$urlImagen = $this->defaultImagen(1);
					$seccion = $seccion.'<li class="gallery-item"  >
					<a href="'.$urlImagen.'"     data-size="700x500" >
						<img src="'.$urlImagen.'"  >
					</a>
					</li>';
					
				$thumbs=$thumbs.'<li>
				<a  data-item="'.$count.'" class="thumb">
				  <img src="'.$urlImagen.'"  >
				</a>
			  </li>';
				}

			$seccion = $seccion .'</ul>
			</div>
			<ul class="product-thumbnails row">
              '.$thumbs.'
			  </ul>
			</div>
		</div>';
		return $seccion;
	}

	function product_preview($producto, $nivelesNavegacion=null,$pgUsarCarrito=NULL){
		

		if (!isset($producto['IDPRODUCTO'])) return $this->msgSinResultados();
		//echo $producto['PROFOTO'];
		$galeriaproducto = $this-> galeria_de_producto($producto['GALERIAIMAGEN'],$producto['PROFOTO']);
		$tabDesc=$this->navigationTabDdescribe($producto);
		
		//$navproducto = $this->getHtmlNivelesNavegacion('Categoría:', $nivelesNavegacion);
		// $navproducto = $this-> catalogo_nav($producto['CLASIFICACION'],$producto['MD5IDCLASIFICACION']);

		$md5idproducto = $producto['MD5IDPRODUCTO'];
		$codigo = $producto['PROCODIGO'];
		$producto_nombre = $producto['PRODESCRIPCIONOL'];
		$descripcion = $producto['PROOBSERVACIONES'];
		$modelo = $producto['PROMODELO'];
		$marca = $producto['MARCA'];
		$unidadmedida = $producto['UNIDAD'];
		$imagen = $producto['PROFOTO'];
		$IDFORMATO = $producto['IDFORMATO']; // 1 == ENTERO, 2 == DECIMAL
		$existencia = 1;
		$btn_agregar = $btn_cantidad = '';
		if ($producto['PRODESCUENTOACTIVOOL']==1) {
			$prdClass = ($producto['PROPRECIOVENTADESCUENTOOL']>0)?'btn-add-carrito':'btn-disabled';
			$html_precio='<p><span>'.$producto['PROPRECIOVENTADESCUENTOOL$'].'</span></p>'.
			'<p class="text-subrayado">'.$producto['PROPRECIOVENTAOL$'].'</p>';
		}else{
			$html_precio='<p><span>'.$producto['PROPRECIOVENTAOL$'].'</span></p>';		
			$prdClass = ($producto['PROPRECIOVENTAOL']>0)?'btn-add-carrito':'btn-disabled';
		}

		if($pgUsarCarrito==1){
			$formato= ($IDFORMATO == 1)?'formato':'';
			$btn_cantidad = '<div class="share">
							<p>Cantidad:</p>
							<input type="hidden" id="id-producto" value="'.$md5idproducto.'" />
							<input type="hidden" id="IDFORMATO" value="'.$formato.'" />
							<input type="number" id="cantidad-producto" class="text_box '.$formato.'" value="1" min="1" />	
						</div>';
			$btn_agregar = '<a class="'.$prdClass.'">Agregar al carrito</a>';
		}

		$seccion = '
		<div class="cont-dsc-product">
		<div class="section group section-group-p">
		
			<div class="product-details row">
			'.$galeriaproducto.'
				<div class=" col-12  col-sm-12 col-md-6 col-lg-6  col-xl-6 span_3_of_2">
					<div class="content-product ">
						<h2>'.$producto_nombre.'</h2>
					</div>
					<p>'.$this->saltoslinea($descripcion).'</p>					
					<div class="price">
						'.$html_precio.'
					</div>
					<div class="available">
						<ul>
							<li><span>Marca:</span> '.$marca.'</li>
							<li><span>Modelo:</span> '.$modelo.'</li>
						</ul>
					</div>
					<div class="share-desc">
					   '.$btn_cantidad.'
						<div class="button"><span>'.$btn_agregar.'</span></div>					
							<div class="clear"></div>
						</div>
						<div class="colors-share">
				 			<div class="clear"></div>
				 		</div>
					</div>
			</div>
		</div>
		'.$tabDesc.'
		</div>
		';
		return $seccion;
	}
function navigationTabDdescribe($arrTab){

	global $httpRoot,$fileRoot,$pgDominioServicio;
	$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST']."/";

	
	$buttons='';
	$html_info='';
	
	/*Especificaciones*/
	$buttons.=' <button class="tab-button-product "  data-id="especificacion">Especificaciones</button>';
	$html_info.='<p class="content-product-tab " id="especificacion">'.$this->saltoslinea( html_entity_decode($arrTab['PROESPECIFICACIONOL'])).'</p>';

	/*Documento*/
	$buttons.='<button class="tab-button-product"  data-id="doc">Documento</button>';
	if($arrTab['PROTRIPTICOOL']!=NULL && $arrTab['PROTRIPTICOOL']!=''){
		$html_info.='<p class="content-product-tab " id="doc">
		- '.$arrTab['PROTRIPTICONOMBREOL'].'
		<a class="fa fa-download" target="_blank" href="'.$httpRoot.$dominio.$fileRoot.trim($arrTab['PROTRIPTICOOL'],'..').'"> Descargar</a></p>';
	}else{
		$html_info.='<p class="content-product-tab " id="doc"></p>';
	}
	
	/*Videos*/
	$buttons.='<button class="tab-button-product"  data-id="videos">Video</button>';
	if($arrTab['PROVIDEOOL']!=NULL && $arrTab['PROVIDEOOL']!=''){
		$linkVideo=str_replace('watch?v=','embed/',$arrTab['PROVIDEOOL']);
		$html_info.='<p class="content-product-tab " id="videos">
		<iframe width="560" height="315" src="'.$linkVideo.'" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe></p>';
	}else{
		$html_info.='<p class="content-product-tab " id="videos"></p>';
	}
	
	
	$seccion='';
	$seccion='
	<div class="wrapper-product">
        <div class=" row buttonWrapper-product">
		'.$buttons.'
        </div>
        <div class="contentWrapper-product">
          '.$html_info.'
        </div>
    </div>
	';

	return $seccion;
}
function relProducts($productos){
	
	$sinProductos=(count($productos)==0 || is_null($productos));
	
	$html_productos='';
	
	foreach($productos as $key => $provalores){
		
		$html_price='<p><span class="rupees-products">'.$provalores['PROPRECIOVENTAOL$'].'</span></p>';
		$margen='margin-top:29px;';
		if ($provalores['PRODESCUENTOACTIVOOL']==1) {
			$html_price='<p class="text-subrayado">'.$provalores['PROPRECIOVENTAOL$'].'</p>'.
			'<p><span class="rupees-products">'.$provalores['PROPRECIOVENTADESCUENTOOL$'].'</span></p>';
			$margen='';
		}

		$nombre = $provalores['PRODESCRIPCIONOL'];
		$precio = $provalores['PRODESCUENTOACTIVOOL']==1?$provalores['PROPRECIOVENTADESCUENTOOL$']:$provalores['PROPRECIOVENTAOL$'];
		$md5producto = MD5($provalores['IDPRODUCTO']);
		$urlImagen = ($provalores['PROFOTO']!=NULL)?FILE_ROOT.trim($provalores['PROFOTO'],'../'):$this->defaultImagen(1);
	
		
		$html_productos.='
			<div class=" col-12 col-md-3 col-lg-3 col-xl-3  ">
				<div class="products-grid">
					<h4 class="product-title"><a href="?pd='.$md5producto.'">'.$nombre.'</a></h4>

					<div class="img-product">
						<a href="?pd='.$md5producto.'"><img src="'.$urlImagen.'" alt=""></a>
					</div>

					<div class="price-details">
						<div class="price-number" style="'.$margen.'">
							'.$html_price.'
						</div>
						<div class="add-cart">								
							<h4><a class="btn-see-more" href="?pd='.$md5producto.'">Ver más</a></h4>
						</div>
						<div class="clear"></div>
					</div>	
				</div>				 
			</div>
	';
	}
	$section='
	<div class="flex-products">
        <h1 style="font-size:19px;">Productos relacionados</h1>
    </div>
	<div class="container">
		<div class="row" style="justify-content: center;">
		'.($sinProductos?$this-> msgSinResultados(): $html_productos).'
		</div>
	</div>
	';
	return $section;
}
	function form_contacto($form){
		$seccion = '';
		$seccion = $seccion .'
		<h3>Contact Us</h3>
		<form method="post" action="contact-post.php">
			<div>';
			foreach ($form as $key => $vform) {
				$seccion = $seccion .'<input name="'.$vform['name'].'" type="'.$vform['type'].'" class="'.$vform['class'].'"   placeholder="'.$vform['placeholder'].'" >';
			}
				$seccion = $seccion .'<div class="clear"></div>
			</div>
			<div>
				<span><textarea name="userMsg" placeholder="Message...">Message </textarea></span>
			</div>
			<div>
				<input type="submit" value="Submit"  class="mybutton">
				<div class="clear"></div>
			</div>
		</form>';
		return $seccion;
	}

	function mapa_contacto($urlmapa){
		$seccion = '';
		$seccion = $seccion .'
			<div class="map">
			'.$urlmapa['mapadatos'].'
			</div>
		';
		return $seccion;
	}

	function msgSinResultados()
	{
		$html_seccion='
		    <div id="contenedor-page" class="preview-page">
                <div class="section group content-msg-sinresultados">
                    <p>¡No se encontraron resultados!</p>
                </div>          
            </div>
		';
		return $html_seccion;
	}

	function saltoslinea($value){
		$rst_value = preg_replace( "/(\n|\r)+/","<br>",$value);
		return $rst_value;
	}

	function bannerSlider($arrBanner){
		global $httpRoot,$fileRoot,$pgDominioServicio;
		$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST']."/";

		$html_bannerSlider = '';
		$html_bannerSlider = $html_bannerSlider.'
		<div class="contenedor-principal banner-slider">
			<div class="container-slider">
				<div class="slider" id="slider">
				
		';

		$html_bannerSliderMovil = '';
		$html_bannerSliderMovil = $html_bannerSliderMovil.'
		<div class="contenedor-principal banner-slider-movil">
			<div class="container-slider-movil">
				<div class="slider-movil" id="slider-movil">
				
		';

		foreach ($arrBanner as $key => $bannervalores) {

			$urlImagen = ($bannervalores['BANIMAGEN']!=NULL)?$httpRoot.$dominio.$fileRoot.trim($bannervalores['BANIMAGEN'],'../'):'';
			$urlImagenMovil = ($bannervalores['BANIMAGENMOVIL']!=NULL)?$httpRoot.$dominio.$fileRoot.trim($bannervalores['BANIMAGENMOVIL'],'../'):$urlImagen;
			$link = ($bannervalores['BANLINK']!=NULL)?'href="'.$bannervalores['BANLINK'].'"':'';
			$target = ($bannervalores['VOLTARGET']!=NULL)?$bannervalores['VOLTARGET']:'_blank';

			$html_bannerSlider = $html_bannerSlider.'
			<div class="slider-section">
				<a '.$link.' target="'.$target.'"><img src="'.$urlImagen.'" class="slider-img"></a>
			</div>
			';
			$html_bannerSliderMovil = $html_bannerSliderMovil.'
			<div class="slider-section-movil">
				<a '.$link.' target="'.$target.'"><img src="'.$urlImagenMovil.'" class="slider-img-movil"></a>
			</div>
			';

		}

		$html_bannerSlider = $html_bannerSlider.'
				</div>
				<div class="slider-btn slider-btn-left" id="btn-left">&#60;</div>
				<div class="slider-btn slider-btn-right" id="btn-right">&#62;</div>
			</div>
		</div>
		';
		$html_bannerSliderMovil = $html_bannerSliderMovil.'
				</div>
				<div class="slider-btn slider-btn-left" id="btn-left-movil">&#60;</div>
				<div class="slider-btn slider-btn-right" id="btn-right-movil">&#62;</div>
			</div>
		</div>
		';

		return $html_bannerSlider.$html_bannerSliderMovil;
	}

	function marcasSlider($arrMarcas){
		global $httpRoot,$fileRoot,$pgDominioServicio;
		$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST']."/";

		$count = 1;
		$html_marcasSlider = '';
		$html_marcasSlider = $html_marcasSlider.'
		<div class="contenedor-principal content-sliderMarcas">
			<h2 style="font-size:19px;">Nuestras marcas</h2>
			<div class="container-slider2">
				<div class="slider2" id="slider2">	
		';

		foreach ($arrMarcas as $key => $marcasvalores) {

			$urlImagen = ($marcasvalores['MARLOGO']!=NULL)?$httpRoot.$dominio.$fileRoot.trim($marcasvalores['MARLOGO'],'../'):$this->defaultImagen(1);

			if($count == 1) {
				$html_marcasSlider = $html_marcasSlider.'
				<div class="slider-section2">
					<div class="grid-container">

						<div class="grid-container-item">
							<img src="'.$urlImagen.'" class="slider-img2">
						</div>
				';
				$count = $count + 1;
			}elseif ($count == 4) {
				$html_marcasSlider = $html_marcasSlider.'
						<div class="grid-container-item">
							<img src="'.$urlImagen.'" class="slider-img2">
						</div>

					</div>
				</div>
				';
				$count = 1;
			}else{
				$html_marcasSlider = $html_marcasSlider.'
						<div class="grid-container-item">
							<img src="'.$urlImagen.'" class="slider-img2">
						</div>
				';
				$count = $count + 1;
			}

		}

		if( $count == 2 || $count == 3 || $count == 4) {
			$html_marcasSlider = $html_marcasSlider.'
				</div>
			</div>
			';
		}

		$html_marcasSlider = $html_marcasSlider.'
				</div>
				<div class="slider-btn slider-btn-left" id="btn-left2">&#60;</div>
				<div class="slider-btn slider-btn-right" id="btn-right2">&#62;</div>
			</div>
		</div>	
		';

		return $html_marcasSlider;
	}

}




?>
