<?php

	$version = PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;

	switch($version)
	{
		case "5.3":
			$showErrors = E_ALL & ~E_NOTICE & ~E_DEPRECATED & ~E_STRICT;
			break;
		case "5.4":
		case "5.6":
			$showErrors = E_ALL ^ (E_STRICT | E_NOTICE | E_DEPRECATED | E_WARNING);
			break;
		default:
			$showErrors = E_ALL ^ (E_STRICT | E_NOTICE | E_DEPRECATED );
			break;
	}
	error_reporting($showErrors);
	ini_set('display_errors', '1');

	if(function_exists('xdebug_disable')){
		xdebug_disable();
	}

	header('Content-type: text/html; charset=utf-8');

	mb_internal_encoding('UTF-8');
	mb_http_output('UTF-8');
	mb_http_input('UTF-8');
	mb_regex_encoding('I');
	ob_start('mb_output_handler');

	if (!isset($_SESSION)) {
		session_start();
		if($_SESSION["CFGTIEMPOSESSION"]!=NULL && $_SESSION["CFGTIEMPOSESSION"]>0){
			$lifetimeS=$_SESSION["CFGTIEMPOSESSION"];
			session_write_close();
			ini_set("session.gc_maxlifetime",$lifetimeS);
			ini_set("session.cookie_lifetime",$lifetimeS);
			session_start(); 
			setcookie(session_name(),session_id(),time()+$lifetimeS);
		}
	}
	$conf_timezone = (isset($_SESSION['CFGTIMEZONE']))?$_SESSION['CFGTIMEZONE']:'America/Mexico_City';
	date_default_timezone_set($conf_timezone);

?>