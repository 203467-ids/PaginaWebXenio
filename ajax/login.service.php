<?php 
require_once('../config/config.php');
require_once('../classes/class.bll.php');

if(!$_POST['CASE']){
	header("Location:../login.php");
	exit();
}

/*Datos de inicialización*/
	$CASE=$_POST['CASE'];
	$session = 1;
	$NUMMENSAJE=$MENSAJE=$rstData=$console='';

/*Datos para CRUD*/
	$util_login = new Wizard;

/*Casos*/
	switch ($CASE) {
		case 'getlogin':
			$CODEMPLEADO = trim($_POST['PCODUSUARIO']);
			$rstEmpleado = $util_login->getLogin($CODEMPLEADO);
			if($rstEmpleado!=NULL && $rstEmpleado>0){
				$_SESSION['CODEMPLEADO']=$CODEMPLEADO;
			}else{
				$NUMMENSAJE = 1;
				$MENSAJE = 'Las preguntas del día ya fueron respondidas';
			} 
			if($util_login->getErrno()){
				$NUMMENSAJE = $util_login->getErrno();
				$MENSAJE =$util_login->getError();
			}
		break;
	}

$jsonResult = array('session'=> $session,'NUMMENSAJE' => $NUMMENSAJE,'MENSAJE' => $MENSAJE,'rstData'=>$rstData,'console'=>$console);
echo json_encode($jsonResult);

?>