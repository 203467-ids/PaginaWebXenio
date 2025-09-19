<?php 
error_reporting(E_ALL ^ E_WARNING ^ E_NOTICE);
require_once('../../../util.config.php');
$usuario = new Usuario();
$cobranza = new Cobranza();
$array_img = '';
$mensaje_img='';
$flag_img=1;
if(!$usuario->validar_sesion()){
	$session = 0;
	$rst_service = array('session'=> $session);
	echo json_encode($rst_service);
	exit();
}

function save_file($remoto_img,$name_img,$prefijo_img,$url_carp){

	if($name_img!=NULL && $name_img!=''){
		$name_array = explode(".",$name_img);
		$ext_img = '.'.end($name_array);
		$destino_img = $url_carp.$prefijo_img.$ext_img;
		if(file_exists($url_carp)){
			$url_perm = fileperms($url_carp);
			if(move_uploaded_file($remoto_img,$destino_img)){
				$url_img="'".$destino_img."'";
				// $url_img='"'.$destino_img.'"';
				$GLOBALS['array_img'][]=$destino_img;
			}else{
				$GLOBALS['flag_img']=0;
				$url_img='NULL';
				$GLOBALS['mensaje_img']='Error al guardar archivo';
				// $GLOBALS['mensaje_img']='Error al guardar archivo. Permisos de la carperta: '.substr(sprintf('%o',$url_perm),-4);
			}
		}else{
			$GLOBALS['flag_img']=0;
			$url_img='NULL';
			$GLOBALS['mensaje_img']='No se encontró carpeta para archivos';
		}
	}else{
		$GLOBALS['flag_img']=0;
		$url_img='NULL';
		$GLOBALS['mensaje_img']='No seleccionó ningún archivo';
	}		
	return $url_img;
}

$MENSAJE='';
$NUMMENSAJE='';
$idUsuario = $_SESSION[$_SISTEMA_SESION]['usuario']['idusuario'];
$session = 1;
$CASO= $_POST['CASE'];

switch ($CASO) {
	case 'pago':
		$Cpto = $_POST['CPTO'];
		$Cuenta = $_POST['CUENTA'];
		$TipoCuenta = $_POST['TIPOCUENTA'];
		$Credito = $_POST['CREDITO'];
		$Observacion = $_POST['OBSERVACION'];

		$rstQuery = $cobranza->cba_pago($Cpto,$Cuenta,$TipoCuenta,$Credito,$Observacion,$idUsuario);
		$NUMMENSAJE = $rstQuery['Exito'];
		$MENSAJE = $rstQuery['Mensaje'];
		break;

	case 'nopago':
		$Cpto = $_POST['CPTO'];
		$Cuenta = $_POST['CUENTA'];
		$TipoCuenta = $_POST['TIPOCUENTA'];
		$Credito = $_POST['CREDITO'];
		$cidEstatus = $_POST['ESTATUS'];
		$Observacion = $_POST['OBSERVACION'];

		$rstQuery = $cobranza->cba_nopago($Cpto,$Cuenta,$TipoCuenta,$Credito,$cidEstatus,$Observacion,$idUsuario);
		
		$NUMMENSAJE = $rstQuery['Exito'];
		$MENSAJE = $rstQuery['Mensaje'];
		break;

	case 'abono':
		$Cpto = $_POST['CPTO'];
		$Cuenta = $_POST['CUENTA'];
		$TipoCuenta = $_POST['TIPOCUENTA'];
		$Credito = $_POST['CREDITO'];
		$cidEstatus = $_POST['ESTATUS'];
		$Observacion = $_POST['OBSERVACION'];
		$Monto = $_POST['MONTO'];
		$CMonto = $_POST['CMONTO'];

		$rstQuery = $cobranza->cba_abonoVoluntario($Cpto,$Cuenta,$TipoCuenta,$Credito,$cidEstatus,$Observacion,$Monto,$CMonto,$idUsuario);
		
		$NUMMENSAJE = $rstQuery['Exito'];
		$MENSAJE = $rstQuery['Mensaje'];
		break;
	case 'servicios':
		$serv_data=$_POST['tr'];
		$file_data=$_FILES['tr'];
		$idCliente=$_POST['CLIENTE_SERV'];
		$idSucursal=$_POST['SUCURSAL_SERV'];
		$rst_idMax=$cobranza->cba_idmax_clientes_serv($idSucursal);
		$id=$rst_idMax['Id_Max'];
		$FechaHoraMov = date('Y-m-d H:i:s');
		$query_values = '';
		$url_carp='../files/Otros_Servicios/';
		foreach ($serv_data as $key_serv => $value_serv) {
			$id = $id+1;
			$prefijo_img = $idSucursal.'_'.$id;
			switch ($value_serv['ID']) {
				case 1:
				case 2:
					$remoto_img = $file_data['tmp_name'][$key_serv]['IMAGEN_SERV'];
					$name_img=$file_data['name'][$key_serv]['IMAGEN_SERV'];
					$url_img = save_file($remoto_img,$name_img,$prefijo_img,$url_carp);
					$query_values.="(".$idSucursal.",".$id.",'".$FechaHoraMov."',".$idCliente.",".$value_serv['ID'].",'".$value_serv['MONTO_SERV']."',"."NULL,NULL,NULL,NULL,".$url_img.",".$idUsuario."),";
					// $query_values.="(".$idSucursal.",".$id.',"'.$FechaHoraMov.'",'.$idCliente.",".$value_serv['ID'].',"'.$value_serv['MONTO_SERV'].'",'."NULL,NULL,NULL,NULL,".$url_img.",".$idUsuario."),";
					break;
				case 3:
					$remoto_img = $file_data['tmp_name'][$key_serv]['IMAGEN_SERV'];
					$name_img=$file_data['name'][$key_serv]['IMAGEN_SERV'];
					$url_img = save_file($remoto_img,$name_img,$prefijo_img,$url_carp);
					$query_values.="(".$idSucursal.",".$id.",'".$FechaHoraMov."',".$idCliente.",".$value_serv['ID'].",'".$value_serv['MONTO_SERV']."',".$value_serv['COMPANIA_SERV'].",'".$value_serv['REF1_SERV']."','".$value_serv['REF2_SERV']."'".",NULL,".$url_img.",".$idUsuario."),";
					// $query_values.="(".$idSucursal.",".$id.',"'.$FechaHoraMov.'",'.$idCliente.",".$value_serv['ID'].',"'.$value_serv['MONTO_SERV'].'",'.$value_serv['COMPANIA_SERV'].',"'.$value_serv['REF1_SERV'].'","'.$value_serv['REF2_SERV'].'"'.",NULL,".$url_img.",".$idUsuario."),";
					break;
				case 4:
					$query_values.="(".$idSucursal.",".$id.",'".$FechaHoraMov."',".$idCliente.",".$value_serv['ID'].",'".$value_serv['MONTO_SERV']."',".$value_serv['COMPANIA_SERV'].",'".$value_serv['REF1_SERV']."','".$value_serv['REF2_SERV']."',"."NULL,NULL,".$idUsuario."),";
					// $query_values.="(".$idSucursal.",".$id.',"'.$FechaHoraMov.'",'.$idCliente.",".$value_serv['ID'].',"'.$value_serv['MONTO_SERV'].'",'.$value_serv['COMPANIA_SERV'].',"'.$value_serv['REF1_SERV'].'","'.$value_serv['REF2_SERV'].'",'.",NULL,NULL,".$idUsuario."),";
					break;
			}
		}
		$query_values = trim($query_values,',');
		if ($flag_img==1){
			$rstQuery = $cobranza->cba_insert_servicio($query_values);
			$NUMMENSAJE = $rstQuery['Exito'];
			$MENSAJE = $rstQuery['Mensaje'];
		}else{
			$NUMMENSAJE = 0;
			$MENSAJE = $mensaje_img;
		}
		if($NUMMENSAJE==0 && $array_img!=''){
			foreach ($array_img as $key_img => $value_img) {
				if(file_exists($value_img)){
					unlink($value_img);
				}
			}
		}
		break;
}

$rst_service = array('session'=> $session,'NUMMENSAJE' => $NUMMENSAJE,'MENSAJE' => $MENSAJE,'rstQuery' => $rstQuery);
echo json_encode($rst_service);

?>