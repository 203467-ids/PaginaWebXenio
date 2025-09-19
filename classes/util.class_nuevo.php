<?php 
/*Funciones para el sistema*/

	function extraerTLD(&$partes, $tldList) {
	    $n = count($partes);

	    for ($longTLD = 3; $longTLD >= 1; $longTLD--) {
	        if ($n >= $longTLD) {
	            $possibleTLD = implode('.', array_slice($partes, $n - $longTLD));
	            if (in_array($possibleTLD, $tldList)) {
	                for ($i = 0; $i < $longTLD; $i++) {
	                    array_pop($partes);
	                }
	                return $possibleTLD;
	            }
	        }
	    }

	    return null;
	}

class Util extends DB {
	function pre($dato,$tipoExit = null){
		echo "<pre class='pre-scrollable'><br>";
		print_r($dato);
		echo "<br></pre>";
		if ($tipoExit == 1) {
			exit();
		}
	}

	function validar_sesion(){
		if(isset($_SESSION['CODEMPLEADO']) && $_SESSION['CODEMPLEADO']!=NULL){
			return true;
		}else{
			return false;
		}
	}

	function ordenarGetResult($rstData, $campoOrden, $tipoOrden)
	{
		if($tipoOrden=='')return $rstData;

		foreach ($rstData as $clave => $fila) {
		    $orden1[$clave] = $fila[$campoOrden];
		}
		if($tipoOrden=='ASC'){
			array_multisort($orden1, SORT_ASC, $rstData);
		}
		if($tipoOrden=='DESC'){
			array_multisort($orden1, SORT_DESC, $rstData);
		}
		return $rstData;
	}

	function getDominio($dominio){
		$SubDominio = explode(".",$dominio);
		if($SubDominio[0]=='www'){
			if($SubDominio[1]=='store'){
				$SubDominio[1] = $SubDominio[2];
			}
			$SubDominio[0] = $SubDominio[1];
		}else if($SubDominio[0]=='store'){
			$SubDominio[0] = $SubDominio[1];
		}
		return $SubDominio[0];
	}

	function getDominioStore($dominio){
		$SubDominio = explode(".",$dominio);
		if($SubDominio[0]=='www'){
			$SubDominio[0] = $SubDominio[1];
		}
		//$page = ($SubDominio[0]=='store')?'store':'web';
		switch($SubDominio[0]){
			case 'store':
				$page = 'store';
				break;
			case 'web':
				$page = 'web';
				break;
			case 'turismo':
				$page = 'turismo';
				break;
		}
		return $page;
	}

	function getDominioServicio($serverhost,$rstServicios){

		$serviciosDisponibles = ['store', 'web', 'turismo'];
		$ambientesDisponibles = ['dev', 'qa']; // si no es dev/qa, se asume 'prod'
		$tldList = [
		    // TLD más largos primero (para buscar coincidencia de mayor extensión)
		    'gob.mx',
		    'com.mx',
		    'edu.mx',
		    'org.mx',
		    // TLD de un solo nivel
		    'mx',
		    'com',
		    'net',
		    'org',
		    // agrega aquí los que necesites
		];

		// Obtenemos el host
		$host = $serverhost;

		// Separar en partes
		$partes = explode('.', $host);

		// 1. Eliminar 'www' si existe
		if (isset($partes[0]) && $partes[0] === 'www') {
		    array_shift($partes);
		}

		// 2. Detectar servicio
		$servicio = null;
		if (isset($partes[0]) && in_array($partes[0], $serviciosDisponibles)) {
		    $servicio = array_shift($partes); // extraemos el servicio
		}

		// 3. Detectar ambiente (sin usarlo en el pivot)
		$ambiente = null;
		if (isset($partes[0]) && in_array($partes[0], $ambientesDisponibles)) {
		    $ambiente = array_shift($partes); // dev o qa
		} else {
		    // Asumimos prod como ambiente por defecto
		    $ambiente = 'prod';
		}

		$tld = extraerTLD($partes, $tldList);

		$subdominio = '';
		$dominioBase = '';

		if (count($partes) > 1) {
		    // El primer fragmento es subdominio
		    $subdominio = array_shift($partes);
		    // El resto (si hubiera varios fragmentos) se une como dominio base
		    $dominioBase = implode('.', $partes);
		} else {
		    // Uno o ningún fragmento
		    $dominioBase = implode('.', $partes); // podría ser '' si no hay nada
		}

		// ----------------- Definimos la variable pivote -----------------
		// 1) Si hay servicio, pivote = 'servicio'
		// 2) Si no hay servicio y sí subdominio, pivote = subdominio
		// 3) Si no hay servicio ni subdominio, pivote = dominio
		$pivote = '';
		if ($servicio) {
		    $pivote = 'servicio';
		} elseif (!empty($subdominio)) {
		    $pivote = $subdominio;
		} else {
		    $pivote = $dominioBase;
		}


/*		$flagTipoDominio = 0;
		if(strpos($serverhost, ".gob.mx") == true) {
			$flagTipoDominio = 1;
		}

		$SubDominio = explode(".",$serverhost);
		//$TipoDominio = explode(".gob.mx",$serverhost);
		

		$flag = ($SubDominio[0]=='www')?1:0;
		$countDom = count($SubDominio) - $flag - $flagTipoDominio;
		// TIPOWEBSERVICIO - 1 Dominio, 2 Subdominio, 3 Servicio
*/
		$result['pivote'] = $pivote;

		$result['servicio'] = $servicio;			

		switch ($pivote) {
			case "dominio": //2: //Dominio
				$result['TIPOWEBSERVICIO'] = 1; //Dominio
				$result['IDCONFIGURAWEBSERVICIO'] = NULL;
				$result['SUBDOMINIO'] = NULL;
				$result['DOMINIO'] = $dominioBase;
				$result['HOST'] = $tld;
			break;
			case "subdominio": //3: //Subdominio o Servicio
				$result['TIPOWEBSERVICIO'] = 2; //Subdominio
				$result['IDCONFIGURAWEBSERVICIO'] = NULL;
				$result['SUBDOMINIO'] = $subdominio;
				foreach ($rstServicios as $key => $value) {
					if($servicio==$value['CWSSERVICIO']){
						$result['TIPOWEBSERVICIO'] = 3; //Servicio
						$result['IDCONFIGURAWEBSERVICIO'] = $value['IDCONFIGURAWEBSERVICIO'];
						$result['SUBDOMINIO'] = NULL;
					}
				}
				$result['DOMINIO'] = $dominioBase;
				$result['HOST'] = $tld;
			break;
			case  "servicio": //4://Servicio
				$result['TIPOWEBSERVICIO'] = 3; //Servicio
				$result['IDCONFIGURAWEBSERVICIO'] = NULL;
				foreach ($rstServicios as $key => $value) {
					if($servicio==$value['CWSSERVICIO']){
						$result['IDCONFIGURAWEBSERVICIO'] = $value['IDCONFIGURAWEBSERVICIO'];
					}
				}
				$result['SUBDOMINIO'] = $subdominio;
				$result['DOMINIO'] = $dominioBase;
				$result['HOST'] = $tld;
			break;
			
			default:
				$result=NULL;
			break;
		}

		
		
		return $result;
	}

	function setDataBaseWEB(){
		$this->setSqlDatabase(SQL_DATABASE);
	}

	function setDataBaseERP(){
		$this->setSqlDatabase(SQL_DATABASEERP);
	}


	function getRealMAC() {

		ob_start();
		system('getmac');
		$Content = ob_get_contents();
		ob_clean();
		$mac = substr($Content, strpos($Content,'\\')-20, 17);

		if (!$mac) {
			ob_start();
			system('arp -a '.$this->getRealIP());
			$_Content = ob_get_contents();
			ob_clean();
			$mac = strtoupper(substr($_Content, strpos($_Content,'\\')-34, 17));
			if (!$mac) {
				$mac = "no-soportado";
			}
		}
		return $mac;
	}

	function getRealIP()
	{

		if( $_SERVER['HTTP_X_FORWARDED_FOR'] != '' )
		{
			$client_ip =
			( !empty($_SERVER['REMOTE_ADDR']) ) ?
			$_SERVER['REMOTE_ADDR']
			:
			( ( !empty($_ENV['REMOTE_ADDR']) ) ?
				$_ENV['REMOTE_ADDR']
				:
				"unknown" );

			// los proxys van añadiendo al final de esta cabecera
			// las direcciones ip que van "ocultando". Para localizar la ip real
			// del usuario se comienza a mirar por el principio hasta encontrar
			// una dirección ip que no sea del rango privado. En caso de no
			// encontrarse ninguna se toma como valor el REMOTE_ADDR

			$entries = split('[, ]', $_SERVER['HTTP_X_FORWARDED_FOR']);

			reset($entries);
			while (list(, $entry) = each($entries))
			{
				$entry = trim($entry);
				if ( preg_match("/^([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)/", $entry, $ip_list) )
				{
					// http://www.faqs.org/rfcs/rfc1918.html
					$private_ip = array(
						'/^0\./',
						'/^127\.0\.0\.1/',
						'/^192\.168\..*/',
						'/^172\.((1[6-9])|(2[0-9])|(3[0-1]))\..*/',
						'/^10\..*/');

					$found_ip = preg_replace($private_ip, $client_ip, $ip_list[1]);

					if ($client_ip != $found_ip)
					{
						$client_ip = $found_ip;
						break;
					}
				}
			}
		}
		else
		{
			$client_ip =
			( !empty($_SERVER['REMOTE_ADDR']) ) ?
			$_SERVER['REMOTE_ADDR']
			:
			( ( !empty($_ENV['REMOTE_ADDR']) ) ?
				$_ENV['REMOTE_ADDR']
				:
				"unknown" );
		}

		return $client_ip;

	}

	function DecodeResult($result){
		if (is_array($result)){
			foreach($result as $k => $row){
				foreach($row as $key => $val){
					if (!is_array($val)) {
						$info[$key] = html_entity_decode($val,ENT_QUOTES);
					}else{
						$info[$key] = $val;
					}
				}
				$card[$k] = $info;
			}
		}else $info = $result;
		return $card;
	}

	function DecodeRow($result){
		if (is_array($result)){
			foreach($result as $key => $val){
				if (!is_array($val)) {
					$info[$key] = html_entity_decode($val,ENT_QUOTES);
				}else{
					$info[$key] = $val;
				}
			}
		}else $info = $result;
		return $info;
	}

	function enviarNotificacionFirebasev1($pTitulo, $pSubtitulo, $pToken, $pData, $vClaveServidor){

		/*Valores personalizados*/
		$vDataPersonalizados = array(
			'NotifTitle' => $pTitulo,
			'NotifBody' => $pSubtitulo,
			'NotifData'=>json_encode($pData)
		);

		/*Valores requeridos para firebase*/
		$vNotificacion = array(
			'title' => $pTitulo, 
			'body' => $pSubtitulo, 
			'tag' => "XenioAppNotification".rand()."_".date('H_i_s'), 
			'click_action' => ".MainActivity", 
			'channel_id' => "default", 
			'ticker' => $pTitulo, 
			'sticky' => false 
		);

		$vCamposFirebase = array(
			'registration_ids' => $pToken, 
			'notification' => $vNotificacion,
		    //"condition" => "'dogs' in topics || 'cats' in topics",
		    // "to" => "/topics/news",
			'data' => $vDataPersonalizados
		);


		$headers = array('Content-Type: application/json',
			'Authorization:key='.$vClaveServidor
		);

		$url = 'https://fcm.googleapis.com/fcm/send';
		$ch = curl_init($url);
		curl_setopt($ch, CURLOPT_POST, true);
		curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
		curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
		curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 0);
		curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
		curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($vCamposFirebase));
		// curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($vCamposFirebase));
		$result = curl_exec($ch);

		/*if ($result == FALSE){
			echo '<h1>Error</h1>'; 
			die('Curl failed: ' . curl_error($ch));
		}else{
			echo '<h1>Correcto</h1>';
		}*/

		curl_close($ch);
	}

	function enviarNotificacionFirebase($pTitulo, $pSubtitulo, $pToken, $pData, $pClaveServidor){
		/*Valores requeridos para firebase*/
		$vDataPersonalizados = array(
		    'notiTitle' => $pTitulo, 
		    'notiBody' => $pSubtitulo, 
		    'notiTag' => "XenioAppNotification".rand()."_".date('Y_m_d_H_i_s'),
		    'notiClickAction' => ".MainActivity", 
		    'notiChannelId' => "default", 
		    'notiTicker' => $pTitulo, 
		    'notiSticky' => "1",
		    'notiVisible' => "1",
		    'notifechaHora'=>date('m-d-Y H:i:s'),
		    'notiLink' => '', 
		    'notiIcon' => '', 
		    'notiData'=>json_encode($pData) 
		);

		$vCamposFirebase = array(
		    'registration_ids' => $pToken, 
		    //"condition" => "'dogs' in topics || 'cats' in topics",
		    // "to" => "/topics/news",
		    'data' => $vDataPersonalizados
		);


		$headers = array('Content-Type: application/json',
	    'Authorization:key='.$pClaveServidor
		);

		$url = 'https://fcm.googleapis.com/fcm/send';
		$ch = curl_init($url);
		curl_setopt($ch, CURLOPT_POST, true);
		curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
		curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
		curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, 0);
		curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
		curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($vCamposFirebase));
		// curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($vCamposFirebase));
		$result = curl_exec($ch);

		/*if ($result == FALSE){
			echo '<h1>Error</h1>'; 
		    die('Curl failed: ' . curl_error($ch));
		}else{
			echo '<h1>Correcto</h1>';
		}*/

		curl_close($ch);
	}

}

/*Funciones Wizard*/
class Wizard extends Util {
	function getPreguntasRespuestas($CODEMPLEADO){
		$CODEMPLEADO = htmlentities($CODEMPLEADO,ENT_QUOTES);
		$FORPROCEDURE = "sp_AsistentePreguntasRespuestas(%s)";

		$DATOS_FORPROCEDURE = sprintf('"%s",NULL,NULL,NULL,NULL',$CODEMPLEADO);
		$sqlWizard = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($sqlWizard);
		$rstWizard = $this->getRow();
		return $rstWizard;
	}
	function htmlRespuestas($rstPreguntasRespuestas){
		$htmlRespuestas = '';
		if($rstPreguntasRespuestas){
			$rstIDRespuestas = explode(',',$rstPreguntasRespuestas['IDRESPUESTA']);
			$rstRespuestas = explode(',',$rstPreguntasRespuestas['RESPUESTA']);
			foreach ($rstRespuestas as $key_Respuestas => $value_Respuestas) {
				$htmlRespuestas = $htmlRespuestas.'
				<div class="col-6 col-sm-4 col-md-2 mb-3">
	                <a id="'.$rstIDRespuestas[$key_Respuestas].'" class="btn-options">
	                    <span class="fas fa-question icon-options"></span>
	                    <p class="btn-options-label">'.htmlentities($value_Respuestas,ENT_QUOTES).'</p>
	                </a>
	            </div>';
			}
		}
		return $htmlRespuestas;
	}
	function getLogin($CODEMPLEADO){
		$rstPreguntasRespuestas = $this->getPreguntasRespuestas($CODEMPLEADO);
		$rstEmpleado = $rstPreguntasRespuestas['IDEMPLEADO'];
		return $rstEmpleado;
	}
	function getWizard($CODEMPLEADO){
		$rstPreguntasRespuestas = $this->getPreguntasRespuestas($CODEMPLEADO);
		$htmlPreguntasRespuestas['rstEmpleado'] = $rstPreguntasRespuestas['IDEMPLEADO'];
		$htmlPreguntasRespuestas['rstPregunta'] = $rstPreguntasRespuestas['IDPREGUNTA'];
		$htmlPreguntasRespuestas['htmlQuestion'] = $rstPreguntasRespuestas['PREGUNTA'];
		$htmlPreguntasRespuestas['htmlAnswer'] = $this->htmlRespuestas($rstPreguntasRespuestas);
		return $htmlPreguntasRespuestas;
	}
	function setRespuesta($IDEMPLEADO,$IDPREGUNTA,$IDRESPUESTA,$IDEMPRESA=1){
		$FORPROCEDURE = "sp_AsistentePreguntasRespuestas(%s)";
		$DATOS_FORPROCEDURE = sprintf('NULL,%s,%s,%s,%s',$IDPREGUNTA,$IDRESPUESTA,$IDEMPLEADO,$IDEMPRESA);
		$sqlWizard = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($sqlWizard);
		$rstWizard = $this->getRow();
		return $sqlWizard;
	}
}

/*Funciones para páginas web*/
class PageWeb extends Util {

	function getEmpresa($pgDominioServicio){
		$query = $rstQuery = NULL;
		$subdominio = htmlentities($pgDominioServicio['SUBDOMINIO'],ENT_QUOTES);
		$dominio = htmlentities($pgDominioServicio['DOMINIO'],ENT_QUOTES);
		if($subdominio!=NULL){
			$query = sprintf("SELECT * FROM vw_SYSConfiguraWeb WHERE CFWSUBDOMINIO ='%s' LIMIT 1",$subdominio);
		}else if ($dominio!=NULL){
			$query = sprintf("SELECT * FROM vw_SYSConfiguraWeb WHERE CFWDOMINIO ='%s' LIMIT 1",$dominio);
		}
		if($query!=NULL){
			$this->setQuery($query);
			$rstQuery = $this->getRow();
		}
		return $rstQuery;
	}

	function getSucursal($idempresa){
		$query = sprintf("SELECT * FROM vw_SYSConfiguraWebSucursales WHERE IDEMPRESA = %s AND CWSSUCURSALINICIAL = 1 LIMIT 1",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		return $rstQuery;
	}

	function getSucursalesEmpresa($idempresa){
		$query = sprintf("SELECT * FROM vw_SYSConfiguraWebSucursales WHERE IDEMPRESA = %s ORDER BY IDSUCURSAL",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getWebServicios(){
		$query = "SELECT * FROM SYSConfiguraWebServicio";
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getWebEmpresaServicios($idconfiguraweb){
		$query = sprintf("SELECT * FROM vw_SYSConfiguraWebEmpresaServicios WHERE IDCONFIGURAWEB = %s AND CWSACTIVO=1 ORDER BY CWSORDEN ASC",$idconfiguraweb);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getMenu_op($idempresa){
		$query = sprintf("SELECT * FROM vw_WEBMenu_OP WHERE IDEMPRESA=%s",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getBanner($idempresa){
		$query = sprintf("SELECT * FROM vw_WEBMenuSeccionesArticulos WHERE IDEMPRESAMENU=%s  AND IDSECCIONTIPOUSO=1 LIMIT 1",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getBannerCarrusel($idempresa){
		$query = sprintf("SELECT * FROM vw_WEBMenuSeccionesArticulos WHERE IDEMPRESAMENU=%s  AND IDSECCIONTIPOUSO=1",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getSeccionArt($idmenu){
		$query = sprintf("SELECT * FROM vw_WEBMenuSeccionesArticulos WHERE IDMENU=%s AND IDSECCIONTIPOUSO<>1",$idmenu);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function cltClasificion($idempresa,$idpadre=NULL){
		$idpadre = ($idpadre!=NULL)?$idpadre:0;
		$query = sprintf("SELECT IDCLASIFICACION,MD5(IDCLASIFICACION) AS MD5IDCLASIFICACION,IDCLAPADRE,CLASIFICACION,CLAIMAGEN, CLADESCRIPCION, CLAICONOCLASS FROM INVCatClasificacionPRD WHERE IDEMPRESA = %s AND IDCLAPADRE = %s AND CLAVEROL=1 ORDER BY CLAORDENOL ASC",$idempresa,$idpadre);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;
	}

	function getSubmenu($menu,$idempresa){
		$submenus = array();
		foreach ($menu as $key_menu => $val_menu) {
			$submenus[$key_menu] = $val_menu;
			$rstSubmenu = $this->cltClasificion($idempresa,$val_menu['IDCLASIFICACION']);
			if($rstSubmenu){
				$submenus[$key_menu]['SUBMENU'] = $this->getSubmenu($rstSubmenu,$idempresa);
			}
		}
		return $submenus;
	}

	function getMenuClasifica($idempresa){
		$this->setDataBaseERP();
		$rstClasi = $this->cltClasificion($idempresa);
		$rstMenu = $this->getSubmenu($rstClasi,$idempresa);
		$this->setDataBaseWEB(); 
		return $rstMenu;
	}

	function getClasificacionHijos($idpadre, $idempresa){
		$this->setDataBaseERP();

		$idclasificacion = htmlentities($idpadre,ENT_QUOTES);
		$Clasificacion=$idclasificacion!=''?'AND MD5(IDCLAPADRE) = "'.$idclasificacion.'"': '';
		$query = sprintf("SELECT IDCLASIFICACION,MD5(IDCLASIFICACION) AS MD5IDCLASIFICACION,IDCLAPADRE,CLASIFICACION,CLAIMAGEN,CLADESCRIPCION FROM INVCatClasificacionPRD WHERE IDEMPRESA = %s ".$Clasificacion." AND CLAVEROL=1 ORDER BY CLAORDENOL ASC",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 

		return $rstQuery;
	}

	function cltClasificionSearch($idempresa,$clasificacionesficaciones){
		$this->setDataBaseERP();

		$CLASIFICACION=$clasificacionesficaciones!=''?' AND IDCLASIFICACION IN ('.$clasificacionesficaciones.')':'';
		$query = sprintf("SELECT IDCLASIFICACION,MD5(IDCLASIFICACION) AS MD5IDCLASIFICACION,IDCLAPADRE,CLASIFICACION,CLAIMAGEN, CLADESCRIPCION FROM INVCatClasificacionPRD WHERE IDEMPRESA = %s ".$CLASIFICACION." AND CLAVEROL=1 ORDER BY CLAORDENOL ASC",$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();

		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getRangoPrecios($idempresa,$idclasificacion,$idsucursal, $idsMarcas, $case, $busqueda){
	    $filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
	    $clavebusqueda = "'%".htmlentities($busqueda,ENT_QUOTES)."%'";

	    $this->setDataBaseERP();
	    $idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);

	    switch ($case) {
	    	case 'clasifica':
		    $query = sprintf("SELECT MIN(PROPRECIOVENTAOL_APLICADO) AS PRECIOMIN,MAX(PROPRECIOVENTAOL_APLICADO)  AS PRECIOMAX FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s AND MD5(IDCLASIFICACION) = '%s' AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3)",$idempresa,$idsucursal,$idclasificacion);
	    		break;
	    	case 'masvendidos':
	    		$query = sprintf("SELECT MIN(PROPRECIOVENTAOL_APLICADO) AS PRECIOMIN,MAX(PROPRECIOVENTAOL_APLICADO)  AS PRECIOMAX FROM vw_INVCatProductosMasVendidosPorSucursalOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3)",$idempresa,$idsucursal,$idempresa);
	    		break;
	    	case 'masvendidosmarca':
	    		$query = sprintf("SELECT MIN(PROPRECIOVENTAOL_APLICADO) AS PRECIOMIN,MAX(PROPRECIOVENTAOL_APLICADO)  AS PRECIOMAX FROM vw_INVCatProductosOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3)",$idempresa,$idsucursal,$idempresa);
	    		break;
	    	case 'productosbuscar':
	    		$query = sprintf("SELECT MIN(PROPRECIOVENTAOL_APLICADO) AS PRECIOMIN,MAX(PROPRECIOVENTAOL_APLICADO)  AS PRECIOMAX FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas."  AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) AND PRODESCRIPCIONOL LIKE %s",$idempresa,$idsucursal,$idempresa,$clavebusqueda);;
	    		break;

	    }
	    $this->setQuery($query);
	    // echo "rangoPrecios: ".$case. $query;
	    $rstQuery = $this->getRow();
	    $this->setDataBaseWEB(); 
	    return $rstQuery;
	}

	function getProductosClasi($idempresa,$idclasificacion,$idsucursal, $tipoOrden, $idsMarcas, $filtroPrecioMin, $filtroPrecioMax){
		if($tipoOrden=='')$tipoOrden=='ASC';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroRangoPrecios='';
		// $filtroRangoPrecios=' AND PROPRECIOVENTAOL_APLICADO >='.$filtroPrecioMin.' AND PROPRECIOVENTAOL_APLICADO <='.$filtroPrecioMax;

		$this->setDataBaseERP();
		$idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION, PROOBSERVACIONES FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." ".$filtroRangoPrecios." AND IDSUCURSAL = %s AND MD5(IDCLASIFICACION) = '%s' AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY PROPRECIOVENTAOL %s",$idempresa,$idsucursal,$idclasificacion, $tipoOrden);
		$this->setQuery($query);
		// echo $query;
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}


	function getProductosClasificacion($idempresa,$idclasificacion,$idsucursal, $tipoOrden, $idsMarcas){
		$idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);
		if($tipoOrden=='')$tipoOrden='ASC';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroClasificacion=$idclasificacion!=''?'AND MD5(IDCLASIFICACION) = "'.$idclasificacion.'"': '';

		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION, PROOBSERVACIONES FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s ".$filtroClasificacion."  AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY PROPRECIOVENTAOL %s",$idempresa,$idsucursal, $tipoOrden);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getProductosGroupClasificacion($idempresa,$clasificaciones,$idsucursal, $tipoOrden, $idsMarcas){
		$clasificaciones = htmlentities($clasificaciones,ENT_QUOTES);
		if($tipoOrden=='')$tipoOrden='ASC';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroClasificacion=$clasificaciones!=''?'AND IDCLASIFICACION IN ( '.$clasificaciones.' )': '';

		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION, PROOBSERVACIONES FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s ".$filtroClasificacion."  AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY PROPRECIOVENTAOL %s",$idempresa,$idsucursal, $tipoOrden);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function getProductosGroupClasificacionOrden($idempresa,$clasificaciones,$idsucursal, $tipoOrden, $idsMarcas){ //funcion para optener productos 
		// ordenados desde el erp por PROORDEN para la plantilla 5
		$clasificaciones = htmlentities($clasificaciones,ENT_QUOTES);
		if($tipoOrden=='')$tipoOrden='ASC';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroClasificacion=$clasificaciones!=''?'AND IDCLASIFICACION IN ( '.$clasificaciones.' )': '';

		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION, PROOBSERVACIONES FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s ".$filtroClasificacion."  AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY PROORDEN %s",$idempresa,$idsucursal, $tipoOrden);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB();
		return $rstQuery;
	}


	function getProductosInicio($idempresa,$idclasificacion,$idsucursal, $tipoOrden, $idsMarcas){
		$idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);
		if($tipoOrden=='')$tipoOrden='ASC';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroClasificacion=$idclasificacion!=''?'AND MD5(IDCLASIFICACION) = "'.$idclasificacion.'"': '';

		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION, PROOBSERVACIONES FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." AND IDSUCURSAL = %s ".$filtroClasificacion."  AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY PROPRECIOVENTAOL %s LIMIT 16",$idempresa,$idsucursal, $tipoOrden);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getMarcasClasificacion($idempresa,$idclasificacion,$idsucursal){
		$idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);
		$filtroClasificacion=$idclasificacion!=''?'AND MD5(IDCLASIFICACION) = "'.$idclasificacion.'"': '';

		$this->setDataBaseERP();
		$query = sprintf("SELECT MARCA, IDMARCA FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s  AND IDSUCURSAL = %s ".$filtroClasificacion."  AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) GROUP BY IDMARCA",$idempresa,$idsucursal);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}



	function getProductosMasVendidos($idempresa,$idsucursal, $tipoOrden, $idsMarcas, $filtroPrecioMin, $filtroPrecioMax){
		$ordenPrecio= '';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroRangoPrecios=' AND PROPRECIOVENTAOL_APLICADO >='.$filtroPrecioMin.' AND PROPRECIOVENTAOL_APLICADO <='.$filtroPrecioMax;

		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTAOL, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION,PRODUCTOTOTALVENDIDO, PROOBSERVACIONES FROM vw_INVCatProductosMasVendidosPorSucursalOL WHERE IDEMPRESA = %s ".$filtroMarcas." ".$filtroRangoPrecios." AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY ".$ordenPrecio." PRODUCTOTOTALVENDIDO DESC, PRODESCRIPCIONOL ASC LIMIT 8",$idempresa,$idsucursal,$idempresa);
		$this->setQuery($query);
		// echo $query;
		$rstQuery = $this->getResult();
		$rstQuery = $this->ordenarGetResult($rstQuery, 'PROPRECIOVENTAOL', $tipoOrden);
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getProductosMasVendidosMarca($idempresa,$idsucursal, $tipoOrden, $idsMarcas, $filtroPrecioMin, $filtroPrecioMax){
		$ordenPrecio= '';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroRangoPrecios=' AND PROPRECIOVENTAOL_APLICADO >='.$filtroPrecioMin.' AND PROPRECIOVENTAOL_APLICADO <='.$filtroPrecioMax;

		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTAOL, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION,PRODUCTOTOTALVENDIDO, PROOBSERVACIONES FROM vw_INVCatProductosOL WHERE IDEMPRESA = %s ".$filtroMarcas." ".$filtroRangoPrecios." AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) ORDER BY ".$ordenPrecio." PRODUCTOTOTALVENDIDO DESC, PRODESCRIPCIONOL ASC LIMIT 16",$idempresa,$idsucursal,$idempresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$rstQuery = $this->ordenarGetResult($rstQuery, 'PROPRECIOVENTAOL', $tipoOrden);
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getProductosBuscar($idempresa,$busqueda,$idsucursal, $tipoOrden, $idsMarcas, $filtroPrecioMin, $filtroPrecioMax){
		$ordenPrecio= $tipoOrden!=''?' PROPRECIOVENTAOL '.$tipoOrden.', ':'';
		$filtroMarcas=$idsMarcas!=''?' AND MD5(IDMARCA) IN ('.$idsMarcas.')':'';
		$filtroRangoPrecios='';
		// $filtroRangoPrecios=' AND PROPRECIOVENTAOL_APLICADO >='.$filtroPrecioMin.' AND PROPRECIOVENTAOL_APLICADO <='.$filtroPrecioMax;

		$this->setDataBaseERP();
		$idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);
		$clavebusqueda = "'%".htmlentities($busqueda,ENT_QUOTES)."%'";
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROFOTO,CLASIFICACION, IDCLASIFICACION, PROOBSERVACIONES FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s ".$filtroMarcas." ".$filtroRangoPrecios." AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) AND PRODESCRIPCIONOL LIKE %s ORDER BY ".$ordenPrecio." PRODESCRIPCIONOL ASC LIMIT 100",$idempresa,$idsucursal,$idempresa,$clavebusqueda);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;

	}

	function getMarcasProductosBuscador($idempresa,$busqueda,$idsucursal){
		$this->setDataBaseERP();
		$idclasificacion = htmlentities($idclasificacion,ENT_QUOTES);
		$clavebusqueda = "'%".htmlentities($busqueda,ENT_QUOTES)."%'";
		$query = sprintf("SELECT IDMARCA, MARCA FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s  AND IDSUCURSAL = %s AND IDEMPRESACLASI = %s AND CLAVEROL=1 AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) AND PRODESCRIPCIONOL LIKE %s GROUP BY IDMARCA",$idempresa,$idsucursal,$idempresa,$clavebusqueda);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;

	}

	function getProducto($producto,$idempresa,$idsucursal){
		$this->setDataBaseERP();
		$idproductomd5 = htmlentities($producto,ENT_QUOTES);
		$query = sprintf("SELECT IDPRODUCTO,MD5(IDPRODUCTO) AS MD5IDPRODUCTO, PROCODIGO, IFNULL(PRODESCRIPCIONOL,PRODESCRIPCION) AS PRODESCRIPCIONOL, PROPRECIOVENTAOL$, PROPRECIOVENTADESCUENTOOL, PROPRECIOVENTADESCUENTOOL$, PRODESCUENTOACTIVOOL, PROPRECIOVENTAOL, PORCENTAJE, MARCA, IDFORMATO, PROMODELO, UNIDAD, PROFOTO, PROOBSERVACIONES,MD5(IDCLASIFICACION) AS MD5IDCLASIFICACION,CLASIFICACION, IDCLASIFICACION,PROESPECIFICACIONOL,PROTRIPTICOOL,PROVIDEOOL,PROTRIPTICONOMBREOL FROM vw_ProductosVentaConfiguracionOL WHERE IDEMPRESA = %s AND IDSUCURSAL = %s AND (IDTIPOPRODUCTO=1 OR IDTIPOPRODUCTO=3) AND MD5(IDPRODUCTO) = '%s' LIMIT 1",$idempresa,$idsucursal,$idproductomd5);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		if($rstQuery['IDPRODUCTO']!=NULL){
			$idproductomd5 = htmlentities($rstQuery['IDPRODUCTO'],ENT_QUOTES);
			$querygaleria = sprintf("SELECT GLRURLIMAGEN FROM vw_INVCatProductosGaleria WHERE IDEMPRESA = %s AND IDPRODUCTO = '%s' ORDER BY  GLRORDEN",$idempresa,$idproductomd5);
			$this->setQuery($querygaleria);
			$querygaleria = $this->getResult();
			$rstQuery['GALERIAIMAGEN'] = $querygaleria;
			// $rstQuery['GALERIAIMAGEN'][0]['GLRURLIMAGEN'] = $rstQuery['PROFOTO'];
		}
		$this->setDataBaseWEB(); 
		return $rstQuery;

	}

	function insertMensaje($idEmpresa, $nombreCompleto,$correo, $telefono, $mensaje){
		$nombreCompleto=htmlentities($nombreCompleto, ENT_QUOTES);
		$correo=htmlentities($correo, ENT_QUOTES);
		$telefono=htmlentities($telefono, ENT_QUOTES);
		$mensaje=htmlentities($mensaje, ENT_QUOTES);

		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("'','','','%s','%s'", $DirecMAC, $DirecIP);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='WEBContactoMensajes';
		$CampoID = 'IDWEBCONTACTOMENSAJE';
		$PostID = 'NULL';
		$Campos = 'IDEMPRESA, WCMNOMBRECOMPLETO,WCMCORREO, WCMNUMEROTELEFONICO, WCMMENSAJE, REGFECHA';

		
		$PostValores = 
		"'".$idEmpresa."'"
		.",'".$nombreCompleto."'"
		.",'".$correo."'"
		.",'".$telefono."'"
		.",'".$mensaje."'"
		.",'".date("Y-m-d H:i:s")."'";


		$DATOS_FORPROCEDURE = "'nuevo'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		return $rstQuery;
	}

	function getTotalesCarrito($productosCarrito)
	{
		$impuestos=array();
		$impuestos['SUBTOTAL']=0;
		$impuestos['IMPUESTO']=0;
		$impuestos['TOTAL']=0;

		foreach ($productosCarrito as $key => $value) {
			$impuestos['SUBTOTAL']=($impuestos['SUBTOTAL'])+($value['IMPORTESINIMPUESTO']);
			$impuestos['IMPUESTO']=($impuestos['IMPUESTO'])+($value['TOTALIMPUESTO']);
			$impuestos['TOTAL']=($impuestos['TOTAL'])+($value['IMPORTECONNIMPUESTO']);

		}
		return $impuestos;
	}

	//FUNCIONES PARA CONSULTAR DATOS DE UBICACION
	function getEstados(){
		/*consulta colonias*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDESTADO,NOMBREESTADO FROM ADMCatUbicaEstados WHERE IDPAIS = 1 ORDER BY NOMBREESTADO ASC");
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getMunicipios($IDESTADO){
		/*consulta colonias*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDMUNICIPIO,NOMBREMUNICIPIO FROM vw_ADMCatUbicaMunicipios_SelectAsistenteOL WHERE IDESTADO = %s ORDER BY NOMBREMUNICIPIO ASC",$IDESTADO);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getColonias($IDESTADO, $IDMUNICIPIO){
		/*consulta colonias*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDCOLONIA,COLONIA FROM vw_ADMCatUbicaColonias_SelectAsistenteOL WHERE IDESTADO = %s AND IDMUNICIPIO = %s ORDER BY COLONIA ASC",$IDESTADO,$IDMUNICIPIO);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

		// NUEVAS FUNCIONES PARA CONSULTAR DATOS DE UBICACION
	function getDomEstados($IDESTADO){
		/*consulta colonias*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDESTADO,NOMBREESTADO FROM ADMCatUbicaEstados WHERE IDESTADO = %s AND IDPAIS = 1 ORDER BY NOMBREESTADO ASC",$IDESTADO);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getDomMunicipios($IDESTADO, $CPOSTAL){
		/*consulta colonias*/
		$this->setDataBaseERP();
		$clavebusqueda = htmlentities($CPOSTAL,ENT_QUOTES);
		$CPOSTAL = "'%".$clavebusqueda."%'";
		$query = sprintf("SELECT IDMUNICIPIO,NOMBREMUNICIPIO FROM vw_ADMCatUbicaMunicipios_SelectAsistenteOL WHERE CODIGOPOSTAL_GROUPBY LIKE %s AND IDESTADO = %s ORDER BY NOMBREMUNICIPIO ASC",$CPOSTAL,$IDESTADO);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getDomColonias($IDESTADO, $IDMUNICIPIO, $CPOSTAL){
		/*consulta colonias*/
		$clavebusqueda = htmlentities($CPOSTAL,ENT_QUOTES);
		$CPOSTAL = "'%".$clavebusqueda."%'";
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDCOLONIA,COLONIA FROM vw_ADMCatUbicaColonias_SelectAsistenteOL WHERE CODIGOPOSTAL LIKE %s AND IDESTADO = %s AND IDMUNICIPIO = %s ORDER BY COLONIA ASC",$CPOSTAL,$IDESTADO,$IDMUNICIPIO);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}


	function getFormasPago($idEmpresa){
		/*consulta forma de pago*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT * FROM vw_VOLVentasFormasPagosMensajes WHERE IDEMPRESA = %s ORDER BY FPMORDEN ASC",$idEmpresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getDatosUbicacionCP($cpostal){
		$clavebusqueda = htmlentities($cpostal,ENT_QUOTES);
		
		$codigoPostal = "'%".$clavebusqueda."%'";
		$this->setDataBaseERP();
		// if ($tipo == 1) { Para obtener municipio y estado por codigo postal
			$query = sprintf("SELECT IDESTADO,IDMUNICIPIO FROM vw_ADMCatUbicaMunicipios_SelectAsistenteOL WHERE CODIGOPOSTAL_GROUPBY LIKE %s;",$codigoPostal);
			$this->setQuery($query);
			$rstQuery = $this->getRow();
		// } elseif ($tipo == 2) { /*Para obtener colonias por codigo postal*/
		// 	$query = sprintf("SELECT IDCOLONIA FROM vw_ADMCatUbicaColonias_SelectAsistenteOL WHERE CODIGOPOSTAL LIKE %s;",$codigoPostal);
		// 	$this->setQuery($query);
		// 	$rstQuery = $this->getResult();
		// }
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function insertUsuarioOnLine($idEmpresa, $usuNombre, $usuPaterno, $usuMaterno, $usuCorreo, $usuContrasena, $usuContrasenaConfirma, $usuTipoDeUso){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();
		$usuNombre=htmlentities($usuNombre, ENT_QUOTES);
		$usuPaterno=htmlentities($usuPaterno, ENT_QUOTES);
		$usuMaterno=htmlentities($usuMaterno, ENT_QUOTES);
		$usuCorreo=htmlentities($usuCorreo, ENT_QUOTES);

		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLine';
		$CampoID = 'IDUSUARIOOL';
		$PostID = 'NULL';
		$Campos = 'IDEMPRESA,USUNOMBRE,USUPATERNO,USUMATERNO,USUCORREO,USUPASSWORD,USUPASSWORDCONFIRMAR,IDTIPOUSO';

		
		$PostValores = 
		"'".$idEmpresa."'"
		.",'".$usuNombre."'"
		.",'".$usuPaterno."'"
		.",'".$usuMaterno."'"
		.",'".$usuCorreo."'"
		.",'".$usuContrasena."'"
		.",'".$usuContrasenaConfirma."'"
		.",'".$usuTipoDeUso."'";


		$DATOS_FORPROCEDURE = "'nuevo'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function insertUsuarioOnLineV2($idEmpresa, $usuNombre, $usuPaterno, $usuMaterno, $usuCorreo, $usuContrasena, $usuContrasenaConfirma, $usuTipoDeUso){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();
		$usuNombre=htmlentities($usuNombre, ENT_QUOTES);
		$usuPaterno=htmlentities($usuPaterno, ENT_QUOTES);
		$usuMaterno=htmlentities($usuMaterno, ENT_QUOTES);
		$usuCorreo=htmlentities($usuCorreo, ENT_QUOTES);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLine';
		$CampoID = 'IDUSUARIOOL';
		$PostID = 'NULL';
		$Campos = 'IDEMPRESA,USUNOMBRE,USUPATERNO,USUMATERNO,USUCORREO,USUPASSWORD,USUPASSWORDCONFIRMAR,IDTIPOUSO';

		$PostValores = 
		"'".$idEmpresa."'"
		.",'".$usuNombre."'"
		.",'".$usuPaterno."'"
		.",'".$usuMaterno."'"
		.",'".$usuCorreo."'"
		.",'".$usuContrasena."'"
		.",'".$usuContrasenaConfirma."'"
		.",'".$usuTipoDeUso."'";

		$query = sprintf("INSERT INTO %s (%s) VALUES (%s)",$Tabla,$Campos,$PostValores);
		$this->setQuery($query); 
		$rstQuery = $this->getInsert();

		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function insertUsuariosOnLineDomicilios($rstDataUsuDomicilio){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();
		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLineDomicilios';
		$CampoID = 'IDDOMICILIO';
		$PostID = 'NULL';
		$Campos = 'IDUSUARIOOL,IDDOMICILIOTIPO,DOMCALLEPRINCIPAL,DOMNUMEROINTERIOR,DOMNUMEROEXTERIOR,DOMENTRECALLE1,DOMENTRECALLE2,DOMCODIGOPOSTAL,DOMTELEFONO,DOMCELULAR,DOMCIUDAD,IDPAIS,IDESTADO,IDMUNICIPIO,IDCOLONIA,DOMREFERENCIA';
		
		$PostValores = 
		"'".$rstDataUsuDomicilio['IDUSUARIOOL']."'"
		.",'1'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCALLEPRINCIPAL'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMNUMEROINTERIOR'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMNUMEROEXTERIOR'], ENT_QUOTES)."'"
		.",''"
		.",''"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCODIGOPOSTAL'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMTELEFONO'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCELULAR'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCIUDAD'], ENT_QUOTES)."'"
		.",'".$rstDataUsuDomicilio['IDPAIS']."'"
		.",'".$rstDataUsuDomicilio['IDESTADO']."'"
		.",'".$rstDataUsuDomicilio['IDMUNICIPIO']."'"
		.",'".$rstDataUsuDomicilio['IDCOLONIA']."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMREFERENCIA'], ENT_QUOTES)."'";


		$DATOS_FORPROCEDURE = "'nuevo'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function insertUsuariosOnLineDomiciliosV2($rstDataUsuDomicilio){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLineDomicilios';
		$CampoID = 'IDDOMICILIO';
		$PostID = 'NULL';
		$Campos = 'IDUSUARIOOL,IDDOMICILIOTIPO,DOMCALLEPRINCIPAL,DOMNUMEROINTERIOR,DOMNUMEROEXTERIOR,DOMENTRECALLE1,DOMENTRECALLE2,DOMCODIGOPOSTAL,DOMTELEFONO,DOMCELULAR,DOMCIUDAD,IDPAIS,IDESTADO,IDMUNICIPIO,IDCOLONIA,DOMREFERENCIA';
		
		$PostValores = 
		"'".$rstDataUsuDomicilio['IDUSUARIOOL']."'"
		.",'1'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCALLEPRINCIPAL'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMNUMEROINTERIOR'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMNUMEROEXTERIOR'], ENT_QUOTES)."'"
		.",''"
		.",''"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCODIGOPOSTAL'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMTELEFONO'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCELULAR'], ENT_QUOTES)."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMCIUDAD'], ENT_QUOTES)."'"
		.",'".$rstDataUsuDomicilio['IDPAIS']."'"
		.",'".$rstDataUsuDomicilio['IDESTADO']."'"
		.",'".$rstDataUsuDomicilio['IDMUNICIPIO']."'"
		.",'".$rstDataUsuDomicilio['IDCOLONIA']."'"
		.",'".htmlentities($rstDataUsuDomicilio['DOMREFERENCIA'], ENT_QUOTES)."'";

		$query = sprintf("INSERT INTO %s (%s) VALUES (%s)",$Tabla,$Campos,$PostValores);
		$this->setQuery($query);
		$rstQuery = $this->getInsert();

		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function updateUsuarioOnLine($idEmpresa, $usuNombre, $usuPaterno, $usuMaterno, $usuCorreo, $idusuariool){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();
		$usuNombre=htmlentities($usuNombre, ENT_QUOTES);
		$usuPaterno=htmlentities($usuPaterno, ENT_QUOTES);
		$usuMaterno=htmlentities($usuMaterno, ENT_QUOTES);
		$usuCorreo=htmlentities($usuCorreo, ENT_QUOTES);

		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLine';
		$CampoID = 'IDUSUARIOOL';
		$PostID = $idusuariool;
		$Campos = 'IDEMPRESA,USUNOMBRE,USUPATERNO,USUMATERNO,USUCORREO,USUPASSWORD,USUPASSWORDCONFIRMAR';

		$PostValores="IDEMPRESA = '".$idEmpresa."',USUNOMBRE = '".$usuNombre."',USUPATERNO = '".$usuPaterno."',USUMATERNO = '".$usuMaterno."',USUCORREO = '".$usuCorreo."'";

		$DATOS_FORPROCEDURE = "'editar'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function updateUsuarioOnLineV2($idEmpresa, $usuNombre, $usuPaterno, $usuMaterno, $usuCorreo, $idusuariool){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();
		$usuNombre=htmlentities($usuNombre, ENT_QUOTES);
		$usuPaterno=htmlentities($usuPaterno, ENT_QUOTES);
		$usuMaterno=htmlentities($usuMaterno, ENT_QUOTES);
		$usuCorreo=htmlentities($usuCorreo, ENT_QUOTES);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLine';
		$CampoID = 'IDUSUARIOOL';
		$PostID = $idusuariool;
		$Campos = 'IDEMPRESA,USUNOMBRE,USUPATERNO,USUMATERNO,USUCORREO,USUPASSWORD,USUPASSWORDCONFIRMAR';

		$PostValores="IDEMPRESA = '".$idEmpresa."',USUNOMBRE = '".$usuNombre."',USUPATERNO = '".$usuPaterno."',USUMATERNO = '".$usuMaterno."',USUCORREO = '".$usuCorreo."'";

		$query = sprintf("UPDATE %s SET %s WHERE %s = %s",$Tabla,$PostValores,$CampoID,$PostID);
		$this->setQuery($query);
		$rstQuery = $this->getRow();

		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function updateUsuariosOnLineDomicilios($rstDataUsuDomicilio, $iddomicilio){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();
		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLineDomicilios';
		$CampoID = 'IDDOMICILIO';
		$PostID = $iddomicilio;
		$Campos = 'IDUSUARIOOL,IDDOMICILIOTIPO,DOMCALLEPRINCIPAL,DOMNUMEROINTERIOR,DOMNUMEROEXTERIOR,DOMENTRECALLE1,DOMENTRECALLE2,DOMCODIGOPOSTAL,DOMTELEFONO,DOMCELULAR,DOMCIUDAD,IDPAIS,IDESTADO,IDMUNICIPIO,IDCOLONIA,DOMREFERENCIA';
		
		$PostValores = 
		"IDUSUARIOOL = '".$rstDataUsuDomicilio['IDUSUARIOOL']."',
                IDDOMICILIOTIPO = '1',
                DOMCALLEPRINCIPAL = '".htmlentities($rstDataUsuDomicilio['DOMCALLEPRINCIPAL'], ENT_QUOTES)."',
                DOMNUMEROINTERIOR = '".htmlentities($rstDataUsuDomicilio['DOMNUMEROINTERIOR'], ENT_QUOTES)."',
                DOMNUMEROEXTERIOR = '".htmlentities($rstDataUsuDomicilio['DOMNUMEROEXTERIOR'], ENT_QUOTES)."',
                DOMENTRECALLE1 = '',
                DOMENTRECALLE2 = '',
                DOMCODIGOPOSTAL = '".htmlentities($rstDataUsuDomicilio['DOMCODIGOPOSTAL'], ENT_QUOTES)."',
                DOMTELEFONO = '".htmlentities($rstDataUsuDomicilio['DOMTELEFONO'], ENT_QUOTES)."',
                DOMCELULAR = '".htmlentities($rstDataUsuDomicilio['DOMCELULAR'], ENT_QUOTES)."',
                DOMCIUDAD = '".htmlentities($rstDataUsuDomicilio['DOMCIUDAD'], ENT_QUOTES)."',
                IDPAIS = '".$rstDataUsuDomicilio['IDPAIS']."',
                IDESTADO = '".$rstDataUsuDomicilio['IDESTADO']."',
                IDMUNICIPIO = '".$rstDataUsuDomicilio['IDMUNICIPIO']."',
                IDCOLONIA = '".$rstDataUsuDomicilio['IDCOLONIA']."',
                DOMREFERENCIA = '".htmlentities($rstDataUsuDomicilio['DOMREFERENCIA'], ENT_QUOTES)."'";


		$DATOS_FORPROCEDURE = "'editar'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function updateUsuariosOnLineDomiciliosV2($rstDataUsuDomicilio, $iddomicilio){
	/*Inserta nuevo usuario online*/
		$this->setDataBaseERP();

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$Tabla='ADMUsuariosOnLineDomicilios';
		$CampoID = 'IDDOMICILIO';
		$PostID = $iddomicilio;
		$Campos = 'IDUSUARIOOL,IDDOMICILIOTIPO,DOMCALLEPRINCIPAL,DOMNUMEROINTERIOR,DOMNUMEROEXTERIOR,DOMENTRECALLE1,DOMENTRECALLE2,DOMCODIGOPOSTAL,DOMTELEFONO,DOMCELULAR,DOMCIUDAD,IDPAIS,IDESTADO,IDMUNICIPIO,IDCOLONIA,DOMREFERENCIA';
		
		$PostValores = 
		"IDUSUARIOOL = '".$rstDataUsuDomicilio['IDUSUARIOOL']."',
                IDDOMICILIOTIPO = '1',
                DOMCALLEPRINCIPAL = '".htmlentities($rstDataUsuDomicilio['DOMCALLEPRINCIPAL'], ENT_QUOTES)."',
                DOMNUMEROINTERIOR = '".htmlentities($rstDataUsuDomicilio['DOMNUMEROINTERIOR'], ENT_QUOTES)."',
                DOMNUMEROEXTERIOR = '".htmlentities($rstDataUsuDomicilio['DOMNUMEROEXTERIOR'], ENT_QUOTES)."',
                DOMENTRECALLE1 = '',
                DOMENTRECALLE2 = '',
                DOMCODIGOPOSTAL = '".htmlentities($rstDataUsuDomicilio['DOMCODIGOPOSTAL'], ENT_QUOTES)."',
                DOMTELEFONO = '".htmlentities($rstDataUsuDomicilio['DOMTELEFONO'], ENT_QUOTES)."',
                DOMCELULAR = '".htmlentities($rstDataUsuDomicilio['DOMCELULAR'], ENT_QUOTES)."',
                DOMCIUDAD = '".htmlentities($rstDataUsuDomicilio['DOMCIUDAD'], ENT_QUOTES)."',
                IDPAIS = '".$rstDataUsuDomicilio['IDPAIS']."',
                IDESTADO = '".$rstDataUsuDomicilio['IDESTADO']."',
                IDMUNICIPIO = '".$rstDataUsuDomicilio['IDMUNICIPIO']."',
                IDCOLONIA = '".$rstDataUsuDomicilio['IDCOLONIA']."',
                DOMREFERENCIA = '".htmlentities($rstDataUsuDomicilio['DOMREFERENCIA'], ENT_QUOTES)."'";

		$query = sprintf("UPDATE %s SET %s WHERE %s = %s",$Tabla,$PostValores,$CampoID,$PostID);
		$this->setQuery($query);
		$rstQuery = $this->getRow();

		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function realizaPedido($dtEmpresa,$dtCabecera,$dtDetalle){
		$this->setDataBaseERP();
		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		/*Datos de cabecera*/
		$IDEMPRESA = $dtEmpresa['IDEMPRESA'];
		$IDSUCURSAL = $dtEmpresa['IDSUCURSAL'];
		$IDVENTATIPO = 1;
		$IDVENTAESTATUS = $dtCabecera['IDVENTAESTATUS'];
		$IDUSUARIOOL = ($dtCabecera['IDUSUARIOOL']!=NULL)?"'".$dtCabecera['IDUSUARIOOL']."'":"NULL";
		$IDFORMAPAGO = ($dtCabecera['FORMAPAGO']!=NULL)?$dtCabecera['FORMAPAGO']:"NULL";
		$IDDOMICILIO = ($dtCabecera['IDDOMICILIO']!=NULL)?$dtCabecera['IDDOMICILIO']:"NULL";
		$IDMETODOPAGO = 1;
		$IDPRODUCTOENVIO = ($dtCabecera['IDPRODUCTOENVIO']!=NULL)?$dtCabecera['IDPRODUCTOENVIO']:"NULL";
		$IDMODOENTREGA = $dtCabecera['TIPOENTREGA'];
		$VENFECHA = "'".date('Y-m-d')."'";
		$VENHORA = "'".date('h:i:s')."'";
		$VENTOTALENVIO =($dtCabecera['COSTOENVIO']!=NULL)?$dtCabecera['COSTOENVIO']:0;
		$VENSUBTOTAL = number_format($dtCabecera['SUBTOTAL'],2,'.','');
		$VENIMPUESTO = number_format($dtCabecera['IMPUESTO'],2,'.','');
		$VENTOTAL = number_format(($dtCabecera['TOTAL']+$VENTOTALENVIO),2,'.','');
		$IDTABULADOR = ($dtCabecera['IDTABULADOR']!=NULL && $dtCabecera['IDTABULADOR']>0)?"'".$dtCabecera['IDTABULADOR']."'":"NULL";
		$REGFECHA = "'".date('Y-m-d H:i:s')."'";
		$IDFORMAPAGOPROVEEDOR = ($dtCabecera['IDFORMAPAGOPROVEEDOR']!=NULL)?"'".$dtCabecera['IDFORMAPAGOPROVEEDOR']."'":"NULL";
		
		$Tabla='VOLVentas';
		$CampoID = 'IDVENTAOL';
		$PostID = 'NULL';
		$Campos = 'IDEMPRESA,IDSUCURSAL,IDVENTATIPO,IDVENTAESTATUS,IDUSUARIOOL,IDFORMAPAGO,IDDOMICILIO,IDMETODOPAGO,IDPRODUCTOENVIO,IDMODOENTREGA,VENFECHA,VENHORA,VENTOTALENVIO,VENSUBTOTAL,VENIMPUESTO,VENTOTAL,IDTABULADOR,IDFORMAPAGOPROVEEDOR,REGFECHA';

		$MM_Accion = 'nuevo';
		$PostValores = 
		$IDEMPRESA
		.",".$IDSUCURSAL
		.",".$IDVENTATIPO
		.",".$IDVENTAESTATUS
		.",".$IDUSUARIOOL
		.",".$IDFORMAPAGO
		.",".$IDDOMICILIO
		.",".$IDMETODOPAGO
		.",".$IDPRODUCTOENVIO
		.",".$IDMODOENTREGA
		.",".$VENFECHA
		.",".$VENHORA
		.",".$VENTOTALENVIO
		.",".$VENSUBTOTAL
		.",".$VENIMPUESTO
		.",".$VENTOTAL
		.",".$IDTABULADOR
		.",".$IDFORMAPAGOPROVEEDOR
		.",".$REGFECHA;

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$DATOS_FORPROCEDURE = "'".$MM_Accion."'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query_A = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query_A);
		$rstQuery_A = $this->getRow();

		if(!$this->getErrno()){
			if($rstQuery_A['REGRESOID']>0){
	        	/*Datos detalle*/
				$Tabla_B='VOLVentasDetalle';
				$CampoID_B = 'IDVENTADETALLE';
				$PostID_B = 'NULL';
				$Campos_B = 'IDVENTADETALLEESTATUS,IDVENTAOL,IDPRODUCTO,VTDCANTIDAD,VTDPRECIO,VTDIMPORTE,REGFECHAD';
				$MM_Accion_B = 'nuevo';
				$PostValores_B = '';
				$IDVENTAOL = $rstQuery_A['REGRESOID'];
				$IDVENTADETALLEESTATUS = 1;
				foreach ($dtDetalle as $key_D => $val_D) {
					$IDPRODUCTO = $val_D['IDPRODUCTO'];
					$VTDCANTIDAD =  number_format($val_D['CANTIDAD'],2,'.','');
					$VTDPRECIO = number_format($val_D['PROPRECIOVENTAOL'],2,'.','');
					$VTDIMPORTE = ($dtEmpresa['CFVPRECIOSCONIVA']==1)?number_format($val_D['IMPORTECONNIMPUESTO'],2,'.',''):number_format($val_D['IMPORTESINIMPUESTO'],2,'.','');
					$REGFECHAD = "'".date('Y-m-d H:i:s')."'";

					$PostValores_B = $PostValores_B."("
					.$IDVENTADETALLEESTATUS
					.",".$IDVENTAOL
					.",".$IDPRODUCTO
					.",".$VTDCANTIDAD
					.",".$VTDPRECIO
					.",".$VTDIMPORTE
					.",".$REGFECHAD
					."),";
				}
				
				$PostValores_B = trim($PostValores_B,"(),"); 
				$DATOS_FORPROCEDURE_B = "'".$MM_Accion_B."'".",'".$Tabla_B."','".$CampoID_B."',".$PostID_B.",'".$Campos_B."',".'"'.$PostValores_B.'"'.',"'.$varInfo.'"';
				$query_B = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE_B);
				$this->setQuery($query_B);
				$rstQuery_B = $this->getRow();
				$rstQuery = $rstQuery_B;
	        }else{
	        	$rstQuery = $rstQuery_A;
	        }
		}
		$this->setDataBaseWEB();
		$rstQuery['rstQuery_A'] = $rstQuery_A; 
		return $rstQuery;
	}

	function realizaPedidoV2($dtEmpresa,$dtCabecera,$dtDetalle){
		$this->setDataBaseERP();

		/*Datos de cabecera*/
		$IDEMPRESA = $dtEmpresa['IDEMPRESA'];
		$IDSUCURSAL = $dtEmpresa['IDSUCURSAL'];
		$IDVENTATIPO = 1;
		$IDVENTAESTATUS = $dtCabecera['IDVENTAESTATUS'];
		$IDUSUARIOOL = ($dtCabecera['IDUSUARIOOL']!=NULL)?"'".$dtCabecera['IDUSUARIOOL']."'":"NULL";
		$IDFORMAPAGO = ($dtCabecera['FORMAPAGO']!=NULL)?$dtCabecera['FORMAPAGO']:"NULL";
		$IDDOMICILIO = ($dtCabecera['IDDOMICILIO']!=NULL)?$dtCabecera['IDDOMICILIO']:"NULL";
		$IDMETODOPAGO = 1;
		$IDPRODUCTOENVIO = ($dtCabecera['IDPRODUCTOENVIO']!=NULL)?$dtCabecera['IDPRODUCTOENVIO']:"NULL";
		$IDMODOENTREGA = $dtCabecera['TIPOENTREGA'];
		$VENFECHA = "'".date('Y-m-d')."'";
		$VENHORA = "'".date('h:i:s')."'";
		$VENTOTALENVIO =($dtCabecera['COSTOENVIO']!=NULL)?$dtCabecera['COSTOENVIO']:0;
		$VENSUBTOTAL = number_format($dtCabecera['SUBTOTAL'],2,'.','');
		$VENIMPUESTO = number_format($dtCabecera['IMPUESTO'],2,'.','');
		$VENTOTAL = number_format(($dtCabecera['TOTAL']+$VENTOTALENVIO),2,'.','');
		$IDTABULADOR = ($dtCabecera['IDTABULADOR']!=NULL && $dtCabecera['IDTABULADOR']>0)?"'".$dtCabecera['IDTABULADOR']."'":"NULL";
		$REGFECHA = "'".date('Y-m-d H:i:s')."'";
		$IDFORMAPAGOPROVEEDOR = ($dtCabecera['IDFORMAPAGOPROVEEDOR']!=NULL)?"'".$dtCabecera['IDFORMAPAGOPROVEEDOR']."'":"NULL";
		
		$Tabla='VOLVentas';
		$CampoID = 'IDVENTAOL';
		$PostID = 'NULL';
		$Campos = 'IDEMPRESA,IDSUCURSAL,IDVENTATIPO,IDVENTAESTATUS,IDUSUARIOOL,IDFORMAPAGO,IDDOMICILIO,IDMETODOPAGO,IDPRODUCTOENVIO,IDMODOENTREGA,VENFECHA,VENHORA,VENTOTALENVIO,VENSUBTOTAL,VENIMPUESTO,VENTOTAL,IDTABULADOR,IDFORMAPAGOPROVEEDOR,REGFECHA';

		$MM_Accion = 'nuevo';
		$PostValores = 
		$IDEMPRESA
		.",".$IDSUCURSAL
		.",".$IDVENTATIPO
		.",".$IDVENTAESTATUS
		.",".$IDUSUARIOOL
		.",".$IDFORMAPAGO
		.",".$IDDOMICILIO
		.",".$IDMETODOPAGO
		.",".$IDPRODUCTOENVIO
		.",".$IDMODOENTREGA
		.",".$VENFECHA
		.",".$VENHORA
		.",".$VENTOTALENVIO
		.",".$VENSUBTOTAL
		.",".$VENIMPUESTO
		.",".$VENTOTAL
		.",".$IDTABULADOR
		.",".$IDFORMAPAGOPROVEEDOR
		.",".$REGFECHA;

		$query_A = sprintf("INSERT INTO %s (%s) VALUES (%s)",$Tabla,$Campos,$PostValores);
		$this->setQuery($query_A);
		$rstQuery_A = $this->getInsert();

		if(!$this->getErrno()){
			if($rstQuery_A['REGRESOID']>0){
	        	/*Datos detalle*/
				$Tabla_B='VOLVentasDetalle';
				$CampoID_B = 'IDVENTADETALLE';
				$PostID_B = 'NULL';
				$Campos_B = 'IDVENTADETALLEESTATUS,IDVENTAOL,IDPRODUCTO,VTDCANTIDAD,VTDPRECIO,VTDIMPORTE,REGFECHAD';
				$MM_Accion_B = 'nuevo';
				$PostValores_B = '';
				$IDVENTAOL = $rstQuery_A['REGRESOID'];
				$IDVENTADETALLEESTATUS = 1;
				foreach ($dtDetalle as $key_D => $val_D) {
					$IDPRODUCTO = $val_D['IDPRODUCTO'];
					$VTDCANTIDAD =  number_format($val_D['CANTIDAD'],2,'.','');
					$VTDPRECIO = number_format($val_D['PROPRECIOVENTAOL'],2,'.','');
					$VTDIMPORTE = ($dtEmpresa['CFVPRECIOSCONIVA']==1)?number_format($val_D['IMPORTECONNIMPUESTO'],2,'.',''):number_format($val_D['IMPORTESINIMPUESTO'],2,'.','');
					$REGFECHAD = "'".date('Y-m-d H:i:s')."'";

					$PostValores_B = $PostValores_B."("
					.$IDVENTADETALLEESTATUS
					.",".$IDVENTAOL
					.",".$IDPRODUCTO
					.",".$VTDCANTIDAD
					.",".$VTDPRECIO
					.",".$VTDIMPORTE
					.",".$REGFECHAD
					."),";
				}
				
				$PostValores_B = trim($PostValores_B,"(),"); 

				$query_B = sprintf("INSERT INTO %s (%s) VALUES (%s)",$Tabla_B,$Campos_B,$PostValores_B);
				$this->setQuery($query_B);
				$rstQuery_B = $this->getRow();
				$rstQuery = $rstQuery_B;
	        }else{
	        	$rstQuery = $rstQuery_A;
	        }
		}
		$this->setDataBaseWEB();
		$rstQuery['rstQuery_A'] = $rstQuery_A; 
		return $rstQuery;
	}

	function actualizaPedido($dtEmpresa,$dtCabecera,$dtDetalle){
		$this->setDataBaseERP();
		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		/*Datos de cabecera*/
		$IDEMPRESA = $dtEmpresa['IDEMPRESA'];
		$IDSUCURSAL = $dtEmpresa['IDSUCURSAL'];
		$IDVENTATIPO = 1;
		$IDVENTAESTATUS = $dtCabecera['IDVENTAESTATUS'];
		$IDUSUARIOOL = ($dtCabecera['IDUSUARIOOL']!=NULL)?"'".$dtCabecera['IDUSUARIOOL']."'":"NULL";
		$IDFORMAPAGO = ($dtCabecera['FORMAPAGO']!=NULL)?$dtCabecera['FORMAPAGO']:"NULL";
		$IDDOMICILIO = ($dtCabecera['IDDOMICILIO']!=NULL)?$dtCabecera['IDDOMICILIO']:"NULL";
		$IDMETODOPAGO = 1;
		$IDPRODUCTOENVIO = ($dtCabecera['IDPRODUCTOENVIO']!=NULL)?$dtCabecera['IDPRODUCTOENVIO']:"NULL";
		$IDMODOENTREGA = $dtCabecera['TIPOENTREGA'];
		$VENFECHA = "'".date('Y-m-d')."'";
		$VENTOTALENVIO =($dtCabecera['COSTOENVIO']!=NULL)?$dtCabecera['COSTOENVIO']:0;
		$VENSUBTOTAL = number_format($dtCabecera['SUBTOTAL'],2,'.','');
		$VENIMPUESTO = number_format($dtCabecera['IMPUESTO'],2,'.','');
		$VENTOTAL = number_format(($dtCabecera['TOTAL']+$VENTOTALENVIO),2,'.','');
		$IDTABULADOR = ($dtCabecera['IDTABULADOR']!=NULL && $dtCabecera['IDTABULADOR']>0)?"'".$dtCabecera['IDTABULADOR']."'":"NULL";
		$IDFORMAPAGOPROVEEDOR = ($dtCabecera['IDFORMAPAGOPROVEEDOR']!=NULL)?"'".$dtCabecera['IDFORMAPAGOPROVEEDOR']."'":"NULL";
		$REGFECHA = "'".date('Y-m-d H:i:s')."'";
		
		$Tabla='VOLVentas';
		$CampoID = 'IDVENTAOL';
		$PostID = $dtCabecera['IDVENTAOL'];
		$Campos = 'IDEMPRESA,IDSUCURSAL,IDVENTATIPO,IDVENTAESTATUS,IDUSUARIOOL,IDFORMAPAGO,IDDOMICILIO,IDMETODOPAGO,IDPRODUCTOENVIO,IDMODOENTREGA,VENFECHA,VENTOTALENVIO,VENSUBTOTAL,VENIMPUESTO,VENTOTAL,IDTABULADOR,IDFORMAPAGOPROVEEDOR,REGFECHA';

		$MM_Accion = 'editar';
		$PostValores = 
		"IDEMPRESA=".$IDEMPRESA
		.",IDSUCURSAL=".$IDSUCURSAL
		.",IDVENTATIPO=".$IDVENTATIPO
		.",IDVENTAESTATUS=".$IDVENTAESTATUS
		.",IDUSUARIOOL=".$IDUSUARIOOL
		.",IDFORMAPAGO=".$IDFORMAPAGO
		.",IDDOMICILIO=".$IDDOMICILIO
		.",IDMETODOPAGO=".$IDMETODOPAGO
		.",IDPRODUCTOENVIO=".$IDPRODUCTOENVIO
		.",IDMODOENTREGA=".$IDMODOENTREGA
		.",VENFECHA=".$VENFECHA
		.",VENTOTALENVIO=".$VENTOTALENVIO
		.",VENSUBTOTAL=".$VENSUBTOTAL
		.",VENIMPUESTO=".$VENIMPUESTO
		.",VENTOTAL=".$VENTOTAL
		.",IDTABULADOR=".$IDTABULADOR
		.",IDFORMAPAGOPROVEEDOR=".$IDFORMAPAGOPROVEEDOR
		.",REGFECHA=".$REGFECHA;

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$DATOS_FORPROCEDURE = "'".$MM_Accion."'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query_A = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query_A);
		$rstQuery_A = $this->getRow();

		if(!$this->getErrno()){
			if($rstQuery_A['MENSAJENUM']){
				$this->deleteDetalleVentaOL($dtCabecera['IDVENTAOL']);
				if(!$this->getErrno()){
		        	/*Datos detalle*/
					$Tabla_B='VOLVentasDetalle';
					$CampoID_B = 'IDVENTADETALLE';
					$PostID_B = 'NULL';
					$Campos_B = 'IDVENTADETALLEESTATUS,IDVENTAOL,IDPRODUCTO,VTDCANTIDAD,VTDPRECIO,VTDIMPORTE,REGFECHAD';
					$MM_Accion_B = 'nuevo';
					$PostValores_B = '';
					$IDVENTAOL = $dtCabecera['IDVENTAOL'];
					$IDVENTADETALLEESTATUS = 1;
					foreach ($dtDetalle as $key_D => $val_D) {
						$IDPRODUCTO = $val_D['IDPRODUCTO'];
						$VTDCANTIDAD =  number_format($val_D['CANTIDAD'],2,'.','');
						$VTDPRECIO = number_format($val_D['PROPRECIOVENTAOL'],2,'.','');
						$VTDIMPORTE = ($dtEmpresa['CFVPRECIOSCONIVA']==1)?number_format($val_D['IMPORTECONNIMPUESTO'],2,'.',''):number_format($val_D['IMPORTESINIMPUESTO'],2,'.','');
						$REGFECHAD = "'".date('Y-m-d H:i:s')."'";

						$PostValores_B = $PostValores_B."("
						.$IDVENTADETALLEESTATUS
						.",".$IDVENTAOL
						.",".$IDPRODUCTO
						.",".$VTDCANTIDAD
						.",".$VTDPRECIO
						.",".$VTDIMPORTE
						.",".$REGFECHAD
						."),";
					}
					
					$PostValores_B = trim($PostValores_B,"(),"); 
					$DATOS_FORPROCEDURE_B = "'".$MM_Accion_B."'".",'".$Tabla_B."','".$CampoID_B."',".$PostID_B.",'".$Campos_B."',".'"'.$PostValores_B.'"'.',"'.$varInfo.'"';
					$query_B = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE_B);
					$this->setQuery($query_B);
					$rstQuery_B = $this->getRow();
					$rstQuery = $rstQuery_B;
				}
	        }else{
	        	$rstQuery = $rstQuery_A;
	        }
		}
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function actualizaPedidoPagoV1($dtCabecera,$dtServicioPago){
		$this->setDataBaseERP();
		/* Inicio variables para tabla de errrores  */
		$DirecIP = $this->getRealIP();
		$DirecMAC = $this->getRealMAC();
		$varInfo=sprintf("1,1,1,'%s','%s'", $DirecMAC, $DirecIP);

		/*Datos de cabecera*/
		$IDVENTAESTATUS = $dtCabecera['IDVENTAESTATUS'];
		$IDFORMAPAGO = $dtCabecera['FORMAPAGO'];
		$VENPAGOAUTHORIZATION = "'".$dtServicioPago['AUTHORIZATION']."'";
		$VENPAGOCREATIONDATE = "'".$dtServicioPago['CREATION_DATE']."'";
		$VENPAGOSTATUS = "'".$dtServicioPago['STATUS']."'";
		$VENPAGOTYPE = "'".$dtServicioPago['TYPE']."'";
		$VENPAGOBRAND = "'".$dtServicioPago['BRAND']."'";
		$VENPAGOBANKNAME = "'".$dtServicioPago['BANK_NAME']."'";
		$VENPAGOID = "'".$dtServicioPago['ID']."'";
		$REGFECHA = "'".date('Y-m-d H:i:s')."'";
		
		$Tabla='VOLVentas';
		$CampoID = 'IDVENTAOL';
		$PostID = $dtCabecera['IDVENTAOL'];
		$Campos = 'IDVENTAESTATUS,IDFORMAPAGO,VENPAGOAUTHORIZATION,VENPAGOCREATIONDATE,VENPAGOSTATUS,VENPAGOTYPE,VENPAGOBRAND,VENPAGOBANKNAME,VENPAGOID,REGFECHA';

		$MM_Accion = 'editar';
		$PostValores = 
		"IDVENTAESTATUS=".$IDVENTAESTATUS
		.",IDFORMAPAGO=".$IDFORMAPAGO
		.",VENPAGOAUTHORIZATION=".$VENPAGOAUTHORIZATION
		.",VENPAGOCREATIONDATE=".$VENPAGOCREATIONDATE
		.",VENPAGOSTATUS=".$VENPAGOSTATUS
		.",VENPAGOTYPE=".$VENPAGOTYPE
		.",VENPAGOBRAND=".$VENPAGOBRAND
		.",VENPAGOBANKNAME=".$VENPAGOBANKNAME
		.",VENPAGOID=".$VENPAGOID
		.",REGFECHA=".$REGFECHA;

		$FORPROCEDURE = "spFormularioDinamicoGeneral(%s)";
		$DATOS_FORPROCEDURE = "'".$MM_Accion."'".",'".$Tabla."','".$CampoID."',".$PostID.",'".$Campos."',".'"'.$PostValores.'"'.',"'.$varInfo.'"';

		$query = sprintf("CALL ".$FORPROCEDURE.";",$DATOS_FORPROCEDURE);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function actualizaPedidoPago($dtCabecera,$dtServicioPago){
		$this->setDataBaseERP();

		/*Datos de cabecera*/
		$IDVENTAESTATUS = $dtCabecera['IDVENTAESTATUS'];
		$IDFORMAPAGO = $dtCabecera['FORMAPAGO'];
		$VENPAGOAUTHORIZATION = "'".$dtServicioPago['AUTHORIZATION']."'";
		$VENPAGOCREATIONDATE = "'".$dtServicioPago['CREATION_DATE']."'";
		$VENPAGOSTATUS = "'".$dtServicioPago['STATUS']."'";
		$VENPAGOTYPE = "'".$dtServicioPago['TYPE']."'";
		$VENPAGOBRAND = "'".$dtServicioPago['BRAND']."'";
		$VENPAGOBANKNAME = "'".$dtServicioPago['BANK_NAME']."'";
		$VENPAGOID = "'".$dtServicioPago['ID']."'";
		$REGFECHA = "'".date('Y-m-d H:i:s')."'";
		
		$Tabla='VOLVentas';
		$CampoID = 'IDVENTAOL';
		$PostID = $dtCabecera['IDVENTAOL'];
		$Campos = 'IDVENTAESTATUS,IDFORMAPAGO,VENPAGOAUTHORIZATION,VENPAGOCREATIONDATE,VENPAGOSTATUS,VENPAGOTYPE,VENPAGOBRAND,VENPAGOBANKNAME,VENPAGOID,REGFECHA';

		$MM_Accion = 'editar';
		$PostValores = 
		"IDVENTAESTATUS=".$IDVENTAESTATUS
		.",IDFORMAPAGO=".$IDFORMAPAGO
		.",VENPAGOAUTHORIZATION=".$VENPAGOAUTHORIZATION
		.",VENPAGOCREATIONDATE=".$VENPAGOCREATIONDATE
		.",VENPAGOSTATUS=".$VENPAGOSTATUS
		.",VENPAGOTYPE=".$VENPAGOTYPE
		.",VENPAGOBRAND=".$VENPAGOBRAND
		.",VENPAGOBANKNAME=".$VENPAGOBANKNAME
		.",VENPAGOID=".$VENPAGOID
		.",REGFECHA=".$REGFECHA;


		$query = sprintf("UPDATE %s SET %s WHERE %s = %s",$Tabla,$PostValores,$CampoID,$PostID);
		$this->setQuery($query);
		$rstQuery = $this->getRow();

		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function insertVentaDetallePago($dtCabecera,$dtServicioPago){
		$this->setDataBaseERP();

		$IDVENTAOL = $dtCabecera['IDVENTAOL'];
		$IDFORMAPAGO = $dtCabecera['FORMAPAGO'];
		$VENPAGOAUTHORIZATION = "'".$dtServicioPago['AUTHORIZATION']."'";
		$VENPAGOCREATIONDATE = "'".$dtServicioPago['CREATION_DATE']."'";
		$VENPAGOSTATUS = "'".$dtServicioPago['STATUS']."'";
		$VENPAGOTYPE = "'".$dtServicioPago['TYPE']."'";
		$VENPAGOBRAND = "'".$dtServicioPago['BRAND']."'";
		$VENPAGOBANKNAME = "'".$dtServicioPago['BANK_NAME']."'";
		$VENPAGOID = "'".$dtServicioPago['ID']."'";
		$REGFECHA = "'".date('Y-m-d H:i:s')."'";
		
		$Tabla='VOLVentasDetallePago';
		$CampoID = 'IDVENTADETALLEPAGO';
		$PostID = NULL;
		$Campos = 'IDVENTAOL,IDFORMAPAGO,VENPAGOAUTHORIZATION,VENPAGOCREATIONDATE,VENPAGOSTATUS,VENPAGOTYPE,VENPAGOBRAND,VENPAGOBANKNAME,VENPAGOID,REGFECHA';

		$MM_Accion = 'editar';
		$PostValores = 
		$IDVENTAOL
		.",".$IDFORMAPAGO
		.",".$VENPAGOAUTHORIZATION
		.",".$VENPAGOCREATIONDATE
		.",".$VENPAGOSTATUS
		.",".$VENPAGOTYPE
		.",".$VENPAGOBRAND
		.",".$VENPAGOBANKNAME
		.",".$VENPAGOID
		.",".$REGFECHA;

		$query = sprintf("INSERT INTO %s (%s) VALUES (%s)",$Tabla,$Campos,$PostValores);
		$this->setQuery($query);
		$rstQuery = $this->getRow();

		$this->setDataBaseWEB();
		return $rstQuery;
	}

	function deleteDetalleVentaOL($idventaol){
		$query = sprintf("DELETE FROM VOLVentasDetalle WHERE IDVENTAOL = %s",$idventaol);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		return $rstQuery;
	}

	function getTabuladorCostoEnvio($idtabulador){
		/*consulta forma de pago*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDPRODUCTO,TABPRECIOVENTA  FROM VOLVentasEnviosTabulador WHERE IDTABULADOR = %s",$idtabulador);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getTabuladorCostoEnvioColonia($idEmpresa, $idSucursal ,$idColonia){
		/*consulta colonia*/
		$this->setDataBaseERP();
		$query = sprintf("SELECT IDTABULADOR,COLONIA,TABPRECIOVENTA,IDPRODUCTO FROM vw_VOLVentasEnviosTabulador WHERE IDEMPRESA = %s AND IDSUCURSAL = '%s' AND IDCOLONIA = '%s' AND IDPROVEEDOR=%s",$idEmpresa,$idSucursal,$idColonia,$idEmpresa);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	 
	function getUsuarioPorEmail($emailaverificar, $empresa){
		$this->setDataBaseERP();
		$emailaverificar = trim($emailaverificar);
		$emailaverificar = htmlentities($emailaverificar,ENT_QUOTES);
		$clavebusqueda = htmlentities($emailaverificar,ENT_QUOTES);

		$query = sprintf("SELECT IDUSUARIOOL, IDDOMICILIO, USUNOMBRE, USUPATERNO, USUMATERNO, USUCORREO, DOMCALLEPRINCIPAL, DOMNUMEROINTERIOR, DOMNUMEROEXTERIOR, DOMCODIGOPOSTAL, DOMCELULAR, DOMREFERENCIA, IDESTADO, IDMUNICIPIO, IDCOLONIA FROM vw_frmADMUsuariosOnLine WHERE IDEMPRESA = %s AND USUCORREO = '%s'",$empresa,$clavebusqueda);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB(); 
		$result = $this->DecodeRow($rstQuery);
		return $result;

	}
	 
	function getUsuarioPorEmailTipoUso($emailaverificar, $empresa, $idTipoUso){
		$this->setDataBaseERP();
		$emailaverificar = trim($emailaverificar);
		$emailaverificar = htmlentities($emailaverificar,ENT_QUOTES);
		$clavebusqueda = htmlentities($emailaverificar,ENT_QUOTES);

		$query = sprintf("SELECT IDUSUARIOOL, IDDOMICILIO, USUNOMBRE, USUPATERNO, USUMATERNO, USUCORREO, DOMCALLEPRINCIPAL, DOMNUMEROINTERIOR, DOMNUMEROEXTERIOR, DOMCODIGOPOSTAL, DOMCELULAR, DOMREFERENCIA, IDESTADO, IDMUNICIPIO, IDCOLONIA,IDTIPOUSO FROM vw_frmADMUsuariosOnLine WHERE IDEMPRESA = %s AND USUCORREO = '%s' AND IDTIPOUSO = '%s'",$empresa,$clavebusqueda, $idTipoUso);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB(); 
		$result = $this->DecodeRow($rstQuery);
		return $result;

	}

	function getUsuarioLogin($correo, $contrasenamd5, $idempresa){
		$this->setDataBaseERP();
		$correo = htmlentities($correo,ENT_QUOTES);
		$contrasenamd5 = htmlentities($contrasenamd5,ENT_QUOTES);

		$query = sprintf("SELECT IDUSUARIOOL, IDDOMICILIO, USUNOMBRE, USUPATERNO, USUMATERNO, USUCORREO, DOMCALLEPRINCIPAL, DOMNUMEROINTERIOR, DOMNUMEROEXTERIOR, DOMCODIGOPOSTAL, DOMCELULAR, DOMREFERENCIA, IDESTADO, IDMUNICIPIO, IDCOLONIA FROM vw_frmADMUsuariosOnLine WHERE IDEMPRESA = %s AND USUCORREO = '%s' AND USUPASSWORD='%s' AND IDTIPOUSO = 2",$idempresa,$correo, $contrasenamd5);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		$result = $this->DecodeRow($rstQuery);
		return $result;

	}
	
    function getNivelesNavegacion($idempresa, $idclasificacion){
        $this->setDataBaseERP();
        $query = sprintf("CALL sp_RecorridoWebINVCatClasificacionPRD(0,%s,%s)",$idclasificacion,$idempresa);
        $this->setQuery($query);
        $rstQuery = $this->getResult();
        $this->setDataBaseWEB(); 
        return $rstQuery;
    }

    function getNivelesNavegacionMD5($idempresa,$clasificacionMD5){
        $this->setDataBaseERP();
        $query = sprintf("CALL sp_RecorridoWebINVCatClasificacionPRDMD5(0,'%s',%s)",$clasificacionMD5,$idempresa);
        $this->setQuery($query);
        $rstQuery = $this->getResult();
        $this->setDataBaseWEB(); 
        return $rstQuery;
    }

    function validarDatos($information){
    	$status = 0;
    	if ($information['NOMBRE'] != '' && $information['APELLIDOP'] != '' && $information['APELLIDOM'] != '' && $information['CORREO'] != ''  && $information['CALLE'] != '' && $information['NUMEROEXT'] != '' && $information['CODIGOPOSTAL'] != '' && $information['TELEFONO'] != '' && $information['ESTADO'] != '' && $information['MUNICIPIO'] != '' && $information['COLONIA'] != '' ) {
    		$status = 1;
    	} else {
    		$staTtus = 0;
    	}
    	return $status;
    }

	function sucursalEmpresaInformacion($IDEMPRESA, $IDSUCURSAL){
		$this->setDataBaseERP();
		$query = sprintf("SELECT * FROM vwCstFrmSucursales WHERE IDEMPRESA = %s AND IDSUCURSAL = %s",$IDEMPRESA,$IDSUCURSAL);
		$this->setQuery($query);
		$rstQuery = $this->getRow();
		$this->setDataBaseWEB();
		return $rstQuery;

	}

    function getMarcasClasificacion_($IDEMPRESA, $IDSUCURSAL, $IDCLASIFICACIONMD5){
        $filtroClasificacion=$IDCLASIFICACIONMD5!=''?' AND MD5(IDCLASIFICACION)="'.$IDCLASIFICACIONMD5.'"':'';

        $this->setDataBaseERP();
        $query = sprintf("SELECT * FROM vw_INVCatMarcasClasificacionOL WHERE IDEMPRESA = %s  AND IDSUCURSAL=%s ".$filtroClasificacion,$IDEMPRESA,$IDSUCURSAL);
        $this->setQuery($query);
        $rstQuery = $this->getResult();
        $this->setDataBaseWEB();
        // echo $query;
        return $rstQuery;

    }
    function getMarcas($IDEMPRESA, $IDSUCURSAL){
        $this->setDataBaseERP();
        $query = sprintf("SELECT * FROM vw_INVCatMarcasOL WHERE IDEMPRESA = %s AND IDSUCURSAL=%s",$IDEMPRESA,$IDSUCURSAL);
        $this->setQuery($query);
        $rstQuery = $this->getResult();
        $this->setDataBaseWEB();
        return $rstQuery;

    }
	function FormasDeEnviotabulador($infoSucursal, $infoContacto){
		$IDEMPRESA = $infoSucursal['IDEMPRESA'];
		$IDSUCURSAL = $infoSucursal['IDSUCURSAL'];
		$this->setDataBaseERP();

		$VP_IDEMPRESA_CFG = $IDEMPRESA;
		$VP_IDEMPRESA = $IDEMPRESA;
		$VP_IDSUCURSAL = $IDSUCURSAL;
		$VP_IDPAIS = 1;
		$VP_IDESTADO = $infoContacto['ESTADO'];
		$VP_IDMUNICIPIO = $infoContacto['MUNICIPIO'];
		$VP_IDCOLONIA = $infoContacto['COLONIA'];
		

		$query = sprintf("CALL sp_VOLVentasEnviosTabulador(%s,%s,%s,%s,%s,%s,%s)",$VP_IDEMPRESA_CFG,$VP_IDEMPRESA,$VP_IDSUCURSAL,$VP_IDPAIS,$VP_IDESTADO,$VP_IDMUNICIPIO,$VP_IDCOLONIA);

		$this->setQuery($query);
		$rstQuery = $this->getResult();


		
		$this->setDataBaseWEB();
		
		// $result = $this->EncodeRow($rstQuery);
		return $rstQuery;
	}

	function getCredencialServicio($idempresa,$idsucursal,$idformapagoproveedor){
		$this->setDataBaseERP();
        $query = sprintf("SELECT * FROM VOLVentasFormasPagosProveedorKeys WHERE IDEMPRESA = %s AND IDSUCURSAL=%s AND IDFORMAPAGOPROVEEDOR=%s",$idempresa,$idsucursal,$idformapagoproveedor);
        $this->setQuery($query);
        $rstQuery = $this->getRow();
        if($rstQuery['IDPROVEEDORPAGO']==NULL){
        	$query = sprintf("SELECT * FROM VOLVentasFormasPagosProveedorKeys WHERE IDEMPRESA = %s AND IDSUCURSAL IS NULL AND IDFORMAPAGOPROVEEDOR=%s",$idempresa,$idformapagoproveedor);
	        $this->setQuery($query);
	        $rstQuery = $this->getRow();
        }
        $this->setDataBaseWEB();
        return $rstQuery;
	}

	function getVentaOnline($dtEmpresa,$idventa){
		$this->setDataBaseERP();
        $query = sprintf("SELECT IDVENTAOL,VENFOLIOCOTIZA FROM VOLVentas WHERE IDEMPRESA = %s AND IDSUCURSAL=%s AND IDVENTAOL=%s",$dtEmpresa['IDEMPRESA'],$dtEmpresa['IDSUCURSAL'],$idventa);
        $this->setQuery($query);
        $rstQuery = $this->getRow();
        $this->setDataBaseWEB();
        return $rstQuery;
	}

	function getFormaPagoServicio($idempresa,$idformapagobase){
		$this->setDataBaseERP();
        $query = sprintf("SELECT IDFORMAPAGO FROM SYSConfiguraCatFormaPago WHERE IDEMPRESA = %s AND IDFORMAPAGOBASE = %s LIMIT 1",$idempresa,$idformapagobase);
        $this->setQuery($query);
        $rstQuery = $this->getRow();
        $this->setDataBaseWEB();
        return $rstQuery;
	}

	function getTemplateServicio($pgDominioServicio,$dtEmpresaServicios,$webserviciopago=NULL){
		$result = NULL;
		if($pgDominioServicio['TIPOWEBSERVICIO']==3){
			foreach ($dtEmpresaServicios as $key => $value) {
				if($value['IDCONFIGURAWEBSERVICIO']==$pgDominioServicio['IDCONFIGURAWEBSERVICIO'] && $value['IDCONFIGURAWEBSERVICIO']!=$webserviciopago){
					$result = $dtEmpresaServicios[$key];
				}
			}
		}else{
			foreach ($dtEmpresaServicios as $key => $value) {
				if($value['CWSPRINCIPAL']==1){
					$result = $dtEmpresaServicios[$key];
				}
			}
		}
		return $result;
	}

	function SearchTemplateServicio($idtiposervicio,$dtEmpresaServicios){
		$result = NULL;
		foreach ($dtEmpresaServicios as $key => $value) {
			if($value['IDCONFIGURAWEBSERVICIO']==$idtiposervicio){
				$result = $dtEmpresaServicios[$key];
			}
		}
		return $result;
	}

	function getTemplateServicioExtra($idempresaservicio,$dtEmpresaServicios,$webserviciopago){
		$result = NULL;
		foreach ($dtEmpresaServicios as $key => $value) {
			if($value['IDEMPRESASERVICIO']!=$idempresaservicio && $value['IDCONFIGURAWEBSERVICIO']!=$webserviciopago){
				$result[]= $dtEmpresaServicios[$key];
			}
		}
		return $result;
	}

	function getUsuariosToken($dtToken){
		$this->setDataBaseERP();
        $query = sprintf("SELECT TOKENNOTIFICACION FROM vw_ADMUsuariosTokenNotificacionMovil WHERE IDEMPRESA = %s AND IDSUCURSAL = %s AND IDFUNCION = %s",$dtToken['IDEMPRESA'],$dtToken['IDSUCURSAL'],$dtToken['IDFUNCION']);
        $this->setQuery($query);
        $rstQuery = $this->getResult();
        $this->setDataBaseWEB();
        return $rstQuery;
	}


	function getGaleriaMenu($idempresa, $Sucursal=NULL){
		/*consulta colonias*/
		$this->setDataBaseERP();
		if (empty($Sucursal)) {
			$query = sprintf("SELECT * FROM vw_VOLVentasMenuGaleria WHERE IDEMPRESA = %s AND IDSUCURSAL IS NULL ORDER BY VMGORDEN ASC",$idempresa);
		} else {
			$query = sprintf("SELECT * FROM vw_VOLVentasMenuGaleria WHERE IDEMPRESA = %s AND IDSUCURSAL = %s ORDER BY VMGORDEN ASC",$idempresa, $Sucursal);
		}
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getGirosEmpresa($idEmpresa){

		$query = sprintf("SELECT * FROM ADMClienteCatGiros WHERE GIRACTIVO=1 AND IDEMPRESA=%s",$idEmpresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		return $rstQuery;

	}

	function getCorreosEmpresa($idEmpresa,$idSucursal,$idTipoAlerta){
		$this->setDataBaseERP();
		$query = sprintf("CALL sp_SYSMONAlertasPerfilesUsuarios(%s,%s,%s)",$idEmpresa,$idSucursal,$idTipoAlerta);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getBannerSlider($idEmpresa,$idSucursal){
		$this->setDataBaseERP();
		$query = sprintf("CALL sp_VOLBannerSlider(%s,%s)",$idEmpresa,$idSucursal);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getMarcasSlider($idEmpresa){
		$this->setDataBaseERP();
		$query = sprintf("CALL sp_VOLMarcasSlider(%s)",$idEmpresa);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}

	function getProductosRelacionados($idProducto,$idEmpresa,$idSucursal){
		$this->setDataBaseERP();
		$query = sprintf("CALL sp_VOLProductosRelacionados(%s,%s,'%s')",$idEmpresa,$idSucursal,$idProducto);
		$this->setQuery($query);
		$rstQuery = $this->getResult();
		$this->setDataBaseWEB(); 
		return $rstQuery;
	}


}


?>