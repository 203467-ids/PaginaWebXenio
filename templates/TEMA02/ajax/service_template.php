<?php 
session_start();
require_once('../../../classes/class.bll.php');
// require_once(DOC_ROOT.'classes/class.bll.php');
require_once('../../../config/config.php');
require_once('../classes/class.bll.php');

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
	$secciones = new Secciones();


/*Casos*/
	switch ($CASE) {
		case 'LoadCarrito':
		$rstData['ListaCarritoHtml']=$secciones->getAction('cart',0,$_SESSION[$_SISTEMA_SESION]);
		$rstData['CARTCOUNT']=count($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']);
		break;
		case 'LoadMunicipios':
			$IDESTADO= $_POST['ESTADO'];
			$resulMunicipios= $pageweb->getMunicipios($IDESTADO);
			$rstData=$secciones->getOptionstMunicipios($resulMunicipios);
			$console=json_encode($_POST);
		break;
		case 'LoadColonias':
			$IDMUNICIPIO= $_POST['MUNICIPIO'];
			$IDESTADO= $_POST['ESTADO'];
			$resulMunicipios= $pageweb->getColonias($IDESTADO,$IDMUNICIPIO);
			$rstData=$secciones->getOptionstColonias($resulMunicipios);
			$console=json_encode($_POST);
		break;
	}

$jsonResult = array('session'=> $session,'NUMMENSAJE' => $NUMMENSAJE,'MENSAJE' => $MENSAJE,'rstData'=>$rstData,'console'=>$console);
echo json_encode($jsonResult);

?>