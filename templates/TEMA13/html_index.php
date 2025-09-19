<?php
require_once($template_ruta . 'classes/class.bll.php');

/* Variables disponibles
$pgweb - funciones para páginas web.
$dtEmpresa - arreglo con datos de la empresa.
$template_ruta - ruta de la plantilla.
*/

/*Inicialización de clase y varibles para elementos de la plantilla*/
$secciones = new Secciones();
$idempresa = $dtEmpresa['IDEMPRESA'];
$idtematipo = $dtEmpresa['IDTEMATIPO'];
$pagetitulo = $dtEmpresa['EMPPAGETITULO'];

//$html_body='';

/*Menú de navegación
	se cambiara
	*/
//$art=$menu = $pgweb->getMenu_op($idempresa);//obtenemos las opciones del menu ,$templateServicioExtra,$pgDominioServicio


/*Cuerpo de plantilla - Secciones //comentado solo para tomar datos de la bd*/
/*
	foreach ($art as $key_art => $val_menu) {
		$seccion_art = $pgweb->getSeccionArt($val_menu['IDMENU']);
	
		if($seccion_art){
			$html_body = $html_body.$secciones->getSecciones($seccion_art);
		}
	}*/

/*secciones estaticas*/
$seccion1 = $secciones->Seccion1();
$planes = $secciones->plans();
$giro = $secciones->Giros();
$cliente = $secciones->Clientes();
$clau = $secciones->clausulas();
$footer = $secciones->footer($dtEmpresa);

?>

<!DOCTYPE html>
<html lang="es" class="no-js">

<head>
    <meta charset="UTF-8">
    <title><?php echo $pagetitulo; ?></title>


    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <!-- <link rel="shortcut icon"  href="<?= $dtEmpresa['EMPPAGEICONO'] ?>"> -->
    <link rel="shortcut icon" href="./wdv2/templates/TEMA14/images/indice.png">

    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/bootstrap.min.css">
    <link rel="stylesheet" href="https://pro.fontawesome.com/releases/v5.10.0/css/all.css" integrity="sha384-AYmEC3Yw5cVb3ZcuHtOA93w35dYTsvhLPVnYs9eStHfGJvOvKxVfELGroGkvsg+p" crossorigin="anonymous" />
    <!-- Bootstrap 5.3.6 para soporte de modales -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/animate.css">
    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/slick.css">
    <link rel="stylesheet" href="<?php echo $template_ruta; ?>js/rs-plugin/css/settings.css">
    <script type="text/javascript" src="<?php echo $template_ruta; ?>js/modernizr.custom.32033.js"></script>
    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/domweb.css">
    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/custom.css">
    <!-- CSS para botones de carrito -->
    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/botones-carrito.css">

    <link rel="stylesheet" href="<?php echo $template_ruta; ?>css/styles.css">

    <script type="text/javascript">
        var webloc = 'https://www.xenio.mx/web/webfiles';
    </script>
</head>

<body>
    <div id="loader" class="">
        <div class="loaderBody"></div>
    </div>
    <!-- Pluggin de chat online tawk.to -->
    <!--Start of Tawk.to Script-->

    <!--End of Tawk.to Script-->
    <script type="text/javascript">
        var Tawk_API = Tawk_API || {},
            Tawk_LoadStart = new Date();

        (function() {

            var s1 = document.createElement("script"),
                s0 = document.getElementsByTagName("script")[0];

            s1.async = true;

            s1.src = 'https://embed.tawk.to/5de7fa42d96992700fcac4ac/default';

            s1.charset = 'UTF-8';

            s1.setAttribute('crossorigin', '*');

            s0.parentNode.insertBefore(s1, s0);

        })();
    </script>
    <!-- Fin Pluggin de chat online tawk.to -->
    <!-- Pluggin de Facebook -->
    <div id="fb-root"></div>
    <script>
        (function(d, s, id) {
            var js, fjs = d.getElementsByTagName(s)[0];
            if (d.getElementById(id)) return;
            js = d.createElement(s);
            js.id = id;
            js.src = 'https://connect.facebook.net/es_ES/sdk.js#xfbml=1&version=v2.12';
            fjs.parentNode.insertBefore(js, fjs);
        }(document, 'script', 'facebook-jssdk'));
    </script>
    <!-- Fin Pluggin de Facebook -->
    <div class="container-fluid p-0  fixed-top">
        <!--menu principal-->
        <!--inicio nav-->
        <nav class="navbar navbar-expand-lg navbar-light  color-nav p-0">
            <div class="container-fluid">
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                    <i class="fas fa-bars"></i>
                </button>
                <a href="https://xenio.mx/" class="d-inline-block d-md-inline-block d-lg-none d-xl-none d-xxl-none">
                    <img src="<?php echo $template_ruta . "images/iconoXwhite.png"; ?>" alt="" style="width: auto; height: 20px;">
                </a>
                <a href="https://xenio.mx/erpappV2/pages/login.php" class="mr-2 d-inline-block d-md-inline-block d-lg-none d-xl-none d-xxl-none">
                    <i class="fa fa-user-circle   " aria-hidden="true"></i>
                </a>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <div class="row mx-auto">
                        <ul class="navbar-nav me-auto m-0 ">
                            <li class="mr-3"><a class="my-2 mx-4 d-none d-md-none d-lg-inline-block d-xl-inline-block d-xxl-inline-block" style="" href="https://xenio.mx/">
                                    <img src="<?php echo $template_ruta . "images/iconoXwhite.png"; ?>" alt="" style="width: auto; height: 20px;">
                                </a> </li>
                            <li class="nav-item mx-4">
                                <a class="nav-link" href="https://xenioerp.xenio.mx/">ERP</a>
                            </li>
                            <li class="nav-item mx-4">
                                <a class="nav-link" href="https://puntoventa.xenio.mx/">Punto de venta</a>
                            </li>
                            <li class="nav-item mx-4">
                                <a class="nav-link" href="https://tienda.xenio.mx/">Tienda en línea</a>
                            </li>
                            <li class="nav-item mx-4">
                                <a class="nav-link active" href="https://menudigital.xenio.mx/">Menú digital</a>
                            </li>
                            <li class="nav-item mx-4">
                                <a class="nav-link" href="https://paginasweb.xenio.mx/">Página web</a>
                            </li>
                            <li class="mx-4">
                                <a href="https://xenio.mx/erpappV2/pages/login.php" target="_blank"><button class="btn btn-sm  rounded-pill xenio-btn-log d-none d-md-none d-lg-inline-block d-xl-inline-block d-xxl-inline-block" type="button">Iniciar sesión</button></a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>

        </nav>

        <!-- here goes chapternav -->
        <!--submenu-->
        <nav id="chapternav" class="chapternav with-paddles">
            <div class="chapternav-wrapper">
                <ul class="chapternav-items">
                    <li class="chapternav-item chapternav-item-menud">
                        <a class="chapternav-link" href="#Seccion1">
                            <figure class="chapternav-icon"></figure>
                            <span class="chapternav-label" role="text">Menú digital</span>
                        </a>
                    </li>
                    <li class="chapternav-item chapternav-item-Planes">
                        <a class="chapternav-link" href="#sPlanes">
                            <figure class="chapternav-icon"></figure>
                            <span class="chapternav-label" role="text">Planes</span>
                        </a>
                    </li>
                    <li class="chapternav-item chapternav-item-Giros">
                        <a class="chapternav-link" href="#sGiros">
                            <figure class="chapternav-icon"></figure>
                            <span class="chapternav-label" role="text">Giros</span>
                        </a>
                    </li>
                    <li class="chapternav-item chapternav-item-clientes">
                        <a class="chapternav-link" href="#sClientes">
                            <figure class="chapternav-icon"></figure>
                            <span class="chapternav-label" role="text">Clientes</span>
                        </a>
                    </li>
                    <li class="chapternav-item chapternav-item-brochure">
                        <a class="chapternav-link" href="#">
                            <figure class="chapternav-icon"></figure>
                            <span class="chapternav-label" role="text">Brochure</span>
                        </a>
                    </li>
                </ul>
                <div class="chapternav-paddles">
                    <button class="chapternav-paddle chapternav-paddle-left" aria-hidden="true" disabled=""></button>
                    <button class="chapternav-paddle chapternav-paddle-right" aria-hidden="true" disabled=""></button>
                </div>
            </div>
        </nav>
        <!--fin submenu-->
    </div>
    <!--Fin nav-->
    <!--inicio contenedor-->
    <div class="container-fluid pt-3">
        <?php
        /*Secciones*/
        echo $seccion1;
        echo $planes;
        echo $giro;
        echo $cliente;
        echo $clau;
        ?>
    </div>
    <?php echo $footer; ?>
    <!-- ______________________________________________ -->
    <script src="<?php echo $template_ruta; ?>js/jquery-1.11.1.min.js"></script>
    <script src="<?php echo $template_ruta; ?>js/slick.min.js"></script>
    <script src="<?php echo $template_ruta; ?>js/placeholdem.min.js"></script>
    <script src="<?php echo $template_ruta; ?>js/rs-plugin/js/jquery.themepunch.plugins.min.js"></script>
    <script src="<?php echo $template_ruta; ?>js/rs-plugin/js/jquery.themepunch.revolution.min.js"></script>
    <script src="<?php echo $template_ruta; ?>js/waypoints.min.js"></script>
    <script src="<?php echo $template_ruta; ?>js/scripts.js"></script>
    <script>
        $(document).ready(function() {
            appMaster.preLoader();
        });
    </script>
    <!-- RESOURCE -->
    <script type="text/javascript" src="<?php echo $template_ruta; ?>js/bootstrap.min.js"></script>
    <!-- Bootstrap 5.3.6 JS para soporte de modales -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/js/bootstrap.bundle.min.js"></script>

    <script src="<?php echo $template_ruta; ?>js/domweb.js"></script>
    <script src="<?php echo $template_ruta; ?>js/custom.js"></script>
    <script src="<?php echo $template_ruta; ?>js/SweetAlert.js"></script>
    <!-- Modal loader para carrito -->
    <script src="/wdv2/js/modal-all-in-one.js"></script>
    <script src="/wdv2/js/modal-loader.js"></script>
    <script type="text/javascript">
        $(document).ready(function() {
            // showMsg(1, "hola");
            cargarDatosPage();
        });
    </script>

    <!-- scripts de configuracion general -->
    <script src="<?php echo $urlRoot; ?>js/config.js"></script>
    <script src="<?php echo $urlRoot; ?>js/master.js"></script>
    <script src="<?php echo $urlRoot; ?>component/jalert/jquery-confirm.min.js"></script>

    <!-- Contenedor para modales dinámicos -->
    <div id="modal-root"></div>

</body>

</html>