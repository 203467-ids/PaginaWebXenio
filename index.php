<?php
ob_start();
error_reporting(E_ALL);
ini_set('display_errors', 1);
session_start();
 
require_once('config/config.php');
require_once('classes/class.bll.php');

/*if(!$util->validar_sesion()){
    header("Location:login.php");
    exit();
} */

/*Inicialización de clase para páginas web*/
$pgweb = new PageWeb;
$pgServerHost = $_SERVER['HTTP_HOST'];
$templateName = NULL;


/*Obtener datos de empresa*/
$pgServicios = $pgweb->getWebServicios();
$pgDominioServicio = $pgweb->getDominioServicio($pgServerHost,$pgServicios);
$dtEmpresa = $pgweb->getEmpresa($pgDominioServicio);




//exit();

if($dtEmpresa['IDCONFIGURAWEB']>0){
	/*Obtener servicios web*/
	
	$pgWebServicioPago = 3; //ID de servicio exclusivo para hacer pedidos y pagos
	$pgEmpresaServicios = $pgweb->getWebEmpresaServicios($dtEmpresa['IDCONFIGURAWEB']); //Obtener todos los servicios de la empresa
	$templateServicio = $pgweb->getTemplateServicio($pgDominioServicio,$pgEmpresaServicios,$pgWebServicioPago); //Validar si la empresa tiene el servicio donde nos encontramos
	$templateServicioExtra = $pgweb->getTemplateServicioExtra($templateServicio['IDEMPRESASERVICIO'],$pgEmpresaServicios,$pgWebServicioPago); // Obtener otros servicios

	// $util->pre($dtEmpresa);

	/*Datos de sucursal para tienda online*/
	if($templateServicio['IDCONFIGURAWEBSERVICIO']==2){
		$idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
		if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
			$rstSucursalEmpresa = $pgweb->getSucursal($dtEmpresa['IDEMPRESA']);
			if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
				$_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
				$idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
			}else{
				$idsucursalEmpresa = -1;
			}
		}
	}
     

        if($templateServicio['IDCONFIGURAWEBSERVICIO']==4){
                $idsucursalEmpresa = $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'];
                if($idsucursalEmpresa==NULL || $idsucursalEmpresa<=0){
                        $rstSucursalEmpresa = $pgweb->getSucursal($dtEmpresa['IDEMPRESA']);
                        if($rstSucursalEmpresa['IDSUCURSAL']!=NULL){
                                $_SESSION[$_SISTEMA_SESION]['EMPRESA']['IDSUCURSAL'] = $rstSucursalEmpresa['IDSUCURSAL'];
                                $idsucursalEmpresa = $rstSucursalEmpresa['IDSUCURSAL'];
                        }else{
                                $idsucursalEmpresa = -1;
                        }
                }
        }    

	/*Nombre de tema o plantilla web de la empresa*/
	$templateName = $templateServicio['TEMA'];
    print_r($templateServicio);
	/*Plantilla de pago*/
	$templateStep = (isset($_GET['step']))?trim($_GET['step']):'';
	if($templateStep!=''){
		$countProductos  = count($_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS']);
		$templateServicioPedido = $pgweb->SearchTemplateServicio($pgWebServicioPago,$pgEmpresaServicios);
		$templateName = $templateServicioPedido['TEMA'];
		if($countProductos<=0){
			header("Location: /");
			exit();
		}
	}
}

$templateName = ($templateName==NULL)?'WEBERROR':$templateName;

/*Se carga plantilla*/
$template_ruta = $templateRoot.$templateName."/";
include_once($template_ruta."html_index.php");
echo $template_ruta; exit();
/*Sección de prueba*/
if(isset($_GET['pro'])){

	$util->pre($pgweb->getError());
	$util->pre($_SESSION);

}

?>