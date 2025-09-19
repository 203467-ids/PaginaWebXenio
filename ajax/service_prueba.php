<?php 

$respuesta = $_POST['TEXTO'] ;

$rst_service = array('respuesta'=> $respuesta);
echo json_encode($rst_service);

 ?>