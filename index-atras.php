
<?php

        $varhostClave=explode(".", $_SERVER['HTTP_HOST']);
        // $varhostClave[0] = ($varhostClave[0]=='www')?$varhostClave[1]:$varhostClave[0];

        if($varhostClave[0]=='www'){
                if($varhostClave[1]=='store'){
                        $varhostClave[1] = $varhostClave[2];
                }
                $varhostClave[0] = $varhostClave[1];
        }else if($varhostClave[0]=='store'){
                $varhostClave[0] = $varhostClave[1];
        }else if($varhostClave[0]=='turismo'){
                header("Location: https://unionjuarez.gob.mx");
				exit;
        }

        switch ($varhostClave[0]) {
                /*case 'xenio':
                        require_once('web/index.php');
                break;*/

                case 'empresa':
                        require_once('xenioempresa/index.php');
                break;

                /*case 'joyeriagutierrez':
                        require_once('joyeriagutierrez/index.php');
                break;*/

                case 'casadelosbizcochos':
                        require_once('casadelosbizcochos/index.php');
                break;

                case 'registro-aws':
                        require_once('registro-aws/index.php');
                break;

                case 'clustertichiapas-becas-google':
                        require_once('clustertichiapas-becas-google/index.php');
                break;

                default:
                        require_once('wdv2/index.php');
                break;
        }

 ?>
