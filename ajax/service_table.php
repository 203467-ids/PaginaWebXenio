<?php 
/*require_once('../../../util.config.php');

$cobranza = new Cobranza();
$array = $cobranza->lista_clientes();

$output = array(
  'data' => $array
);

echo json_encode($output);*/

foreach ($_POST['tr'] as $key => $value) {
	foreach ($value as $key_2 => $value_2) {
		echo $key_2.":".$value_2." - ";
	}
}


?>