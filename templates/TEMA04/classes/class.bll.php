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
								<button class="btn btn-secondary remove-producto" id="'.$idProMd5.'">Quitar</button>
							</div>
						</td>
						<td class="row-carlist">$ '.number_format($precio, 2).'</td>
						<td class="row-carlist">
							<input class="input-white cantidad-producto '.$formato.'" id="'.$idProMd5.'" type="number" value="'.$value['CANTIDAD'].'">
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
				<div class="btn-actions-carrito">
					<a href="/" class="btn btn-secondary">Seguir comprando</a>
					<a href="?step='.$linkFinPedido.'" class="btn btn-secondary">Finalizar pedido</a>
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

	function succes_ok(){ // funcion cuando el proceso de venta se completa sin errores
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

	function dontpanic_ok(){ // funcion cuando proceso de venta no se completa 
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
	function getOptionSelect($etiquetaSelect, $campoId, $campoEtiqueta, $rstData, $optionSelected=null) {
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

	function getSelectColonias($rstData) {/*Construye html para select colonias*/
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
	function banner($banner_datos, $sistemaSesion, $sucursalesEmpresa, $idsucursalEmpresa,$pgUsarCarrito=NULL,$templateServicioExtra,$pgDominioServicio){
		global $httpRoot;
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
		}

		$iconCarrito = '';
		$countCarrito=count($sistemaSesion['CART']['PRODUCTOS']);
		$titulo = $banner_datos['EMPPAGETITULO'];
		$img = ($banner_datos['EMPPAGELOGO']!=NULL)?$banner_datos['EMPPAGELOGO']:"";
		if ($img == '') {
			$logo = '<a href="index.php" class="navbar-brand" >'.$titulo.'</a>';
		}
		else{
			$logo = '<a href="index.php"><img class="img-logo" src="'.$banner_datos['EMPPAGELOGO'].'" alt="" /></a>';
		}
		$indicador = ($sistemaSesion['USER']['IDUSUARIOOL'] > 0)?'<span class="indicador-login fa-lg has-badge contador" ></span>':"";
		$info_user = ($sistemaSesion['USER']['IDUSUARIOOL'] > 0)?'<div class="dropdown-content" id="user_info"><a>'.$sistemaSesion['VIEW']['contact_information']['NOMBRECOMPLETO'].'</a><a href="#" class="sesionlogout">Cerrar sesión</a></div>':"";
		$iddatosusuario = ($sistemaSesion['USER']['IDUSUARIOOL'] > 0)?'id="user_acount"':"";
		$href = ($sistemaSesion['USER']['IDUSUARIOOL'] <= 0)?' href="?act=login"':"";

		if($pgUsarCarrito==1){
			$iconUser = '<spam class="spam-button-top">
						<a '.$href.' '.$iddatosusuario.' class="btn-top ">
    						<i class="fa-color fa fa-2x fa-user divposicion">
    							'.$indicador.'
    						</i>
						</a>
    					'.$info_user.'
					</spam>';
			$iconCarrito = '<spam class="spam-button-top">
						<a href="?act=cart" class="btn-top">
    						<i class="fa-color fa fa-2x fa-shopping-cart divposicion">
								<span id="contador" class="contador-car fa-lg has-badge contador" data-count="1">'.$countCarrito.'</span>
    						</i>
						</a>
					</spam>';
		}




		$linkWeb = '';
		$subdominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".":"";
		$dominio = $pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
		// $dominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".".$pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST']:$pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
		foreach ($templateServicioExtra as $key => $value) {
			// $url = ($value['CWSPRINCIPAL']==1)?$httpRoot.$dominio:$httpRoot.$value['CWSSERVICIO'].".".$dominio;
			$url = ($value['CWSPRINCIPAL']==1)?$httpRoot.$subdominio.$dominio:$httpRoot.$subdominio.$value['CWSSERVICIO'].".".$dominio;
			$linkWeb .= '<spam class="spam-button-top"><a href="'.$url.'" class="btn-top"><i class="fa-color fa fa-2x fa-globe divposicion" title="Ir a pagina web"></i></a> </spam>';
		}





		
		$seccion = '';
		$seccion = $seccion .'<div class="logo">
			'.$logo.'
		</div>
		<div class="header_top_right">
			<div class="search_box">
				<form class="form-buscador">
					<input type="text" value="" placeholder="Buscar" name="sh" required>
					<button type="submit">
    					<i class="fa-color fa fa-2x fa-search"></i>
					</button>
					'.$iconUser.'
					'.$iconCarrito.'
					'.$linkWeb.'
				</form>
			</div>
		</div>
		'.$html_selectSucursales.'
		';
		return $seccion;
	}

	function submenu($menu){
		$htmlMenu = '';
		foreach ($menu as $key_menu => $val_menu) {
			
			if(isset($val_menu['SUBMENU'])){
				$href = 'href="?cl='.$val_menu['MD5IDCLASIFICACION'].'"';
				$htmlSubmenu = '<ul>'.$this->submenu($val_menu['SUBMENU']).'</ul>';
				$cssclase = 'class="li-submenu"';
			}else{
				$href = 'href="?cl='.$val_menu['MD5IDCLASIFICACION'].'"';
				$htmlSubmenu = '';
				$cssclase = '';
			}
			$htmlMenu = $htmlMenu.'<li '.$cssclase.'><a '.$href.'>'.$val_menu['CLASIFICACION'].'</a>'.$htmlSubmenu.'</li>';
			// $htmlMenu = $htmlMenu.'<li '.$cssclase.'><a '.$href.'>'.$val_menu['IDCLASIFICACION'].$val_menu['CLASIFICACION'].'</a>'.$htmlSubmenu.'</li>';
		}
		return $htmlMenu;
	}

	function menu($menuopciones,$templateServicioExtra,$pgDominioServicio){
		global $httpRoot;
		$menu = $this->submenu($menuopciones);
		$dominio = ($pgDominioServicio['SUBDOMINIO']!=NULL)?$pgDominioServicio['SUBDOMINIO'].".".$pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST']:$pgDominioServicio['DOMINIO'].".".$pgDominioServicio['HOST'];
		foreach ($templateServicioExtra as $key => $value) {
			$url = ($value['CWSPRINCIPAL']==1)?$httpRoot.$dominio:$httpRoot.$value['CWSSERVICIO'].".".$dominio;
			$menu = $menu.'<li><a href="'.$url.'">'.$value['CWSTITULO'].'</a></li>';
		}
		$htmlMenu = '<a class="toggleMenu" href="#">MENÚ</a><ul class="nav">'.$menu.'</ul>';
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

	function catalogo_nav($clasificacion=NULL,$idclasificacion=NULL,$catTitulo='Categoría:'){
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

	function getHtmlNivelesNavegacion($catTitulo, $nivelesNavegacion) {
		$html_options='';
		foreach ($nivelesNavegacion as $key => $value) {
			$link=is_null($value['MD5IDCLASIFICACION'])?'':'href="?cl='.$value['MD5IDCLASIFICACION'].'"';
			$separador=$key==0?'':' &nbsp:: ';
			$html_options.='<li>'.$separador.'<a '.$link.'>  '.$value['CLASIFICACION'].'</a></li>';

		}
		$html_nav = '<ul class="back-links">
						<li>'.$catTitulo.'</li>
						'.$html_options.'
						<div class="clear"></div>
					</ul>';
		return $html_nav;
	}

	function getFiltrosProducto($rstData, $etiquetaFiltro, $campoId, $campoEtiqueta, $idCheckBox, $valoresDefault) {	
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

	function getContentOrdenamiento($idOrdenamiento) {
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

	function getContentFiltroPrecio($rangoPreciosValue) {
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
	function inicioCategorias($menuoptions){
		$nav =$this->getHtmlNivelesNavegacion($catTitulo, $nivelesNavegacion);
		$html_categorias='<div class="album py-0"><div class="container-fluid"><div class="row">';
		foreach ($menuoptions as $key => $catValores) {

			$nombre = $catValores['CLASIFICACION'];
			$urlImagen = ($catValores['CLAIMAGEN']!=NULL)?FILE_ROOT.trim($catValores['CLAIMAGEN'],'../'):$this->defaultImagen(1);
			$urlCategoria = $catValores['MD5IDCLASIFICACION'];

			$html_categorias .='
				<div class="col-md-3 mx-auto">
					<div class="card mb-4 shadow-sm animacion-zoom col-categoria">
						<a href="?cl='.$urlCategoria.'" class="card-categoria nmCategoria">
							<img class="card-img-top" src="'.$urlImagen.'">
						</a>
						<div class="card-body"><p class="card-text text-center fnt-head nm">'.$nombre.'</p></div>
					</div>
				</div>';
		}
		$html_categorias.='</div><div class="row"><div class="col-md-12 mx-auto text-center"></div></div></div></div>';
		$seccion = '
		<div class="content-panel-filtro">
			
			<div class="content-bottom-right">
				'.$nav.'
				<div class="section group">
					'.($sinProductos?$this-> msgSinResultados(): $html_categorias).'
					<div class="clear"></div>
				</div>
			</div>
		</div>
		';

		return $seccion;
	}
	function catalogos($productos,$nivelesNavegacion,$catTitulo='', $Subclasificaciones){
		$sinProductos= ((count($Subclasificaciones)==0 || is_null($Subclasificaciones) ) && (count($productos)==0 || is_null($productos)) );
		// $sinProductos= (count($productos)==0 || is_null($productos));
		$nav =$this->getHtmlNivelesNavegacion($catTitulo, $nivelesNavegacion);
		$html_categorias='<div class="album py-0"><div class="container-fluid"><div class="row">';
		foreach ($Subclasificaciones as $key => $claValores) {

			$nombre = $claValores['CLASIFICACION'];
			$urlImagen = ($claValores['CLAIMAGEN']!=NULL)?FILE_ROOT.trim($claValores['CLAIMAGEN'],'../'):$this->defaultImagen(1);
			$urlCategoria = $claValores['MD5IDCLASIFICACION'];

			$html_categorias .='

			<div class="col-md-3 mx-auto">
				<div class="card mb-4 shadow-sm animacion-zoom col-categoria">
					<a href="?cl='.$urlCategoria.'" class="card-categoria nmCategoria">
						<img class="card-img-top" src="'.$urlImagen.'">
					</a>
					<div class="card-body"><p class="card-text text-center fnt-head">'.$nombre.'</p></div>
				</div>
			</div>';
		}
		$html_categorias.='</div><div class="row"><div class="col-md-12 mx-auto text-center"></div></div></div></div>';

		$html_productos='<div class="album py-0"><div class="container-fluid"><div class="row">';
		foreach ($productos as $key => $provalores) {
			$html_precio='<p><span class="rupees">'.$provalores['PROPRECIOVENTAOL$'].'</span></p>';
			if ($provalores['PRODESCUENTOACTIVOOL']==1) {
				$html_precio='<p class="text-subrayado">'.$provalores['PROPRECIOVENTAOL$'].'</p>'.
				'<p><span class="rupees">'.$provalores['PROPRECIOVENTADESCUENTOOL$'].'</span></p>';
			}
			$nombre = $provalores['PRODESCRIPCIONOL'];
			$precio = $provalores['PRODESCUENTOACTIVOOL']==1?$provalores['PROPRECIOVENTADESCUENTOOL$']:$provalores['PROPRECIOVENTAOL$'];
			$md5producto = $provalores['MD5IDPRODUCTO'];
			$urlImagen = ($provalores['PROFOTO']!=NULL)?FILE_ROOT.trim($provalores['PROFOTO'],'../'):$this->defaultImagen(1);

			$html_productos .='
			<div class="col-6 col-sm-3 mx-auto">
			<div class="grid_1_of_4 images_1_of_4 mx-auto">
				<h4 class="card_title_spacing"><a href="?pd='.$md5producto.'">'.$nombre.'</a></h4>

				<div class="img-pro">
					<a href="?pd='.$md5producto.'"><img src="'.$urlImagen.'" alt="" ></a>
				</div>

				<div class="price-details">
		 			<div class="price-number">
						'.$html_precio.'
					</div>
			 		<div class="add-cart">								
						<h4><a href="?pd='.$md5producto.'">Ver más</a></h4>
					</div>
					<div class="clear"></div>
				</div>					 
			</div>
			</div>';
		}
		$html_productos .='</div></div></div>';

		$seccion = '
		<div class="content-panel-filtro">
			
			<div class="content-bottom-right">
				'.$nav.'
				<div class="section group">
					
					'.($sinProductos?'': $html_categorias).'
					<div class="clear"></div>
				</div>
				<div class="section group">
					'.($sinProductos?$this-> msgSinResultados(): $html_productos).'
					<div class="clear"></div>
				</div>
			</div>
		</div>
		';

		return $seccion;
	}

	function footer($varfooter){
		/*boton de whatsapp*/
		$codigoDePais=$varfooter['EMPCODIGODEPAISWA'];
		$codigoDeArea=$varfooter['EMPCODIGODEAREAWA'];
		$mensaje= urlencode($varfooter['EMPMENSAJEWA']);
		$numeroWhatsapp=$varfooter['EMPNUMEROWHATSAPP'];
		
		$urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
		$botonWhatsApp=is_null($varfooter['EMPNUMEROWHATSAPP'])?'':'<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fa fa-whatsapp whatsapp-icon"></i></a>';
		/*fin boton de whatsapp*/

		global $firmaEmpresa,$_POLITICASPRIVACIDAD,$_TERMINOSCONDICIONES;
		$idtematipo = $varfooter['IDTEMATIPO'];
		$pagetitulo = $varfooter['EMPPAGETITULO'];
		$numberMail = ($varfooter['EMPTELEFONO']!=NULL OR $varfooter['EMPGMAIL']!=NULL)?"<P>".trim($varfooter['EMPTELEFONO']." | ".$varfooter['EMPGMAIL']," | ")."</P>":'';
		$seccion_social = 
		 ($varfooter['EMPFACEBOOK']==null?'':'<li><a href="'.$varfooter['EMPFACEBOOK'].'"  target="_blank" class="fa fa-facebook wow fadeInUp" data-wow-delay="1s"></a></li>')
		.($varfooter['EMPTWITTER']==null?'':'<li><a href="'.$varfooter['EMPTWITTER'].'" target="_blank" class="fa fa-twitter wow fadeInUp" data-wow-delay="1s"></a></li>')
		.($varfooter['EMPYOUTUBE']==null?'':'<li><a href="'.$varfooter['EMPTWITTER'].'" target="_blank" class="fa fa-youtube wow fadeInUp" data-wow-delay="1s"></a></li>')
		.($varfooter['EMPINSTAGRAM']==null?'':'<li><a href="'.$varfooter['EMPINSTAGRAM'].'" target="_blank" class="fa fa-instagram wow fadeInUp" data-wow-delay="1s"></a></li>');
		$seccion = '';
		$seccion = $seccion .'<div class="wrap">
			'.$botonWhatsApp.'	
			<div class="copy_right">
				<p>'.$varfooter['EMPDIRECCION'].'</p>
				'.$numberMail.'
				<ul class="social-icon ulfooter">
					'.$seccion_social.'
				</ul>
				<p class="wow fadeInUp" data-wow-delay="0.6s">Copyright © '.$pagetitulo.' | '.$firmaEmpresa.'</p>
				<p><a href="'.$_POLITICASPRIVACIDAD.'" target="_blank">Políticas de privacidad</a> | <a href="'.$_TERMINOSCONDICIONES.'" target="_blank">Términos y condiciones</a></p>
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

	function galeria_de_producto($galeria,$imgPrincipal = null){
		$seccion = '<div class="grid images_3_of_2">
			<ul id="etalage">';
				if ($imgPrincipal) {
					$urlImagen = ($imgPrincipal!=NULL)?FILE_ROOT.trim($imgPrincipal,'../'):$this->defaultImagen(1);
					$seccion = $seccion.'<li>
						<img class="etalage_thumb_image" src="'.$urlImagen.'" />
						<img class="etalage_source_image" src="'.$urlImagen.'" title="" />
					</li>';
				}
				foreach ($galeria as $key => $vfgaleria) {
					$urlImagen = ($vfgaleria['GLRURLIMAGEN']!=NULL)?FILE_ROOT.trim($vfgaleria['GLRURLIMAGEN'],'../'):$this->defaultImagen(1);
					$seccion = $seccion.'<li>
						<img class="etalage_thumb_image" src="'.$urlImagen.'" />
						<img class="etalage_source_image" src="'.$urlImagen.'" title="" />
					</li>';
				}
				if (!$imgPrincipal && !$galeria ) {
					$urlImagen = $this->defaultImagen(1);
					$seccion = $seccion.'<li>
						<img class="etalage_thumb_image" src="'.$urlImagen.'" />
						<img class="etalage_source_image" src="'.$urlImagen.'" title="" />
					</li>';
				}

			$seccion = $seccion .'</ul>
		</div>';
		return $seccion;
	}

	function product_preview($producto, $nivelesNavegacion=null,$pgUsarCarrito=NULL){
		if (!isset($producto['IDPRODUCTO'])) return $this->msgSinResultados();

		$galeriaproducto = $this-> galeria_de_producto($producto['GALERIAIMAGEN'],$producto['PROFOTO']);
		
		$navproducto = $this->getHtmlNivelesNavegacion('Categoría:', $nivelesNavegacion);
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
		<div class="section group">'
			.$navproducto.'
			<div class="product-details">
			'.$galeriaproducto.'
				<div class="desc span_3_of_2">
					<h2>'.$producto_nombre.'</h2>
					<p>'.$descripcion.'</p>					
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
						<div class="colors-share">
				 			<div class="clear"></div>
				 		</div>
					</div>
					<div class="share-desc">
						
						<div class="button"><span>'.$btn_agregar.'</span></div>					
							<div class="clear"></div>
						</div>
						<div class="colors-share">
				 			<div class="clear"></div>
				 		</div>
					</div>
			</div>
		</div>';
		return $seccion;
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

	function msgSinResultados() {
		$html_seccion='
		    <div id="contenedor-page" class="preview-page">
                <div class="section group content-msg-sinresultados">
                    <p>¡No se encontraron resultados!</p>
                </div>          
            </div>
		';
		return $html_seccion;
	}

}




?>
