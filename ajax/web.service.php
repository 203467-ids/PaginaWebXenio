<?php 
require_once('../config/config.php');
require_once('../classes/class.bll.php');
require_once('../classes/openpay/Openpay.php');
require_once('../classes/webmail_lambda/webmail_lambda.php');

if(!$_POST['CASE']){
	header("Location:../login.php");
	exit();
}
// if(!$util->validar_sesion()){
// 	$session = 0;
// 	$jsonResult = array('session'=> $session);
// 	echo json_encode($jsonResult);
// 	exit();
// }

/*Datos de inicialización*/
	$CASE=$_POST['CASE'];
	$session = 1;
	$NUMMENSAJE=$MENSAJE=$rstData=$console='';

/*Datos para CRUD*/
	$pageweb = new PageWeb;



	/*Obtener datos de empresa*/
	$pgServerHost = $_SERVER['HTTP_HOST'];
	$pgServicios = $pageweb->getWebServicios();
	$pgDominioServicio = $pageweb->getDominioServicio($pgServerHost,$pgServicios);
	$dominio = ($pgDominioServicio['TIPOWEBSERVICIO']==1)?$pgDominioServicio['DOMINIO']:$pgDominioServicio['SUBDOMINIO'];
	$dtEmpresa = $pageweb->getEmpresa($pgDominioServicio);

/*Casos*/
	switch ($CASE) {
		case 'AddMensaje':
		$IDEMPRESA=$dtEmpresa["IDEMPRESA"];
		$WCMNOMBRECOMPLETO=isset($_POST['name'])?$_POST['name']:"";
		$WCMCORREO=isset($_POST['email'])?$_POST['email']:"";
		$WCMNUMEROTELEFONICO=isset($_POST['telefono'])?$_POST['telefono']:"";
		$WCMMENSAJE=isset($_POST['mensaje'])?$_POST['mensaje']:"";

		$rstData = $pageweb->insertMensaje($IDEMPRESA,$WCMNOMBRECOMPLETO,$WCMCORREO,$WCMNUMEROTELEFONICO,$WCMMENSAJE);
		if($pageweb->getErrno()){
			$NUMMENSAJE = $pageweb->getErrno();
			$MENSAJE =$pageweb->getError();
		}else{
	        if($rstData['EMENSAJENUM']){
	        	$MENSAJE = $rstData['MENSAJE'];
	            $NUMMENSAJE = $rstData['EMENSAJENUM'];
	        }else{
	        	$MENSAJE = 'Mensaje enviado';
	        }
		}

		break;
		case 'AddCarrito':
		$IDEMPRESA=$dtEmpresa["IDEMPRESA"];
		$CANTIDAD=isset($_POST['CANTIDAD'])?$_POST['CANTIDAD']:"";
		$IDFORMATO=isset($_POST['IDFORMATO'])?$_POST['IDFORMATO']:"1";
		$IDPRODUCTOMD5=isset($_POST['PRODUCTO'])?$_POST['PRODUCTO']:"";

		/*Datos de sucursal para tienda online*/
		$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
		if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
			$rstSucursalEmpresa = $pageweb->getSucursal($dtEmpresa['IDEMPRESA']);
			if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
				$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
				$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
			}else{
				$idsucursalEmpresa = -1;
			}
		}

		/*pregunta si empresa incluye impuestos en sus productos*/
		$mensajeImpuesto=$dtEmpresa["CFVPRECIOSCONIVA"]==1?'Precios con impuesto incluido':'Precios sin impuesto incluido';
		$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['CFVPRECIOSCONIVA']=$dtEmpresa["CFVPRECIOSCONIVA"];
		$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['MENSAJEIMPUESTO']=$mensajeImpuesto;

		/*Consulta producto*/
		$rstData= $pageweb->getProducto($IDPRODUCTOMD5,$IDEMPRESA,$idsucursalEmpresa);

		if($pageweb->getErrno()){
			$NUMMENSAJE = $pageweb->getErrno();
			$MENSAJE =$pageweb->getError();
		}else{
	        if (count($rstData)>0) {
	        	
                /*Comprueba descuento activo*/
                $proDescuentoActivo=$rstData['PRODESCUENTOACTIVOOL'];

                $proPrecioVentaOl=$proDescuentoActivo==1?$rstData['PROPRECIOVENTADESCUENTOOL']:$rstData['PROPRECIOVENTAOL'];
                $proPrecioVentaOlf=$proDescuentoActivo==1?$rstData['PROPRECIOVENTADESCUENTOOL$']:$rstData['PROPRECIOVENTAOL$'];
                
                if($proPrecioVentaOl>0 && $CANTIDAD>0){

	                /*Datos del producto*/
	                $nvoProducto['CANTIDAD']=$CANTIDAD;
	                $nvoProducto['IDPRODUCTO']=$rstData['IDPRODUCTO'];
	                $nvoProducto['PRODESCRIPCIONOL']=$rstData['PRODESCRIPCIONOL'];

	                $nvoProducto['PROPRECIOVENTAOL$']=$proPrecioVentaOlf;
	                $nvoProducto['PROPRECIOVENTAOL']=$proPrecioVentaOl;

	                $nvoProducto['PROFOTO']=$rstData['PROFOTO'];
	                $nvoProducto['PORCENTAJE']=$rstData['PORCENTAJE'];
	                $nvoProducto['IDFORMATO']=$rstData['IDFORMATO'];



	                /*impuestos productos*/
	                if ($dtEmpresa["CFVPRECIOSCONIVA"]==1) {
	                    /*incluye impuestos*/

	                    $nvoProducto['PRECIOSINIMPUESTO']= $proPrecioVentaOl/($rstData['PORCENTAJE']+1);
	                    $nvoProducto['PRECIOCONIMPUESTO']=$proPrecioVentaOl;
	                    $nvoProducto['IMPUESTO']=($nvoProducto['PRECIOCONIMPUESTO'])-($nvoProducto['PRECIOSINIMPUESTO']);

	                    $nvoProducto['IMPORTESINIMPUESTO']=($nvoProducto['PRECIOSINIMPUESTO'])*($CANTIDAD);
	                    $nvoProducto['IMPORTECONNIMPUESTO']=($nvoProducto['PRECIOCONIMPUESTO'])*($CANTIDAD);                    
	                    $nvoProducto['TOTALIMPUESTO']=$nvoProducto['IMPORTECONNIMPUESTO']-$nvoProducto['IMPORTESINIMPUESTO'];                   

	                }else{
	                    /*no incluye impuestos*/

	                    $nvoProducto['PRECIOSINIMPUESTO']= $proPrecioVentaOl;
	                    $nvoProducto['PRECIOCONIMPUESTO']=($proPrecioVentaOl)*($rstData['PORCENTAJE']+1);
	                    $nvoProducto['IMPUESTO']=($proPrecioVentaOl)*($rstData['PORCENTAJE']);

	                    $nvoProducto['IMPORTESINIMPUESTO']=($nvoProducto['PRECIOSINIMPUESTO'])*($CANTIDAD);
	                    $nvoProducto['IMPORTECONNIMPUESTO']=($nvoProducto['PRECIOCONIMPUESTO'])*($CANTIDAD);
	                    $nvoProducto['TOTALIMPUESTO']=$nvoProducto['IMPORTECONNIMPUESTO']-$nvoProducto['IMPORTESINIMPUESTO'];
	                }



					/*Comprueba si existe sesión carrito o lo crea*/
					if (isset($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']))
					{  
						if (isset($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$IDPRODUCTOMD5])) //si articulo existe
						{
							$MENSAJE = 'El producto ya existe en el carrito';
				            $NUMMENSAJE = '1';
						}else{
							$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$IDPRODUCTOMD5] = $nvoProducto;
							$MENSAJE='El producto se agregó correctamente';

						}
					}
					else
					{
						$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$IDPRODUCTOMD5] = $nvoProducto;
						$MENSAJE='El producto se agregó correctamente';
					}

					/*obtiene totales*/
					$_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']=$pageweb->getTotalesCarrito($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']);
					/*total productos agregados*/
					$rstData['CARTCOUNT']=count($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']);
				}else{
			    	$NUMMENSAJE = '1';
					if($proPrecioVentaOl<=0){
						$MENSAJE = 'El precio debe ser mayor a 0';
					}else{
						$MENSAJE = 'La cantidad debe ser mayor a 0';
					}
				}
	        }else{
	        	$MENSAJE = 'El producto no existe';
			    $NUMMENSAJE = '1';
	        }
		}

		break;
		case 'UpdateCarrito':
		$PRODUCTOMD5=$_POST['PRODUCTO'];
		$CANTIDAD=$_POST['CANTIDAD'];

		/*en caso de que el producto no exista*/

		$MENSAJE = 'El producto no existe';
		$NUMMENSAJE = '1';

		$productosCarrito=$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'];

		foreach ($productosCarrito as $key => $value) {

			if ($key==$PRODUCTOMD5) {

				/*impuestos productos*/
				if ($dtEmpresa["CFVPRECIOSCONIVA"]==1) {
					/*incluye impuestos*/

					$IMPORTESINIMPUESTO=($value['PRECIOSINIMPUESTO'])*($CANTIDAD);
					$IMPORTECONNIMPUESTO=($value['PRECIOCONIMPUESTO'])*($CANTIDAD);					
					$TOTALIMPUESTO=$IMPORTECONNIMPUESTO-$IMPORTESINIMPUESTO;

					/*guarda los nuevos importes valores*/
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['CANTIDAD']=$CANTIDAD;					
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['IMPORTESINIMPUESTO']=$IMPORTESINIMPUESTO;					
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['IMPORTECONNIMPUESTO']=$IMPORTECONNIMPUESTO;					
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['TOTALIMPUESTO']=$TOTALIMPUESTO;					

				}else{
					/*no incluye impuestos*/

					/*guarda los nuevos importes valores*/
					$IMPORTESINIMPUESTO=($value['PRECIOSINIMPUESTO'])*($CANTIDAD);
					$IMPORTECONNIMPUESTO=($value['PRECIOCONIMPUESTO'])*($CANTIDAD);
					$TOTALIMPUESTO=$IMPORTECONNIMPUESTO-$IMPORTESINIMPUESTO;

					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['CANTIDAD']=$CANTIDAD;					
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['IMPORTESINIMPUESTO']=$IMPORTESINIMPUESTO;					
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['IMPORTECONNIMPUESTO']=$IMPORTECONNIMPUESTO;					
					$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]['TOTALIMPUESTO']=$TOTALIMPUESTO;					

				}

				/*Recalcula totales*/
				$_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']=$pageweb->getTotalesCarrito($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']);
				
				/*respuesta*/
	        	$MENSAJE = 'El registro se actualizó correctamente';
	            $NUMMENSAJE = '';
			}

		}


		break;
		case 'RemoveCarrito':
		$PRODUCTOMD5=$_POST['PRODUCTO'];
		$CANTIDAD=$_POST['CANTIDAD'];

		/*en caso de que el producto no exista*/

		$MENSAJE = 'El producto no existe';
		$NUMMENSAJE = '1';

		$productosCarrito=$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'];

		foreach ($productosCarrito as $key => $value) {

			if ($key==$PRODUCTOMD5) {

				/*remover producto*/
				unset($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'][$PRODUCTOMD5]);				

				/*Recalcula totales*/
				$_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']=$pageweb->getTotalesCarrito($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']);
				
				/*respuesta*/
	        	$MENSAJE = 'El registro se actualizó correctamente';
	            $NUMMENSAJE = '';
			}

		}


		break;

		case 'INFOCONTACT':

			if(!isset($_SESSION[$_SISTEMA_SESION]['CART'])){
				$session = 0;
				$jsonResult = array('session'=> $session);
				echo json_encode($jsonResult);
				exit();
			}

			if ($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] != $_POST['COLONIA']) {
				unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']);
				unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']);
				unset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA']);
				unset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MODOENTREGA']);
				unset($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['STATUS']);
				unset($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR']);
			}

			$MENSAJE = 'Datos guardados';

			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'] = $_POST['CORREO'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'] = $_POST['NOMBRE'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'] = $_POST['APELLIDOP'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'] = $_POST['APELLIDOM'];
			// if ($_POST['TIPOENTREGA'] == '2') {
				// $IDTABULADOR=$_POST['SELECTCOLONIAS'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL'] = $_POST['CODIGOPOSTAL'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO'] = $_POST['ESTADO'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBREESTADO'] = $_POST['NOMBREESTADO'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'] = $_POST['MUNICIPIO'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBREMUNICIPIO'] = $_POST['NOMBREMUNICIPIO'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] = $_POST['COLONIA'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRECOLONIA'] = $_POST['NOMBRECOLONIA'];

			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CALLE'] = $_POST['CALLE'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROEXT'] = $_POST['NUMEROEXT'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROINT'] = $_POST['NUMEROINT'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['REFERENCIA'] = $_POST['REFERENCIA'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'] = $_POST['TELEFONO'];
				// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MODOENTREGA'] = 'Domicilio';

				/*obtiene datos tabulador*/
			// $rstTabulador = $pageweb->getTabuladorCostoEnvio($IDTABULADOR);
			// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] = $_POST['SELECTCOLONIAS'];
			// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRECOLONIA'] = $rstTabulador['COLONIA'];
			// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['IDCOLONIA'] = $rstTabulador['IDCOLONIA'];
			// $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']=$rstTabulador["IDPRODUCTO"];
			// $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']=$rstTabulador["TABPRECIOVENTA"];
				// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'] = '2';

			// }
			// elseif ($_POST['TIPOENTREGA'] == '3') {/*sucursal*/
			// 	$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MODOENTREGA'] = 'Sucursal';
			// 	$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'] = '3';
			// }
			// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'] = $_POST['TELEFONO'];
			$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] = $pageweb->validarDatos($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']);
			if ($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS'] == 1) {
				$_SESSION[$_SISTEMA_SESION]['VIEW']['step'] = 'shipping_method';
			}
			
			$rstData = 'prueba';
			// $console = 'console';

		break;

		case 'INFOSHIPPING':

			if(!isset($_SESSION[$_SISTEMA_SESION]['CART'])){
				$session = 0;
				$jsonResult = array('session'=> $session);
				echo json_encode($jsonResult);
				exit();
			}

			$idtabulador = $_POST['ENVIO'];
			$IDEMPRESA = $dtEmpresa["IDEMPRESA"];

			/*Datos de sucursal para tienda online*/
			$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
			if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
				$rstSucursalEmpresa = $pageweb->getSucursal($IDEMPRESA);
				if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
					$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
					$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
				}else{
					$idsucursalEmpresa = -1;
				}
			}
			if ($idtabulador == 0) {
				$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'] = '3';
				$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MODOENTREGA'] = 'Recoger en tienda ';

				unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']);
				unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']);
				unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IMPUESTOENVIOPORCENTAJE']);
				$_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'] = '0';
				$_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDPROVEEDORENVIO'] = '0';
			}

			if ($idtabulador > 0) {
				$rowTabulador = '';
				$infoSucursal['IDEMPRESA'] = $IDEMPRESA;
				$infoSucursal['IDSUCURSAL'] = $idsucursalEmpresa;
				$contact_information = ( isset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']) )?$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']:'';
				$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'] = '2';
				$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MODOENTREGA'] = 'Domicilio';
				// $rstTabulador = $pageweb->getTabuladorCostoEnvio($idtabulador);
				$rstTabulador = $pageweb->FormasDeEnviotabulador($infoSucursal, $contact_information);
				foreach ($rstTabulador as $key_tab => $val_tab) {
					if($val_tab['IDTABULADOR']==$idtabulador){
						$rowTabulador = $val_tab;
					}
				}

				$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']=$rowTabulador["IDPRODUCTO"];
				$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']=$rowTabulador["TABPRECIOVENTA"];
				$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IMPUESTOENVIOPORCENTAJE']=$rowTabulador["PORCENTAJE"];
				$_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDPROVEEDORENVIO'] = $rowTabulador["IDPROVEEDORENVIO"];
			}


			$_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['STATUS'] = '1';
			$_SESSION[$_SISTEMA_SESION]['VIEW']['step'] = 'payment_method';
			$_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'] = $idtabulador;

			$MENSAJE = '';

			
			$rstData = '';
			$console = '';

		break;

		case 'FORMAPAGO':
			$MENSAJE = 'Datos guardados';
			$NUMMENSAJE = '1';
			$_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']['FORMAPAGO'] = $_POST['FORMAPAGO'];
		break;

		case 'TabuladorCostoEnvio':
			/*obtiene costo de envío por colonia*/
			$IDTABULADOR=$_POST['TABULADOR'];
			$total= $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'];

			if ($IDTABULADOR=='' || $IDTABULADOR==0) {
				$rstData['COSTOENVIO']='$'.number_format(0, 2);
				$rstData['TOTAL']='$'.number_format($total, 2);
			}else{
				/*consulta tabulador*/
				$rstDataCosto = $pageweb->getTabuladorCostoEnvio($IDTABULADOR);
				$rstData['COSTOENVIO']='$'.number_format($rstDataCosto["TABPRECIOVENTA"], 2);
				$rstData['TOTAL']='$'.number_format(($total)+($rstDataCosto["TABPRECIOVENTA"]), 2);
			}

			$MENSAJE = 'Datos guardados';
		break;


		case 'TipoEntregaCostoEnvio':
			/*obtiene costo de envío por colonia*/
			$TIPOENTREGA=$_POST['TIPOENTREGA'];
			$total= $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'];
			$costoEnvio=$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO'];

			if ($TIPOENTREGA=='2') {
				/*consulta tabulador*/
				$rstData['COSTOENVIO']='$ '.number_format($costoEnvio, 2);
				$rstData['TOTAL']='$ '.number_format(($total)+($costoEnvio), 2);
			}else if($TIPOENTREGA=='3'|| $TIPOENTREGA==''){
				$rstData['COSTOENVIO']='$ '.number_format(0, 2);
				$rstData['TOTAL']='$ '.number_format($total, 2);
			}

			$MENSAJE = 'Datos guardados';
		break;

		case 'FinalizaPedido':

			if(!isset($_SESSION[$_SISTEMA_SESION]['CART'])){
				$session = 0;
				$jsonResult = array('session'=> $session);
				echo json_encode($jsonResult);
				exit();
			}
			
			/*Datos de sucursal para tienda online*/
			$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
			if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
				$rstSucursalEmpresa = $pageweb->getSucursal($dtEmpresa['IDEMPRESA']);
				if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
					$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
					$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
				}else{
					$idsucursalEmpresa = -1;
				}
			}
			$dtEmpresa["IDSUCURSAL"]=$idsucursalEmpresa;
			$IDENVIONOTIFICACIONOL = $dtEmpresa['IDENVIONOTIFICACIONOL']; //Enviar notificaciones a la app
			$IDENVIOCORREOOL = $dtEmpresa['IDENVIOCORREOOL']; //Enviar correo
			$IDEMPRESA = $dtEmpresa["IDEMPRESA"];
			$IDSUCURSAL = $dtEmpresa["IDSUCURSAL"];


			/*obtiene datos usuario en sesion*/
			$usuNombre=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'];
			$usuApellidoP=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'];
			$usuApellidoM=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'];
			$usuCorreo=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'];
			$usuContrasenaMd5=md5($_SEMILLAPASS.'123');

			$IDUSUARIOOL=null;
			$IDDOMICILIO=null;
			$IDUSUTIPODEUSO=1;/*1 sin registro, 2 con registro*/
			if(isset($_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL'])) {
				$IDUSUARIOOL=$_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL'];
				$IDUSUTIPODEUSO=2;
				if(isset($_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO'])) {
					$IDDOMICILIO=$_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO'];
				}
			}else{
				// $usuarioEmail=$pageweb->getUsuarioPorEmailTipoUso($usuCorreo, $dtEmpresa["IDEMPRESA"], 2 /*con registro*/);
            	// if (!isset($usuarioEmail['IDUSUARIOOL'])) {
            	// }
            	$usuarioEmail=$pageweb->getUsuarioPorEmailTipoUso($usuCorreo, $dtEmpresa["IDEMPRESA"], 1 /*sin registro*/);

        		if (isset($usuarioEmail['IDUSUARIOOL'])) {
					$IDUSUARIOOL=$usuarioEmail['IDUSUARIOOL'];
					$IDUSUTIPODEUSO=$usuarioEmail['IDTIPOUSO'];
					if (isset($usuarioEmail['IDDOMICILIO'])) {
						$IDDOMICILIO=$usuarioEmail['IDDOMICILIO'];
					}
            	}
			}




			/*Guarda usuario*/
            if ($IDUSUARIOOL==NULL) {

                $rstDataInsertUsuario= $pageweb->insertUsuarioOnLine($dtEmpresa["IDEMPRESA"], $usuNombre, $usuApellidoP, $usuApellidoM, $usuCorreo, $usuContrasenaMd5, $usuContrasenaMd5, $IDUSUTIPODEUSO);
                if($pageweb->getErrno()){
                    $NUMMENSAJE = $pageweb->getErrno();
                    $MENSAJE =$pageweb->getError();
                }else{
                    if($rstDataInsertUsuario['EMENSAJENUM']){
                        $MENSAJE = $rstDataInsertUsuario['MENSAJE'];
                        $NUMMENSAJE = $rstDataInsertUsuario['EMENSAJENUM'];
                    }else{
                        $MENSAJE = 'Usuario guardado';
                        $IDUSUARIOOL   = $rstDataInsertUsuario['REGRESOID'];
                    }
                }

                    
            }else{

                $rstDataInsertUsuario= $pageweb->updateUsuarioOnLine($dtEmpresa["IDEMPRESA"], $usuNombre, $usuApellidoP, $usuApellidoM, $usuCorreo, $IDUSUARIOOL);

                if($pageweb->getErrno()){
                    $NUMMENSAJE = $pageweb->getErrno();
                    $MENSAJE =$pageweb->getError();
                }else{
                    if($rstDataInsertUsuario['EMENSAJENUM']){
                        $MENSAJE = $rstDataInsertUsuario['MENSAJE'];
                        $NUMMENSAJE = $rstDataInsertUsuario['EMENSAJENUM'];
                    }else{
                        $MENSAJE = 'Usuario guardado';
                    }
                }
            }

            /*Guardar domicilio*/
            if ($IDUSUARIOOL!=null) {

                $usuDomicilio=array();
                $usuDomicilio['IDUSUARIOOL']=$IDUSUARIOOL;
                $usuDomicilio['DOMCALLEPRINCIPAL']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CALLE'];
                $usuDomicilio['DOMNUMEROINTERIOR']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROINT'];
                $usuDomicilio['DOMNUMEROEXTERIOR']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROEXT'];
                $usuDomicilio['DOMCODIGOPOSTAL']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL'];
                $usuDomicilio['DOMTELEFONO']='';
                $usuDomicilio['DOMCELULAR']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'];
                $usuDomicilio['DOMCIUDAD']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'];
                $usuDomicilio['IDPAIS']='1';
                $usuDomicilio['IDESTADO']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO'];
                $usuDomicilio['IDMUNICIPIO']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'];
                $usuDomicilio['IDCOLONIA']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'];
                $usuDomicilio['DOMREFERENCIA']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['REFERENCIA'];


                if ($IDDOMICILIO==null) {
                    /*Guarda domicilio*/
                    $rstDataInserDomicilio= $pageweb->insertUsuariosOnLineDomicilios($usuDomicilio);

                    if($pageweb->getErrno()){
                        $NUMMENSAJE = $pageweb->getErrno();
                        $MENSAJE =$pageweb->getError();
                    }else{
                        if($rstDataInserDomicilio['EMENSAJENUM']){
                            $MENSAJE = $rstDataInserDomicilio['MENSAJE'];
                            $NUMMENSAJE = $rstDataInserDomicilio['EMENSAJENUM'];
                        }else{
                            $IDDOMICILIO   = $rstDataInserDomicilio['REGRESOID'];
                            $MENSAJE = 'Usuario guardado';
                        }
                    }
                }else{
                    /*Guarda domicilio*/
                    $rstDataInserDomicilio= $pageweb->updateUsuariosOnLineDomicilios($usuDomicilio, $IDDOMICILIO);

                    if($pageweb->getErrno()){
                        $NUMMENSAJE = $pageweb->getErrno();
                        $MENSAJE =$pageweb->getError();
                    }else{
                        if($rstDataInserDomicilio['EMENSAJENUM']){
                            $MENSAJE = $rstDataInserDomicilio['MENSAJE'];
                            $NUMMENSAJE = $rstDataInserDomicilio['EMENSAJENUM'];
                        }else{
                            $MENSAJE = 'Usuario guardado';
                        }
                    }
                }
            }

            if($NUMMENSAJE==''){
				/*Datos cabecera*/
				$dtCabecera['IDUSUARIOOL'] = $IDUSUARIOOL;
				$dtCabecera['IDDOMICILIO'] = $IDDOMICILIO;
				// $dtCabecera['FORMAPAGO'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']['FORMAPAGO'];
				$dtCabecera['FORMAPAGO'] = $_POST['FORMAPAGO'];
				$dtCabecera['IDPRODUCTOENVIO'] = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO'];
				$dtCabecera['TIPOENTREGA'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'];
				$dtCabecera['COSTOENVIO'] = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO'];
				$dtCabecera['SUBTOTAL'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['SUBTOTAL'];
				$dtCabecera['IMPUESTO'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['IMPUESTO'];
				$dtCabecera['TOTAL'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'];
				$dtCabecera['IDVENTAESTATUS'] = 1;
				$dtCabecera['IDTABULADOR'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'];
				$dtCabecera['IDPROVEEDORENVIO'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDPROVEEDORENVIO'];

				/*Productos*/
				$dtDetalle =  $_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'];

				if($dtCabecera['IDPROVEEDORENVIO']==$dtEmpresa['IDEMPRESA']){
					$impuestoEnvio = (isset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IMPUESTOENVIOPORCENTAJE']))?$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IMPUESTOENVIOPORCENTAJE']:0.00;
					$dtProductoEnvio['CANTIDAD']=1;
					$dtProductoEnvio['IDPRODUCTO']=$dtCabecera['IDPRODUCTOENVIO'];
					$dtProductoEnvio['PRODESCRIPCIONOL']='Envío';
					$dtProductoEnvio['PROPRECIOVENTAOL']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['PROPRECIOVENTAOL']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['PROFOTO']='';
					$dtProductoEnvio['PORCENTAJE']=$impuestoEnvio;
					$dtProductoEnvio['PRECIOSINIMPUESTO']=($dtCabecera['COSTOENVIO'])/($impuestoEnvio+1);
					$dtProductoEnvio['PRECIOCONIMPUESTO']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['IMPUESTO']=$dtCabecera['COSTOENVIO']*$impuestoEnvio;
					$dtProductoEnvio['IMPORTESINIMPUESTO']=($dtCabecera['COSTOENVIO'])/($impuestoEnvio+1);
					$dtProductoEnvio['IMPORTECONNIMPUESTO']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['TOTALIMPUESTO']=$dtCabecera['COSTOENVIO']*$impuestoEnvio;
					array_push($dtDetalle['ENVIO'],array());
					$dtDetalle['ENVIO'] = $dtProductoEnvio;

					$dtCabecera['SUBTOTAL'] = $dtCabecera['SUBTOTAL'] + (($dtCabecera['COSTOENVIO'])/($impuestoEnvio+1));
					$dtCabecera['IMPUESTO'] = $dtCabecera['IMPUESTO'] + (($dtCabecera['COSTOENVIO']/($impuestoEnvio+1))*$impuestoEnvio);
					// $dtCabecera['TOTAL'] = $dtCabecera['TOTAL'] + $dtCabecera['COSTOENVIO'];
				}
			
				/*Ejecuta inserción o actualización de productos*/
				if($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL']>0){
					$dtCabecera['IDVENTAOL'] = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL'];
					$rstData = $pageweb->actualizaPedido($dtEmpresa,$dtCabecera,$dtDetalle);
				}else{
					$rstData = $pageweb->realizaPedido($dtEmpresa,$dtCabecera,$dtDetalle);
				}
				if($rstData['rstQuery_A']['REGRESOID']>0){
					$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL'] = $rstData['rstQuery_A']['REGRESOID'];
				}

				if($pageweb->getErrno()){
					$NUMMENSAJE = $pageweb->getErrno();
					$MENSAJE =$pageweb->getError();
				}else{
			        if($rstData['EMENSAJENUM']){
			        	$MENSAJE = $rstData['MENSAJE'];
			            $NUMMENSAJE = $rstData['EMENSAJENUM'];
			        }else{
			        	$IDVENTAOL = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL'];
			        	$MENSAJE = 'Se realizó el pedido con éxito';

			        	/*Obtener datos de venta*/
						$rstVentaOL = $pageweb->getVentaOnline($dtEmpresa,$IDVENTAOL);
						$VENFOLIOCOTIZA = $rstVentaOL['VENFOLIOCOTIZA'];
						$NOMBRECOMPLETO = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'].' '.$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'].' '.$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'];
						$EMPPAGETITULO = $dtEmpresa["EMPPAGETITULO"];
						$CORREOUSER = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'];

						unset($_SESSION[$_SISTEMA_SESION]['CART']);
						unset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS']);
						unset($_SESSION[$_SISTEMA_SESION]['VIEW']['step']);
						// unset($_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']);
						unset($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']);
						if (!$_SESSION[$_SISTEMA_SESION]['USER']) {
							unset($_SESSION[$_SISTEMA_SESION]['VIEW']);
						}
						$_SESSION[$_SISTEMA_SESION]['OKMETODO']=1;
						
						/*Notificaciones a aplicación*/
						if($IDENVIONOTIFICACIONOL==2){
							/*Variables de notificación*/
							$tokTitulo = "Pedido ".$VENFOLIOCOTIZA;
							$tokSubtitulo = $NOMBRECOMPLETO;
							$tokServer = "AAAAX9iy_WQ:APA91bH0Qj0Kq8mnjLtkYMtekFryloA9FYv1-ApWXDEP1yk3EJA9FC1jevNjrdGaA8xlB27km_lmQ6m3hRH99QQaVGsfbk4KueC4UwtmQ4L6MNZI4Ode2Rudx_86bd7nR0MOjaFyB4RJ";
							$tokData = '';
							/*Recuperamos tokens a enviar*/
							$dtToken['IDEMPRESA']=$dtEmpresa['IDEMPRESA'];
							$dtToken['IDSUCURSAL']=$idsucursalEmpresa;
							$dtToken['IDFUNCION']= 783; /*Lista de ventas online*/
							$rstToken = $pageweb->getUsuariosToken($dtToken);
							$cntToken = count($rstToken);
							if ($cntToken>0){
								$tokens = array();
								foreach ($rstToken as $key_tok => $val_tok) {
									$tokens[]= $val_tok['TOKENNOTIFICACION'];
								}

								/*Enviar notificación*/
								$pageweb->enviarNotificacionFirebase($tokTitulo, $tokSubtitulo, $tokens, $tokData, $tokServer);
							}
						}
						/*Enviar correos*/
						if($IDENVIOCORREOOL==2){
							$rstCorreos = $pageweb->getCorreosEmpresa($IDEMPRESA,$IDSUCURSAL,4);
							$cntCorreos = count($rstCorreos);
							if($cntCorreos>0){
								$ALERTATITULO = $rstCorreos[0]['ALERTATITULO'];
								$ALERTA = $rstCorreos[0]['ALERTA'];
								if($CORREOUSER!=""){
									$dataEmail_User['setTo'] = $CORREOUSER;
									$dataEmail_User['setSubject'] = $ALERTATITULO;
									$dataEmail_User['setMenssage'] = sprintf($ALERTA,$VENFOLIOCOTIZA,$NOMBRECOMPLETO,$EMPPAGETITULO);
									$dataEmail_User['tipoPlantilla'] = "pedido";
									cron_ServiceWebmail($dataEmail_User);
								}
								foreach ($rstCorreos as $key => $valCorreos){
									$VV_CORREOS = $valCorreos['CORREOPERFILES'].",".$valCorreos['CORREOUSUARIO'].",".$valCorreos['CORREOS'];
									$VV_CORREOS = trim($VV_CORREOS,",");
									if($VV_CORREOS!=NULL && $VV_CORREOS!=""){
										$dataEmail['setTo'] = $VV_CORREOS;
										$dataEmail['setSubject'] = $ALERTATITULO;
										$dataEmail['setMenssage'] = sprintf($ALERTA,$VENFOLIOCOTIZA,$NOMBRECOMPLETO,$EMPPAGETITULO);
										$dataEmail['tipoPlantilla'] = "pedido";
										cron_ServiceWebmail($dataEmail);
									}
								}
							}
						}
			        }
				}
			}
		break;

		case 'VERIFICAREMAIL':
			/*Datos de sucursal para tienda online*/
			$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
			if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
				$rstSucursalEmpresa = $pageweb->getSucursal($dtEmpresa['IDEMPRESA']);
				if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
					$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
					$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
				}else{
					$idsucursalEmpresa = -1;
				}
			}


		
			$emailaverificar = $_POST['EMAIL'];
			$emailaverificar = trim($emailaverificar);
			if ($emailaverificar != '') {
				$IDEMPRESA = $dtEmpresa["IDEMPRESA"];
				// $idSucursal = $dtEmpresa['IDSUCURSAL'];
				$idSucursal = $idsucursalEmpresa;

				// $usuarioEmail=$pageweb->getUsuarioPorEmailTipoUso($usuCorreo, $dtEmpresa["IDEMPRESA"], 1 /*sin registro*/);
				$rstBuscarDomicilio= $pageweb->getUsuarioPorEmailTipoUso($emailaverificar, $IDEMPRESA, 1/*sin registro*/);
				// unset($_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL']);
				// unset($_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO']);
				if ($rstBuscarDomicilio['IDUSUARIOOL'] != null  ) { // validacion si existe usuario
					$rstData['estatus'] = '1'; // variable de referencia para saber que los datos de usuario existen, se usa en el archivo master.js
					$rstData['datosusuario'] = $rstBuscarDomicilio;
					// $rstData['datosdomicilio'] = '';
					// $_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL'] = $rstBuscarDomicilio['IDUSUARIOOL'];
					// $_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO'] = $rstBuscarDomicilio['IDDOMICILIO'];
					// validacion si existe domicilio de usuario
					// if ($rstBuscarDomicilio['IDDOMICILIO'] != NULL && $rstBuscarDomicilio['IDCOLONIA'] != NULL){
					// 	$datosdomicilio = $pageweb->getTabuladorCostoEnvioColonia($IDEMPRESA, $idSucursal ,$rstBuscarDomicilio['IDCOLONIA']);
					// 	$datosdomicilio['preciototal'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'] + $datosdomicilio['TABPRECIOVENTA'];
					// 	$datosdomicilio['preciototal'] = '$'.money_format('%.2n', $datosdomicilio['preciototal']);
					// 	$datosdomicilio['TABPRECIOVENTA'] = '$'.money_format('%.2n', $datosdomicilio['TABPRECIOVENTA']);
					// 	$rstData['datosdomicilio'] = $datosdomicilio;
						// $rstData['entrega'] = '2';
					// } elseif ($rstBuscarDomicilio['IDDOMICILIO'] != NULL && $rstBuscarDomicilio['IDCOLONIA'] == NULL) {
						// $rstData['entrega'] = '3';
					// }
				} else {	/*Si no existe usuario regresa estatus 0 */
					$rstData['estatus'] = '0';
					$rstData['datosusuario'] = '';
				}
			}
				// $console = $rstBuscarDomicilio;
			break;

		case 'GETUBICADATOS':
			$dataUbicacion = '';
			$dataColonias = '';
			$IDENTIFICADOR = $_POST['IDENTIFICADOR'];
			$cpostal = trim($IDENTIFICADOR);
			$numLen = strlen($cpostal);
			$rstData = '';
			// $valor = '1';
			if ($numLen != '' && !empty($numLen) && $numLen == 5) {
				$dataUbicacion = $pageweb->getDatosUbicacionCP($cpostal);
				if(!$dataUbicacion){
					$dataUbicacion['IDESTADO'] = 0;
					$dataUbicacion['IDMUNICIPIO'] = 0;
				}
				// if ($dataUbicacion['IDMUNICIPIO'] > 0) {
				// 	$valor = '2';
				// 	$dataColonias = $pageweb->getDatosUbicacionCP($cpostal, $valor);
				// }
			} else {
				$NUMMENSAJE = '1';
			}
			$rstData = $dataUbicacion;
			// $rstData['COLONIAS'] = $dataColonias;


		break;

		case 'CrearCuentaLogin':

			/*obtiene datos usuario*/
			$usuNombre=$_POST['NOMBRE'];
			$usuApellidoP=$_POST['APELLIDOP'];
			$usuApellidoM=$_POST['APELLIDOM'];
			$usuCorreo=$_POST['CORREO'];
			$usuContrasena=$_POST['CONTRASENA'];
			$usuContrasena=md5($_SEMILLAPASS.$usuContrasena);
			$usuContrasenaConfirma=$_POST['CONTRASENACONFIRMA'];
			$usuContrasenaConfirma=md5($_SEMILLAPASS.$usuContrasenaConfirma);

			if ($usuContrasena!=$usuContrasenaConfirma){
				$MENSAJE = 'Las contraseñas no coinciden';
                $NUMMENSAJE = '1';
			}else{

				/*Guarda usuario*/
				$IDUSUARIOOL=null;
	            $rstDataInsertUsuario= $pageweb->insertUsuarioOnLine($dtEmpresa["IDEMPRESA"], $usuNombre, $usuApellidoP, $usuApellidoM, $usuCorreo, $usuContrasena, $usuContrasenaConfirma, 2);
	            if($pageweb->getErrno()){
	                $NUMMENSAJE = $pageweb->getErrno();
	                $MENSAJE =$pageweb->getError();
	            }else{
	                if($rstDataInsertUsuario['EMENSAJENUM']){
	                    $MENSAJE = $rstDataInsertUsuario['MENSAJE'];
	                    $NUMMENSAJE = $rstDataInsertUsuario['EMENSAJENUM'];
	                }else{
	                    $MENSAJE = 'Usuario guardado';
	                    $IDUSUARIOOL   = $rstDataInsertUsuario['REGRESOID'];
	                    $_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL']   = $rstDataInsertUsuario['REGRESOID'];

						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'] = $usuNombre;
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'] = $usuApellidoP;
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'] = $usuApellidoM;
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'] = $usuCorreo;
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRECOMPLETO'] = $usuNombre.' '.$usuApellidoP.' '.$usuApellidoM;
	                }
	            }

	            
	            /*Guardar domicilio*/
	            if ($IDUSUARIOOL!=null) {

	                $usuDomicilio=array();
	                $usuDomicilio['IDUSUARIOOL']=$IDUSUARIOOL;
	                $usuDomicilio['DOMCALLEPRINCIPAL']=$_POST['CALLE'];
	                $usuDomicilio['DOMNUMEROINTERIOR']=$_POST['NUMEROINT'];
	                $usuDomicilio['DOMNUMEROEXTERIOR']=$_POST['NUMEROEXT'];
	                $usuDomicilio['DOMCODIGOPOSTAL']=$_POST['CODIGOPOSTAL'];
	                $usuDomicilio['DOMTELEFONO']='';
	                $usuDomicilio['DOMCELULAR']=$_POST['TELEFONO'];
	                $usuDomicilio['DOMCIUDAD']=$_POST['TXTMUNICIPIO'];
	                $usuDomicilio['IDPAIS']='1';
	                $usuDomicilio['IDESTADO']=$_POST['SELIDESTADO'];
	                $usuDomicilio['IDMUNICIPIO']=$_POST['SELIDMUNICIPIO'];
	                $usuDomicilio['IDCOLONIA']=$_POST['SELIDCOLONIA'];
	                $usuDomicilio['DOMREFERENCIA']=$_POST['REFERENCIA'];
	                
	                // $rstTabulador = $pageweb->getTabuladorCostoEnvio($_POST['IDCOLONIA']);

	                /*Guarda domicilio*/
                    $rstDataInserDomicilio= $pageweb->insertUsuariosOnLineDomicilios($usuDomicilio);

                    if($pageweb->getErrno()){
                        $NUMMENSAJE = $pageweb->getErrno();
                        $MENSAJE =$pageweb->getError();
                    }else{
                        if($rstDataInserDomicilio['EMENSAJENUM']){
                            $MENSAJE = $rstDataInserDomicilio['MENSAJE'];
                            $NUMMENSAJE = $rstDataInserDomicilio['EMENSAJENUM'];
                        }else{
                            $_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO']   = $rstDataInserDomicilio['REGRESOID'];
                            $MENSAJE = 'Usuario guardado';
                            //----------------
                            // $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'] = '2';
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CALLE'] = $_POST['CALLE'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROINT'] = $_POST['NUMEROINT'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROEXT'] = $_POST['NUMEROEXT'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL'] = $_POST['CODIGOPOSTAL'];

							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'] = $_POST['TELEFONO'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBREMUNICIPIO'] = $_POST['TXTMUNICIPIO'];
							
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO'] = $_POST['SELIDESTADO'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'] = $_POST['SELIDMUNICIPIO'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] = $_POST['SELIDCOLONIA'];

							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['REFERENCIA'] = $_POST['REFERENCIA'];

							
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MODOENTREGA'] = 'Domicilio';
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] = $_POST['IDCOLONIA'];
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRECOLONIA'] = $rstTabulador['COLONIA'];
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['IDCOLONIA'] = $rstTabulador['IDCOLONIA'];
							// $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']=$rstTabulador["IDPRODUCTO"];
							// $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']=$rstTabulador["TABPRECIOVENTA"];
							
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'] = $_POST['TELEFONO'];
							
                            //------------------
                        }
                    }
	            }
	        }
			break;
		case 'Login':
				$CORREO = $_POST['CORREO'];
				$CONTRASENA = $_POST['CONTRASENA'];
				$CONTRASENAMD5 = md5($_SEMILLAPASS.$CONTRASENA);

				$rstData= $pageweb->getUsuarioLogin($CORREO, $CONTRASENAMD5, $dtEmpresa["IDEMPRESA"]);

				if($pageweb->getErrno()){
					$NUMMENSAJE = $pageweb->getErrno();
					$MENSAJE =$pageweb->getError();
				}else{

					if (isset($rstData['IDUSUARIOOL'])) {
						$_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL']=$rstData['IDUSUARIOOL'];

						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'] = $rstData['USUNOMBRE'];
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'] = $rstData['USUPATERNO'];
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'] = $rstData['USUMATERNO'];
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'] = $rstData['USUCORREO'];
						$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRECOMPLETO'] = $rstData['USUNOMBRE'].' '.$rstData['USUPATERNO'].' '.$rstData['USUMATERNO'];

						if (isset($rstData['IDDOMICILIO'])) {
							$_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO']=$rstData['IDDOMICILIO'];

							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'] = '2';
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CALLE'] = $rstData['DOMCALLEPRINCIPAL'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROINT'] = $rstData['DOMNUMEROINTERIOR'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROEXT'] = $rstData['DOMNUMEROEXTERIOR'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL'] = $rstData['DOMCODIGOPOSTAL'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'] = $rstData['DOMCELULAR'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['REFERENCIA'] = $rstData['DOMREFERENCIA'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO'] = $rstData['IDESTADO'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'] = $rstData['IDMUNICIPIO'];
							$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] = $rstData['IDCOLONIA'];


							// $IDEMPRESA=$dtEmpresa["IDEMPRESA"];
							// /*Datos de sucursal para tienda online*/
							// $idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
							// if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
							// 	$rstSucursalEmpresa = $pageweb->getSucursal($dtEmpresa['IDEMPRESA']);
							// 	if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
							// 		$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
							// 		$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
							// 	}else{
							// 		$idsucursalEmpresa = -1;
							// 	}
							// }


							// $rstTabulador = $pageweb->getTabuladorCostoEnvioColonia($IDEMPRESA, $idsucursalEmpresa, $rstData['IDCOLONIA']);
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'] = $rstTabulador['IDTABULADOR'];
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRECOLONIA'] = $rstTabulador['COLONIA'];
							// $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['IDCOLONIA'] = $rstData['IDCOLONIA'];
							// $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']=$rstTabulador["IDPRODUCTO"];
							// $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']=$rstTabulador["TABPRECIOVENTA"];
							
						}
					}else{
			        	$MENSAJE = 'Los datos son incorrectos';
			            $NUMMENSAJE = '1';
					}
				}

			break;

		case 'LOGOUT':
					unset($_SESSION[$_SISTEMA_SESION]['VIEW']);
					unset($_SESSION[$_SISTEMA_SESION]['USER']);
					unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO']);
					unset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']);
				break;
		case 'SucursalEmpresa':
			$IDSUCURSAL=$_POST['SUCURSAL'];

			if (count($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'])>0) {
				$MENSAJE = 'No puede cambiar de sucursal, por que tiene productos agregados al carrito de compra';
				$NUMMENSAJE='1';
				$rstData['SUCURSAL']=$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
			}else{
				$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL']=$IDSUCURSAL;
			}

			break;
		case 'SELECDOMICILIOS':
			$IDENTIFICADOR = $_POST['IDENTIFICADOR'];
			$IDESTADO = $_POST['ESTADO'];
			$IDMUNICIPIO = $_POST['MUNICIPIO'];
			$CPOSTAL = $_POST['CPOSTAL'];

			if ($IDENTIFICADOR == 'ESTADO' && $IDESTADO>0) {
				$rstData = $pageweb->getDomEstados($IDESTADO);
				if (empty($rstData)) {
					$rstData[0]['IDESTADO']= '0';
					$rstData[0]['NOMBREESTADO']= '*Seleccionar estado';
				}
			} 

			if ($IDENTIFICADOR == 'MUNICIPIO' && $IDESTADO>0) {
				$rstData = $pageweb->getDomMunicipios($IDESTADO, $CPOSTAL);
				if (empty($rstData)) {
					$rstData[0]['IDMUNICIPIO']='0';
					$rstData[0]['NOMBREMUNICIPIO']='*Seleccionar municipio';
				}
			} 
			if ($IDENTIFICADOR == 'COLONIA' && $IDESTADO>0 && $IDMUNICIPIO>0 && $CPOSTAL!=NULL) {
				$rstData = $pageweb->getDomColonias($IDESTADO, $IDMUNICIPIO, $CPOSTAL);
				$numeroDatos = count($rstData);
				if (empty($rstData) ) {
					$rstData[0]['IDCOLONIA']='';
					$rstData[0]['COLONIA']='*Seleccionar colonia';
				}
				if ($numeroDatos > 1) {
					$rstDatainicio['IDCOLONIA']='';
					$rstDatainicio['COLONIA']='*Seleccionar colonia';
					array_unshift($rstData, $rstDatainicio);
				}
			}


		break;

		
		case 'LoadOrdenamiento':
			$ORDENAMIENTO = $_POST['ORDENAMIENTO'];
			$_SESSION[$_SISTEMA_SESION]['FILTROS']['IDORDEN']=$ORDENAMIENTO;

		break;
			
		case 'LoadFiltroMarca':
			$VALORESCHECKMARCAS = trim($_POST['VALORESCHECKMARCAS']);
			$ETIQUETASCHECMARCAS = trim($_POST['ETIQUETASCHECK']);

			if ($VALORESCHECKMARCAS!='' && $ETIQUETASCHECMARCAS!='') {
				$arrayIdMarcas=explode(",", $VALORESCHECKMARCAS);
				$filtroIdMarcas='';

				if (count($arrayIdMarcas)>0) {
					foreach ($arrayIdMarcas as $key => $value) {
						$separador=$key>0?',':'';
						$filtroIdMarcas.=$separador."'".$value."'";
					}
					$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ARRAYSELECCIONADOS']=$arrayIdMarcas;
					$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ETIQUETAS']=$ETIQUETASCHECMARCAS;
					$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['QUERYFILTRO']=$filtroIdMarcas;
				}
			}else{
				$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ARRAYSELECCIONADOS']='';
				$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['ETIQUETAS']='';
				$_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']['QUERYFILTRO']='';
			}

		
		case 'LoadRangoPrecios':
			$PRECIOMIN = trim($_POST['PRECIOMIN']);
			$PRECIOMAX = trim($_POST['PRECIOMAX']);

			if ($PRECIOMIN!='' && $PRECIOMIN!='') {
				$_SESSION[$_SISTEMA_SESION]['FILTROS']['RANGOPRECIOS']['PRECIOMIN']=$PRECIOMIN;
				$_SESSION[$_SISTEMA_SESION]['FILTROS']['RANGOPRECIOS']['PRECIOMAX']=$PRECIOMAX;
			}
			$console=json_encode($_SESSION[$_SISTEMA_SESION]['FILTROS']['RANGOPRECIOS']);
			$rstData=json_encode($_POST);
		break;
			
		case 'LimpiarFiltros':

			if (isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS'])) {
				unset($_SESSION[$_SISTEMA_SESION]['FILTROS']['MARCAS']);
			}
			if (isset($_SESSION[$_SISTEMA_SESION]['FILTROS']['RANGOPRECIOS'])) {
				unset($_SESSION[$_SISTEMA_SESION]['FILTROS']['RANGOPRECIOS']);
			}

		break;

		case 'FinalizaPedido_OpenPay':

			if(!isset($_SESSION[$_SISTEMA_SESION]['CART'])){
				$session = 0;
				$jsonResult = array('session'=> $session);
				echo json_encode($jsonResult);
				exit();
			}
			$util_RealizaPedido = new PageWeb;
			$util_ActualizaPedido = new PageWeb;

			/*Datos de sucursal*/
			$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
			if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
				$rstSucursalEmpresa = $pageweb->getSucursal($dtEmpresa['IDEMPRESA']);
				if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
					$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
					$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
				}else{
					$idsucursalEmpresa = -1;
				}
			}
			$dtEmpresa["IDSUCURSAL"]=$idsucursalEmpresa;
			$IDENVIONOTIFICACIONOL = $dtEmpresa['IDENVIONOTIFICACIONOL']; //Enviar notificaciones a la app
			$IDENVIOCORREOOL = $dtEmpresa['IDENVIOCORREOOL']; //Enviar correo
			$IDEMPRESA = $dtEmpresa["IDEMPRESA"];
			$IDSUCURSAL = $dtEmpresa["IDSUCURSAL"];

			/*Obtiene datos usuario en sesion*/
			$usuNombre=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'];
			$usuApellidoP=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'];
			$usuApellidoM=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'];
			$usuCorreo=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'];
			$usuContrasenaMd5=md5($_SEMILLAPASS.'123');

			$IDUSUARIOOL=null;
			$IDDOMICILIO=null;
			$IDUSUTIPODEUSO=1;/*1 sin registro, 2 con registro*/
			if(isset($_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL'])) {
				$IDUSUARIOOL=$_SESSION[$_SISTEMA_SESION]['USER']['IDUSUARIOOL'];
				$IDUSUTIPODEUSO=2;
				if(isset($_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO'])) {
					$IDDOMICILIO=$_SESSION[$_SISTEMA_SESION]['USER']['IDDOMICILIO'];
				}
			}else{
            	$usuarioEmail=$pageweb->getUsuarioPorEmailTipoUso($usuCorreo, $dtEmpresa["IDEMPRESA"], 1 /*sin registro*/);

        		if (isset($usuarioEmail['IDUSUARIOOL'])) {
					$IDUSUARIOOL=$usuarioEmail['IDUSUARIOOL'];
					$IDUSUTIPODEUSO=$usuarioEmail['IDTIPOUSO'];
					if (isset($usuarioEmail['IDDOMICILIO'])) {
						$IDDOMICILIO=$usuarioEmail['IDDOMICILIO'];
					}
            	}
			}

			/*Guarda usuario*/
            if ($IDUSUARIOOL==NULL) {

                $rstDataInsertUsuario= $pageweb->insertUsuarioOnLineV2($dtEmpresa["IDEMPRESA"], $usuNombre, $usuApellidoP, $usuApellidoM, $usuCorreo, $usuContrasenaMd5, $usuContrasenaMd5, $IDUSUTIPODEUSO);
                if($pageweb->getErrno()){
                    $NUMMENSAJE = $pageweb->getErrno();
                    $MENSAJE =$pageweb->getError();
                }else{
                    // if($rstDataInsertUsuario['EMENSAJENUM']){
                    //     $MENSAJE = $rstDataInsertUsuario['MENSAJE'];
                    //     $NUMMENSAJE = $rstDataInsertUsuario['EMENSAJENUM'];
                    // }else{
                        $MENSAJE = 'Usuario guardado';
                        $IDUSUARIOOL   = $rstDataInsertUsuario['REGRESOID'];
                    // }
                }

                    
            }else{

                $rstDataInsertUsuario= $pageweb->updateUsuarioOnLineV2($dtEmpresa["IDEMPRESA"], $usuNombre, $usuApellidoP, $usuApellidoM, $usuCorreo, $IDUSUARIOOL);

                if($pageweb->getErrno()){
                    $NUMMENSAJE = $pageweb->getErrno();
                    $MENSAJE =$pageweb->getError();
                }else{
                    // if($rstDataInsertUsuario['EMENSAJENUM']){
                    //     $MENSAJE = $rstDataInsertUsuario['MENSAJE'];
                    //     $NUMMENSAJE = $rstDataInsertUsuario['EMENSAJENUM'];
                    // }else{
                        $MENSAJE = 'Usuario guardado';
                    // }
                }
            }

            /*Guardar domicilio*/
            if ($IDUSUARIOOL!=null) {

                $usuDomicilio=array();
                $usuDomicilio['IDUSUARIOOL']=$IDUSUARIOOL;
                $usuDomicilio['DOMCALLEPRINCIPAL']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CALLE'];
                $usuDomicilio['DOMNUMEROINTERIOR']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROINT'];
                $usuDomicilio['DOMNUMEROEXTERIOR']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NUMEROEXT'];
                $usuDomicilio['DOMCODIGOPOSTAL']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CODIGOPOSTAL'];
                $usuDomicilio['DOMTELEFONO']='';
                $usuDomicilio['DOMCELULAR']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'];
                $usuDomicilio['DOMCIUDAD']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'];
                $usuDomicilio['IDPAIS']='1';
                $usuDomicilio['IDESTADO']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['ESTADO'];
                $usuDomicilio['IDMUNICIPIO']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['MUNICIPIO'];
                $usuDomicilio['IDCOLONIA']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['COLONIA'];
                $usuDomicilio['DOMREFERENCIA']=$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['REFERENCIA'];


                if ($IDDOMICILIO==null) {
                    /*Guarda domicilio*/
                    $rstDataInserDomicilio= $pageweb->insertUsuariosOnLineDomiciliosV2($usuDomicilio);

                    if($pageweb->getErrno()){
                        $NUMMENSAJE = $pageweb->getErrno();
                        $MENSAJE =$pageweb->getError();
                    }else{
                        // if($rstDataInserDomicilio['EMENSAJENUM']){
                        //     $MENSAJE = $rstDataInserDomicilio['MENSAJE'];
                        //     $NUMMENSAJE = $rstDataInserDomicilio['EMENSAJENUM'];
                        // }else{
                            $IDDOMICILIO   = $rstDataInserDomicilio['REGRESOID'];
                            $MENSAJE = 'Usuario guardado';
                        // }
                    }
                }else{
                    /*Guarda domicilio*/
                    $rstDataInserDomicilio= $pageweb->updateUsuariosOnLineDomiciliosV2($usuDomicilio, $IDDOMICILIO);

                    if($pageweb->getErrno()){
                        $NUMMENSAJE = $pageweb->getErrno();
                        $MENSAJE =$pageweb->getError();
                    }else{
                        // if($rstDataInserDomicilio['EMENSAJENUM']){
                        //     $MENSAJE = $rstDataInserDomicilio['MENSAJE'];
                        //     $NUMMENSAJE = $rstDataInserDomicilio['EMENSAJENUM'];
                        // }else{
                            $MENSAJE = 'Usuario guardado';
                        // }
                    }
                }
            }

            if($NUMMENSAJE==''){
				/*Datos cabecera*/
				$dtCabecera['IDUSUARIOOL'] = $IDUSUARIOOL;
				$dtCabecera['IDDOMICILIO'] = $IDDOMICILIO;
				// $dtCabecera['FORMAPAGO'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']['FORMAPAGO'];
				$dtCabecera['FORMAPAGO'] = $_POST['FORMAPAGO'];
				$dtCabecera['IDPRODUCTOENVIO'] = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDPRODUCTOENVIO'];
				$dtCabecera['TIPOENTREGA'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TIPOENTREGA'];
				$dtCabecera['COSTOENVIO'] = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO'];
				$dtCabecera['SUBTOTAL'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['SUBTOTAL'];
				$dtCabecera['IMPUESTO'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['IMPUESTO'];
				$dtCabecera['TOTAL'] = $_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'];
				$dtCabecera['IDVENTAESTATUS'] = 5;
				$dtCabecera['IDTABULADOR'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDTABULADOR'];
				$dtCabecera['IDFORMAPAGOPROVEEDOR'] = 1;
				$dtCabecera['IDPROVEEDORENVIO'] = $_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']['IDPROVEEDORENVIO'];

				/*Productos*/
				$dtDetalle =  $_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'];

				if($dtCabecera['IDPROVEEDORENVIO']==$dtEmpresa['IDEMPRESA']){
					$impuestoEnvio = (isset($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IMPUESTOENVIOPORCENTAJE']))?$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IMPUESTOENVIOPORCENTAJE']:0.00;
					$dtProductoEnvio['CANTIDAD']=1;
					$dtProductoEnvio['IDPRODUCTO']=$dtCabecera['IDPRODUCTOENVIO'];
					$dtProductoEnvio['PRODESCRIPCIONOL']='Envío';
					$dtProductoEnvio['PROPRECIOVENTAOL']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['PROPRECIOVENTAOL']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['PROFOTO']='';
					$dtProductoEnvio['PORCENTAJE']=$impuestoEnvio;
					$dtProductoEnvio['PRECIOSINIMPUESTO']=($dtCabecera['COSTOENVIO'])/($impuestoEnvio+1);
					$dtProductoEnvio['PRECIOCONIMPUESTO']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['IMPUESTO']=$dtCabecera['COSTOENVIO']*$impuestoEnvio;
					$dtProductoEnvio['IMPORTESINIMPUESTO']=($dtCabecera['COSTOENVIO'])/($impuestoEnvio+1);
					$dtProductoEnvio['IMPORTECONNIMPUESTO']=$dtCabecera['COSTOENVIO'];
					$dtProductoEnvio['TOTALIMPUESTO']=$dtCabecera['COSTOENVIO']*$impuestoEnvio;
					array_push($dtDetalle['ENVIO'],array());
					$dtDetalle['ENVIO'] = $dtProductoEnvio;
				}
				
				/*Ejecuta inserción o actualización de productos*/
				if($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL']>0){
					$dtCabecera['IDVENTAOL'] = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL'];
					$rstData = $pageweb->actualizaPedido($dtEmpresa,$dtCabecera,$dtDetalle);
				}else{
					$rstData = $pageweb->realizaPedidoV2($dtEmpresa,$dtCabecera,$dtDetalle);
				}
				if($rstData['rstQuery_A']['REGRESOID']>0){
					$_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL'] = $rstData['rstQuery_A']['REGRESOID'];
				}

				/*Realizar pago con openpay*/
				if($pageweb->getErrno()){
					$NUMMENSAJE = $pageweb->getErrno();
					$MENSAJE =$pageweb->getError();
				}else{
			        if($rstData['EMENSAJENUM']){
			            $NUMMENSAJE = $rstData['EMENSAJENUM'];
			        	$MENSAJE = $rstData['MENSAJE'];
			        }else{
			        	$IDVENTAOL = $_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['IDVENTAOL'];
			        
						/*Inicializa variables*/
						$name = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'];
						$last_name = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'].' '.$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'];
						$phone_number = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['TELEFONO'];
						$email = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'];
						$method = 'card';
						$token_id = $_POST['token'];
						$amount = ($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']>0)?number_format($_SESSION[$_SISTEMA_SESION]['CART']['DATOSEMPRESA']['COSTOENVIO']+$_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'],2,'.',''):number_format($_SESSION[$_SISTEMA_SESION]['CART']['TOTALES']['TOTAL'],2,'.','');
						$device_session_id = $_POST['device'];

						/*Obtener datos de venta*/
						$rstVentaOL = $pageweb->getVentaOnline($dtEmpresa,$IDVENTAOL);
						$description = 'Folio de transacción '.$rstVentaOL['VENFOLIOCOTIZA'].' de la tienda en línea: '.$dominio;
						$VENFOLIOCOTIZA = $rstVentaOL['VENFOLIOCOTIZA'];
						$NOMBRECOMPLETO = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['NOMBRE'].' '.$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOP'].' '.$_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['APELLIDOM'];
						$EMPPAGETITULO = $dtEmpresa["EMPPAGETITULO"];
						$CORREOUSER = $_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['CORREO'];

						/*Obtener credenciales*/
						$rstCredOpenpay = $pageweb->getCredencialServicio($dtEmpresa['IDEMPRESA'],$idsucursalEmpresa,1);
						$idcredopenpay = $rstCredOpenpay['IDPROVEEDORPAGO'];
						$wppid = ($rstCredOpenpay['WPPID']!=NULL)?$rstCredOpenpay['WPPID']:'';
						$wppkeyprivate = ($rstCredOpenpay['WPPKEYPRIVATE']!=NULL)?$rstCredOpenpay['WPPKEYPRIVATE']:'';
						
						if($idcredopenpay!=NULL){

							try {
								
								$openpay = Openpay::getInstance($wppid,$wppkeyprivate);

								/*Llenar datos*/
								$customer = array(
								     'name' => $name,
								     'last_name' => $last_name,
								     'phone_number' => $phone_number,
								     'email' => $email,);

								$chargeData = array(
								    'method' => $method,
								    'source_id' => $token_id,
								    'amount' => $amount, // formato númerico con hasta dos dígitos decimales. 
								    'description' => $description,
								    // 'use_card_points' => $_POST["use_card_points"],
								    'device_session_id' => $device_session_id,
								    'customer' => $customer
								    );

								$charge = $openpay->charges->create($chargeData);
								$statusPago = $charge->status;
								
								if($statusPago=="completed"){

									$dtCabecera['IDVENTAOL'] = $IDVENTAOL;
									$dtCabecera['IDVENTAESTATUS'] = 1;
									$formapagobase = ($charge->card->type=='credit')?4:8;
									$rstFormaPago = $pageweb->getFormaPagoServicio($dtEmpresa['IDEMPRESA'],$formapagobase);
									$dtCabecera['FORMAPAGO'] = ($rstFormaPago['IDFORMAPAGO']>0)?$rstFormaPago['IDFORMAPAGO']:$_POST['FORMAPAGO'];
									$dtServicioPago['AUTHORIZATION'] = $charge->authorization;
									$dtServicioPago['CREATION_DATE'] = $charge->creation_date;
									$dtServicioPago['STATUS'] = $charge->status;
									$dtServicioPago['TYPE'] = $charge->card->type;
									$dtServicioPago['BRAND'] = $charge->card->brand;
									$dtServicioPago['BANK_NAME'] = $charge->card->bank_name;
									$dtServicioPago['ID'] = $charge->id;

									$rstDataInsert = $pageweb->insertVentaDetallePago($dtCabecera,$dtServicioPago);
									$rstDataUpdate = $pageweb->actualizaPedidoPago($dtCabecera,$dtServicioPago);
									
									$MENSAJE = 'Se realizó el pedido con éxito';
									unset($_SESSION[$_SISTEMA_SESION]['CART']);
									unset($_SESSION[$_SISTEMA_SESION]['VIEW']['contact_information']['STATUS']);
									unset($_SESSION[$_SISTEMA_SESION]['VIEW']['step']);
									// unset($_SESSION[$_SISTEMA_SESION]['VIEW']['payment_method']);
									unset($_SESSION[$_SISTEMA_SESION]['VIEW']['shipping_method']);
									if (!$_SESSION[$_SISTEMA_SESION]['USER']) {
										unset($_SESSION[$_SISTEMA_SESION]['VIEW']);
									}
									$_SESSION[$_SISTEMA_SESION]['OKMETODO']=1;
									
									/*Notificaciones a aplicación*/
									if($IDENVIONOTIFICACIONOL==2){
										/*Variables de notificación*/
										$tokTitulo = "Pedido ".$VENFOLIOCOTIZA;
										$tokSubtitulo = $NOMBRECOMPLETO;
										$tokServer = "AAAAX9iy_WQ:APA91bH0Qj0Kq8mnjLtkYMtekFryloA9FYv1-ApWXDEP1yk3EJA9FC1jevNjrdGaA8xlB27km_lmQ6m3hRH99QQaVGsfbk4KueC4UwtmQ4L6MNZI4Ode2Rudx_86bd7nR0MOjaFyB4RJ";
										$tokData = '';
										/*Recuperamos tokens a enviar*/
										$dtToken['IDEMPRESA']=$dtEmpresa['IDEMPRESA'];
										$dtToken['IDSUCURSAL']=$idsucursalEmpresa;
										$dtToken['IDFUNCION']= 783; /*Lista de ventas online*/
										$rstToken = $pageweb->getUsuariosToken($dtToken);
										$cntToken = count($rstToken);
										if ($cntToken>0){
											$tokens = array();
											foreach ($rstToken as $key_tok => $val_tok) {
												$tokens[]= $val_tok['TOKENNOTIFICACION'];
											}

											/*Enviar notificación*/
											$pageweb->enviarNotificacionFirebase($tokTitulo, $tokSubtitulo, $tokens, $tokData, $tokServer);
										}
									}
									/*Enviar correos*/
									if($IDENVIOCORREOOL==2){
										$rstCorreos = $pageweb->getCorreosEmpresa($IDEMPRESA,$IDSUCURSAL,4);
										$cntCorreos = count($rstCorreos);
										if($cntCorreos>0){
											$ALERTATITULO = $rstCorreos[0]['ALERTATITULO'];
											$ALERTA = $rstCorreos[0]['ALERTA'];
											if($CORREOUSER!=""){
												$dataEmail_User['setTo'] = $CORREOUSER;
												$dataEmail_User['setSubject'] = $ALERTATITULO;
												$dataEmail_User['setMenssage'] = sprintf($ALERTA,$VENFOLIOCOTIZA,$NOMBRECOMPLETO,$EMPPAGETITULO);
												$dataEmail_User['tipoPlantilla'] = "pedido";
												cron_ServiceWebmail($dataEmail_User);
											}
											foreach ($rstCorreos as $key => $valCorreos){
												$VV_CORREOS = $valCorreos['CORREOPERFILES'].",".$valCorreos['CORREOUSUARIO'].",".$valCorreos['CORREOS'];
												$VV_CORREOS = trim($VV_CORREOS,",");
												if($VV_CORREOS!=NULL && $VV_CORREOS!=""){
													$dataEmail['setTo'] = $VV_CORREOS;
													$dataEmail['setSubject'] = $ALERTATITULO;
													$dataEmail['setMenssage'] = sprintf($ALERTA,$VENFOLIOCOTIZA,$NOMBRECOMPLETO,$EMPPAGETITULO);
													$dataEmail['tipoPlantilla'] = "pedido";
													cron_ServiceWebmail($dataEmail);
												}
											}
										}
									}
								}else{
									$NUMMENSAJE = 1;
									$MENSAJE = "No se completó el proceso de pago. Intentar nuevamente";
								}
							} catch (OpenpayApiTransactionError $e) {
				                $NUMMENSAJE = 1;
								// $MENSAJE = $e->getMessage();
								$MENSAJE = "Tarjeta declinada.";
							} catch (OpenpayApiRequestError $e) {
								$NUMMENSAJE = 1;
								// $MENSAJE = $e->getMessage();
								$MENSAJE = "Tarjeta declinada.";
							} catch (OpenpayApiConnectionError $e) {
								$NUMMENSAJE = 1;
								// $MENSAJE = $e->getMessage();
								$MENSAJE = "Tarjeta declinada.";
							} catch (OpenpayApiAuthError $e) {
								$NUMMENSAJE = 1;
								// $MENSAJE = $e->getMessage();
								$MENSAJE = "Tarjeta declinada.";
							} catch (OpenpayApiError $e) {
								$NUMMENSAJE = 1;
								// $MENSAJE = $e->getMessage();
								$MENSAJE = "Tarjeta declinada.";
							} catch (Exception $e) {
								$NUMMENSAJE = 1;
								// $MENSAJE = $e->getMessage();
								$MENSAJE = "Tarjeta declinada.";
							}
							
						}else{
							$NUMMENSAJE = 1;
							$MENSAJE = 'Configurar credenciales Openpay';
						}

			        }
				}

			}
		break;
		case 'ErrorOpenpay';
			$NUMERROR = $_POST['NUMERROR'];
			$MSJERROR = $_POST['MSJERROR'];

			switch ($NUMERROR) {
				case '2004':
					$rstData['msj_error'] = "El número de tarjeta es invalido.";
				break;
				case '2005':
					$rstData['msj_error'] = "La fecha de expiración de la tarjeta es anterior a la fecha actual.";
				break;
				default:
					$rstData['msj_error'] = $MSJERROR;
				break;
			}
		break;

	}



$jsonResult = array('session'=> $session,'NUMMENSAJE' => $NUMMENSAJE,'MENSAJE' => $MENSAJE,'rstData'=>$rstData,'console'=>$console);
echo json_encode($jsonResult);

?>