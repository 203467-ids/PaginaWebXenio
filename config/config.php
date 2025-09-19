<?php
require_once('init.php');

$sqlHost = 'localhost';


$sqlDb = 'DBPAGINASWEBV2';
$sqlDbErp = 'DBERPAPPV2';
/*$sqlUser = 'DevJova';
$sqlPw = 'D3vJ0v4';*/

$sqlUser = 'root';
$sqlPw = '2025Fase';

$_SISTEMA_SESION = 'PW';
$firmaEmpresa = 'xenio.mx';
$_POLITICASPRIVACIDAD = 'https://xenio.mx/erpappV2/files/Politicas/Politicas-XENIO.pdf';
$_TERMINOSCONDICIONES = 'https://xenio.mx/erpappV2/files/Politicas/Terminos-XENIO.pdf';
$_SEMILLAPASS = "x3n10.m3g4s0ft";

$urlRoot = "";
$templateRoot = $urlRoot."templates/";
$fileRoot = "erpappV2/";
//$httpRoot = "https://";
 $httpRoot = "http://";
$hostRoot = $_SERVER['HTTP_HOST'];
//$webRoot = 'https://'.$_SERVER['HTTP_HOST']."/".$urlRoot;
$webRoot = 'http://'.$_SERVER['HTTP_HOST']."/".$urlRoot;
$docRoot = $_SERVER['DOCUMENT_ROOT']."/".$urlRoot;


/** RUTAS GENERALES **/
define('DOC_ROOT', $docRoot);
define('WEB_ROOT', $webRoot);
define('FILE_ROOT', $fileRoot);
define('HTTP_ROOT', $httpRoot);
define('HOST_ROOT', $hostRoot);

/** BASE DE DATOS **/
define('SQL_HOST', $sqlHost);
define('SQL_DATABASE', $sqlDb);
define('SQL_DATABASEERP', $sqlDbErp);
define('SQL_USER', $sqlUser);
define('SQL_PASSWORD', $sqlPw);

?>
