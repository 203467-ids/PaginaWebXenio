<?php 
require_once('../config/config.php');
require_once('../classes/class.bll.php');
include_once('../classes/plantilla_mail.class.php');


if(!$_POST['CASE']){
	header("Location:../login.php");
	exit();
}


function cron_ServiceWebmail($dataEmail){

	$plant_mail = new Plantilla_mail;

	/* DEFINICIÓN DE VARIABLES EXISTENTES

	1.- $dataEmail['setTo'] = Correo(s) al que se le enviarán los emails. Ej. "correo@mail.com,correo2@mail.com"
	2.- $dataEmail['setSubject'] = Asunto del email. Ej. "Envio de cotización"
	3.- $dataEmail['setMenssage'] = Mensaje del email. Ej. "Adjunto van los archivos correspondientes."
	4.- $dataEmail['setFile'] = Ruta de archivos que se adjuntaran en los emails. Ej. "https://xenio.mx/files/miarchivo.pdf,https://xenio.mx/files/miarchivo2.pdf"
	5.- $dataEmail['fileDelete'] = Indica si, al terminar de enviar el email, se borraran los archivos enviados. 1 para eliminar, 0 para no eliminar. Sino se envía por defecto toma el valor 0.
	6.- $dataEmail['tipoPlantilla'] = Indica el tipo de plantilla a utilizar en el cuerpo del mensaje para el email.

	*/
	
	/*Declaración de variables*/
	$arr_rutas = (isset($dataEmail['setFile']) && $dataEmail['setFile']!="")?explode(",",$dataEmail['setFile']):"";
	$jsonDataLambda['emailPara'] = $dataEmail['setTo'];
	$jsonDataLambda['asunto'] = $dataEmail['setSubject'];
	$jsonDataLambda['mensaje'] = $dataEmail['setMenssage'];
	// $fileDelete = (isset($dataEmail['fileDelete']))?$dataEmail['fileDelete']:0;

	if($arr_rutas!=""){
		foreach ($arr_rutas as $key_rutas => $val_rutas) {
			$num_rutas = $key_rutas + 1;
			$jsonDataLambda['ruta_archivo'.$num_rutas] = $val_rutas;
		}
	}

	/*Llenado de plantilla*/
	if(isset($dataEmail['tipoPlantilla']) && $dataEmail['tipoPlantilla']!=''){
		$data['MENSAJE'] = $dataEmail['setMenssage'];
		$tipoplantilla = $dataEmail['tipoPlantilla'];
		$rstPlantilla = $plant_mail->genera_plantilla($data,$tipoplantilla);
		$jsonDataLambda['mensaje'] = $rstPlantilla['PLANTILLA'];
		if(isset($rstPlantilla['TITULO'])){
			$jsonDataLambda['titulo'] = $rstPlantilla['TITULO'];
		}
	}

	//*************** Envio web service ****************

	//url de la petición
	// $url = 'http://'.$ip_publica_config.'/API/webmail/service_webmail.php';
	$url = 'https://dwsxh10441.execute-api.us-east-2.amazonaws.com/dev/send-mail';
	 
	//inicializamos el objeto CUrl
	$ch = curl_init($url);
	 
	//creamos el json a partir de nuestro arreglo
	// $jsonDataEncoded = json_encode($jsonData);
	$jsonDataEncoded = json_encode($jsonDataLambda);
	 
	//Indicamos que nuestra petición sera Post
	curl_setopt($ch, CURLOPT_POST, 1);
	 
	 //para que la peticion no imprima el resultado como un echo comun, y podamos manipularlo
	 curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
	 
	//Adjuntamos el json a nuestra petición
	curl_setopt($ch, CURLOPT_POSTFIELDS, $jsonDataEncoded);
	 
	//Agregamos los encabezados del contenido
	curl_setopt($ch, CURLOPT_HTTPHEADER, array('Content-Type: application/json'));
	 
	//ignorar el certificado, servidor de desarrollo
	//utilicen estas dos lineas si su petición es tipo https y estan en servidor de desarrollo
	//curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, FALSE);
	//curl_setopt($process, CURLOPT_SSL_VERIFYHOST, FALSE);
	 
	//Ejecutamos la petición
	$result =json_decode(curl_exec($ch),true);

	// cerramos la sesión cURL
	curl_close ($ch);

	/*if(!$result['fail']){
		foreach ($arr_rutas as $key_rutas => $val_rutas) {
			if(file_exists($val_rutas) && $fileDelete==1){
				unlink($val_rutas);
			}
		}
	}*/

	return $result;

}

?>