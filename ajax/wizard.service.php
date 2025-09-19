<?php 
require_once('../config/config.php');
require_once('../classes/class.bll.php');

if(!$_POST['CASE']){
	header("Location:../login.php");
	exit();
}
if(!$util->validar_sesion()){
	$session = 0;
	$jsonResult = array('session'=> $session);
	echo json_encode($jsonResult);
	exit();
}

/*Datos de inicialización*/
	$CASE=$_POST['CASE'];
	$session = 1;
	$NUMMENSAJE=$MENSAJE=$rstData=$console='';

/*Datos para CRUD*/
	$wizard = new Wizard;

/*Casos*/
	switch ($CASE) {
		case 'getwizard':
			$CODEMPLEADO = trim($_SESSION['CODEMPLEADO']);
			$rstData = $wizard->getWizard($CODEMPLEADO);
			if($rstData['rstEmpleado']==NULL) unset($_SESSION['CODEMPLEADO']);
			if($wizard->getErrno()){
				$NUMMENSAJE = $wizard->getErrno();
				$MENSAJE =$wizard->getError();
			}
		break;
		case 'setwizard':
			$IDEMPLEADO = $_POST['PEMPLEADO'];
			$IDPREGUNTA = $_POST['PPREGUNTA'];
			$IDRESPUESTA = $_POST['PRESPUESTA'];
			$console = $wizard->setRespuesta($IDEMPLEADO,$IDPREGUNTA,$IDRESPUESTA);
			if($wizard->getErrno()){
				$NUMMENSAJE = $wizard->getErrno();
				$MENSAJE =$wizard->getError();
			}
		break;
	}

$jsonResult = array('session'=> $session,'NUMMENSAJE' => $NUMMENSAJE,'MENSAJE' => $MENSAJE,'rstData'=>$rstData,'console'=>$console);
echo json_encode($jsonResult);

?>