<?php
/**
 * 
 */
class Secciones
{
	//funcion que retorna el html de acurdo al tipo de seccion de la empresa
  // Función para uso con la BD
	// function getSecciones($seccionArt){
		
			
	// 	$htmlSeccion = '';
	// 	$filtroDuplicados = array_unique($seccionArt); // filtrar para obtener una unica seccion
		
	// 	foreach ($filtroDuplicados as $key_art => $val_art) {
	// 		$secciontipo = $val_art['IDSECCIONTIPOUSO'];
			
	// 		switch ($secciontipo) { 
	// 			case 2: /*seccion Tienda en Línea*/
	// 				$htmlSeccion=$htmlSeccion.$this->Seccion1($seccionArt);
	// 				break;
	// 			case 9: /*seccion Giros*/
	// 				$htmlSeccion=$htmlSeccion.$this->Giros($seccionArt);
	// 				break;
	// 			case 11: /*Diseño seccion planes*/
	// 				$htmlSeccion=$htmlSeccion.$this->plans($seccionArt);
	// 				break;
				
	// 				$htmlSeccion=$htmlSeccion.'';
	// 				break;
	// 		}
	// 	}

	// 	return $htmlSeccion;
	// }


	function Images($index=0){
		global $template_ruta;

		$imagen[0] = $template_ruta."images/transparent.png";
		$imagen[1] = $template_ruta."images/iconoXwhite.png";
		$imagen[2] = $template_ruta."images/punto-venta.jpg";
    //clientes
    $imagen[3] = $template_ruta."images/clientes/cliente1.jpg";
    $imagen[4] = $template_ruta."images/clientes/cliente2.jpg";
    $imagen[5] = $template_ruta."images/clientes/cliente3.jpg";
    $imagen[6] = $template_ruta."images/clientes/cliente4.png";
    $imagen[7] = $template_ruta."images/clientes/cliente5.jpg";
    $imagen[8] = $template_ruta."images/clientes/cliente6.png";

		return $imagen[$index];
	}
	function getUrlStore(){
		$root = explode(".",HOST_ROOT);
		$url = '';
		foreach ($root as $key_root => $val_root) {
			if($key_root==0){
				$url = ($val_root=='www')?$url.$val_root.".store.":$url."store.".$val_root.".";
			}else{
				$url = $url.$val_root.".";
			}
		}
		$url = HTTP_ROOT.trim($url,".");
		return $url;
	}
	

	function Seccion1(){
		$seccion = '';
		$seccion = $seccion.'
		  <!--inicio seccion 1-->
		<div id="Seccion1" class="anchor"></div>
        <div id="bg-s1" class="row justify-content-center mt-5 ">
		  <img src="'.$this->Images(2).'" class=" p-0 mt-5">
        </div>
        
    	<!--fin seccion 1-->
		';	
		return $seccion;
	}
	function plans(){
		$seccion = '
		<!--inicio seccion planes-->
		<div id="sPlanes" class="anchor"></div>
        <div id="" class="row justify-content-center mt-3 mx-xs-0 mx-sm-5 mx-md-3  mx-lg-5 mx-xl-5 mx-xxl-5 xenio-bg px-xs-0 px-sm-5 px-md-3 px-lg-5 px-xl-5 px-xxl-5 py-5 ">
            <div class="text-center mb-5">
              <h1 class="dark fw-bold">Planes</h1>
              <h3 class="xenio-subtitle"><strong class="word">Encuentra</strong> el plan perfecto para tu negocio</h3>
            </div>
		';

		$planes = [
			[
				'id' => '2',
				'nombre' => 'Básico',
				'precio' => '2320.00',
				'duracion_meses' => 12,
				'tabla' => '
                      <tr>
                        <td>1</td>
                        <td>Sucursal</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Usuario activo</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Almacén e Inventario</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Kardex de productos</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Envió de documentos por correo electrónico desde la plataforma XENIO(Facturas, tickets, corte turno)</td>
                      </tr>
                      <tr>
                        <td>250</td>
                        <td>Productos</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Clientes</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Caja por turno de venta activo</td>
                      </tr>
                      <tr>
                        <td>500</td>
                        <td><sup>1</sup> Ventas mensuales </td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Vales de entrada y salida de efectivo</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Devoluciones </td>
                      </tr>
                      <tr>
                        <td>Por consumo</td>
                        <td><sup>2</sup> Facturación electrónica (timbres SAT)</td>
                      </tr>
                      <tr>
                        <td>7</td>
                        <td>Reportes 
                            (Productos más vendidos, ventas por sucursal, facturas emitidas, ventas por clasificación, Inventario físico, ventas por vendedor y corte de caja)
                            </td>
                      </tr>
                      <tr>
                        <td>2</td>
                        <td><sup>3</sup> Horas de capacitación virtual para acceso y manejo de la plataforma, configuración de información del negocio</td>
                      </tr>'
			],
			[
				'id' => '7',
				'nombre' => 'Estándar',
				'precio' => '3828.00',
				'duracion_meses' => 12,
				'extra' => '<p class="mb-0 rec"><i class="fas fa-crown"></i> Recomendado</p>',
				'tabla' => '
                      <tr>
                        <td>1</td>
                        <td>Sucursal</td>
                      </tr>
                      <tr>
                        <td>2</td>
                        <td>Usuario activo</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Almacén e Inventario</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Kardex de productos</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Envió de documentos por correo electrónico desde la plataforma XENIO(Facturas, tickets, corte turno)</td>
                      </tr>
                      <tr>
                        <td>500</td>
                        <td>Productos</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Clientes</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Caja por turno de venta activo</td>
                      </tr>
                      <tr>
                        <td>1000</td>
                        <td><sup>1</sup> Ventas mensuales </td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Vales de entrada y salida de efectivo</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Devoluciones </td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Cuentas por cobrar </td>
                      </tr>
                      <tr>
                        <td>50</td>
                        <td><sup>2</sup> Facturación electrónica (timbres SAT)</td>
                      </tr>
                      <tr>
                        <td>7</td>
                        <td>Reportes 
                            (Productos más vendidos, ventas por sucursal, facturas emitidas, ventas por clasificación, Inventario físico, ventas por vendedor y corte de caja)
                            </td>
                      </tr>
                      <tr>
                        <td>2</td>
                        <td><sup>3</sup> Horas de capacitación virtual para acceso y manejo de la plataforma, configuración de información del negocio</td>
                      </tr>'
			],
			[
				'id' => '4',
				'nombre' => 'Profesional',
				'precio' => '4640.00',
				'duracion_meses' => 12,
				'tabla' => '
                      <tr>
                        <td>1</td>
                        <td>Sucursal</td>
                      </tr>
                      <tr>
                        <td>3</td>
                        <td>Usuarios activos</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Almacén e Inventario</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Kardex de productos</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Envió de documentos por correo electrónico desde la plataforma XENIO(Facturas, tickets, corte turno)</td>
                      </tr>
                      <tr>
                        <td>1000</td>
                        <td>Productos</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Clientes</td>
                      </tr>
                      <tr>
                        <td>1</td>
                        <td>Caja por turno de venta activo</td>
                      </tr>
                      <tr>
                        <td>1500</td>
                        <td><sup>1</sup> Ventas mensuales </td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Vales de entrada y salida de efectivo</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Devoluciones </td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Cuentas por cobrar</td>
                      </tr>
                      <tr>
                        <td>100</td>
                        <td><sup>2</sup> Facturación electrónica (timbres SAT)</td>
                      </tr>
                      <tr>
                        <td>Ilimitado</td>
                        <td>Monedero electrónico </td>
                      </tr>
                      <tr>
                        <td>9</td>
                        <td>Reportes 
                            (Productos más vendidos, ventas por sucursal, facturas emitidas, ventas por clasificación, Inventario físico, ventas por vendedor y corte de caja)
                            </td>
                      </tr>
                      <tr>
                        <td>2</td>
                        <td><sup>3</sup> Horas de capacitación virtual para acceso y manejo de la plataforma, configuración de información del negocio</td>
                      </tr>'
			],
		];

		foreach ($planes as $plan) {
			$extra = isset($plan['extra']) ? $plan['extra'] : '';
			$precioLimpio = floatval(str_replace(',', '', $plan['precio']));

			$planJson = htmlspecialchars(json_encode([
				'id' => $plan['id'],
				'nombre' => $plan['nombre'],
				'servicio' => 'PUNTO VENTA',
				'planNombre' => $plan['nombre'],
				'precio' => $precioLimpio,
				'duracion_meses' => intval($plan['duracion_meses']),
			]), ENT_QUOTES, 'UTF-8');

			$seccion .= '
            <!--plan ' . strtolower($plan['nombre']) . '-->
            <div class="col-12 col-sm-12 col-md-4 col-lg-4  col-xl-4 col-xxl-4 text-center plan-shadow rounded border-end py-5">
                ' . $extra . '
                <h1 class="dark fw-bold ' . (isset($plan['extra']) ? '' : 'mt-5') . '">' . $plan['nombre'] . '</h1>
                <h3 class="plan-title-price">$' . number_format($precioLimpio, 2) . ' MXN</h3>
                <h4 class="plan-sub-price">Anual</h4>

                <div class="btn-compra" data-plan=\'' . $planJson . '\'>
                    <i class="fas fa-shopping-cart icono-compra mt-2" title="Comprar plan ' . $plan['nombre'] . '"></i>
                    <div class="comprar-texto">Comprar</div>
                </div>

                <!--inicia tabla planes-->
                <table class="table mt-5" id="tabla-planes">
                    <tbody>' . $plan['tabla'] . '</tbody>
                </table>
                <!--fin tabla planes-->

                <div class="btn-compra mt-4" data-plan=\'' . $planJson . '\'>
                    <i class="fas fa-shopping-cart icono-compra" title="Comprar plan ' . $plan['nombre'] . '"></i>
                    <div class="comprar-texto">Comprar</div>
                </div>

                <p class="iva-texto mt-2">*Precio incluye IVA</p>
            </div>';
		}

		$seccion .= '
        </div>
   		 <!--fin planes-->
		';
		
		return $seccion;
	}

  function timbres(){
    $timbres = [
        [
            'id' => '101',
            'nombre' => 'Paquete 1',
            'cantidad' => 100,
            'precio' => 290.00
        ],
        [
            'id' => '102',
            'nombre' => 'Paquete 2',
            'cantidad' => 300,
            'precio' => 765.60
        ],
        [
            'id' => '103',
            'nombre' => 'Paquete 3',
            'cantidad' => 500,
            'precio' => 1160.00
        ],
        [
            'id' => '104',
            'nombre' => 'Paquete 4',
            'cantidad' => 1000,
            'precio' => 2088.00
        ],
        [
            'id' => '105',
            'nombre' => 'Paquete 5',
            'cantidad' => 5000,
            'precio' => 5800.00
        ],
        [
            'id' => '106',
            'nombre' => 'Paquete 6',
            'cantidad' => 10000,
            'precio' => 9280.00
        ],
    ];

    $seccion = '';
    $seccion = $seccion.'
    <!--inicio tabla paquete timbres-->
    <div id="" class="row justify-content-center mt-5 ">
        
        <!--tabla timbres-->
        <div class="col-10 col-sm-8 col-md-8 col-lg-8  col-xl-8 col-xxl-8 text-center py-5 borde-tabla plan-shadow">
            <h2 class="dark fw-bold">Paquete de timbres para <strong class="word fw-700">facturación</strong> electrónica</h2>
            <!--inicia tabla planes-->
            <table class="table tabla-timbres mt-4">
                <thead class="tabla-head">
                  <tr>
                    <td>Paquete</td>
                    <td>Cantidad</td>
                    <td>P.Unitario*</td>
                    <td>Importe</td>
                    <td></td>
                  </tr>
                </thead>
                <tbody>';

    foreach ($timbres as $paquete) {
        $id = $paquete['id'];
        $precioUnitario = number_format($paquete['precio'] / $paquete['cantidad'], 3);
        $precioTotal = number_format($paquete['precio'], 2);
        $seccion .= '
                  <tr>
                    <td>' . $paquete['nombre'] . '</td>
                    <td>' . number_format($paquete['cantidad']) . '</td>
                    <td>$' . $precioUnitario . '</td>
                    <td>$' . $precioTotal . '</td>
                    <td>
                        <button class="btn btn-xenio-cart btn-sm"
                            onclick=\'ModalPago.show({
                                plan: {
                                    id: ' . $id . ',
                                    nombre: "' . $paquete['nombre'] . '",
                                    Servicio: "TIMBRE",
									planNombre:'. $paquete['nombre'] .',
                                    precio: ' . $paquete['precio'] . ',
                                    duracion_meses: 0
                                }
                            })\'>
                            Comprar <i class="fas fa-shopping-cart"></i>
                        </button>
                    </td>
                  </tr>';
    }

    $seccion .= '
                </tbody>
            </table>
            <!--fin tabla timbres-->
        </div>
        <div class="col-10 col-sm-8 col-md-8 col-lg-8  col-xl-8 col-xxl-8 text-left py-3">
          <p class="xenio-subtitle">*Precio incluye IVA</p>
        </div>
    </div>
    <!--fin tabla paquete timbres-->
    ';  
    return $seccion;
  }

  function Giros(){
		$seccion = '';
		$seccion = '
		
		<div id="sGiros" class="anchor"></div>
		<div id="" class="pt-pb-1 my-5 ">
			<div class="text-center">
				<h1 class="dark fw-bold">Giros comerciales</h1>
				<h3 class="xenio-subtitle"><strong class="word">Atendemos</strong> a la gran mayoría de giros comerciales existentes</h3>
			</div>
			<div id="carouselGiros" class="carousel slide d-none d-sm-block d-md-block d-lg-block d-xl-block d-xxl-block" data-bs-ride="carousel">
				<div class="carousel-inner">
					<div class="carousel-item active">
						<div class="container-fluid">
							<div class="row pt-pb-2 justify-content-center">
								<div class="col-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-giros shadow text-left">
											<i class="fal fa-utensils fa-3x"></i>
											<p class="card-title-giros">Restaurantes</p>
										</div>
									</div>
								</div>
								<div class="col-3 col-sm-3 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros shadow text-left">
											<i class="fal fa-hammer fa-3x"></i>
											<p class="card-title-giros">Materiales para construcción</p>
										</div>
									</div>
								</div>
								<div class="col-3 col-sm-3 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros shadow text-left">
											<i class="fal fa-shopping-cart fa-3x"></i>
											<p class="card-title-giros">Abarrotes</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row pt-pb-2 justify-content-center">
								<div class="col-3 col-sm-3 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros shadow text-left">
											<i class="fal fa-tools fa-3x"></i>
											<p class="card-title-giros">Refaccionaria</p>
										</div>
									</div>
								</div>
								<div class="col-3 col-sm-3 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros shadow text-left">
											<i class="fal fa-toolbox fa-3x"></i>
											<p class="card-title-giros">Ferreterías, eléctricas y electrónicas</p>
										</div>
									</div>
								</div>
								<div class="col-3 col-sm-3 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros shadow text-left">
											<i class="fal fa-meat fa-3x"></i>
											<p class="card-title-giros">Carnicerías y pollerías</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<button class="carousel-control-prev" type="button" data-bs-target="#carouselGiros" data-bs-slide="prev">
					<span class="carousel-control-prev-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Previous</span>
				</button>
				<button class="carousel-control-next" type="button" data-bs-target="#carouselGiros" data-bs-slide="next">
					<span class="carousel-control-next-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Next</span>
				</button>
			</div>
      <!-- carrucel giros 2 -->
      <div id="carouselGiros2" class="carousel slide d-block d-sm-none d-md-none d-lg-none d-xl-none d-xxl-none" data-bs-ride="carousel">
				<div class="carousel-inner">
					<div class="carousel-item active">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2 mx-sm-5 mx-3">
								<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros text-left shadow">
											<i class="fal fa-utensils fa-3x"></i>
											<p class="card-title-giros">Restaurantes</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2 mx-sm-5 mx-3">
								<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros text-left shadow">
											<i class="fal fa-hammer fa-3x"></i>
											<p class="card-title-giros">Materiales para construcción</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2 mx-sm-5 mx-3">
								<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-giros text-left shadow">
											<i class="fal fa-shopping-cart fa-3x"></i>
											<p class="card-title-giros">Abarrotes</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2 mx-sm-5 mx-3">
								<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros text-left shadow">
											<i class="fal fa-tools fa-3x"></i>
											<p class="card-title-giros">Refaccionaria</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2 mx-sm-5 mx-3">
								<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros text-left shadow">
											<i class="fal fa-toolbox fa-3x"></i>
											<p class="card-title-giros">Ferreterías, eléctricas y electrónicas</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2 mx-sm-5 mx-3">
								<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3 mx-3">
									<div class="row justify-content-center">
										<div class="card-giros text-left shadow">
											<i class="fal fa-meat fa-3x"></i>
											<p class="card-title-giros">Carnicerías y pollerías</p>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<button class="carousel-control-prev" type="button" data-bs-target="#carouselGiros2" data-bs-slide="prev">
					<span class="carousel-control-prev-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Previous</span>
				</button>
				<button class="carousel-control-next" type="button" data-bs-target="#carouselGiros2" data-bs-slide="next">
					<span class="carousel-control-next-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Next</span>
				</button>
			</div>
		</div>
		';

		return $seccion;
	}

	function Clientes(){
		$seccion = '';
		$seccion = '
		<div id="sClientes" class="anchor-clients"></div>
		<div id="" class="pt-pb-1 ">
			<div class="text-center">
				<h1 class="dark fw-bold">Clientes satisfechos</h1>
				<h3 class="xenio-subtitle ">Algunos de nuestros clientes que actualmente <strong class="word">disfrutan</strong> de nuestro servicio</h3>
			</div>
			<div id="carouselClientes" class="carousel slide d-none d-sm-block d-md-block d-lg-block d-xl-block d-xxl-block" data-bs-ride="carousel">
				<div class="carousel-inner">
					<div class="carousel-item active">
						<div class="container-fluid">
							<div class="row  pt-pb-2 justify-content-center">
								<div class="col-3  mx-3">
                  <div class="row justify-content-center">
                    <div class="card-clientes shadow text-center">
                      <div class="frontface px-5">
                        <p class="card-title-clientes">Sanguínea</p>
                        <img src="'.$this->Images(3).'" class="img-fluid mt-3  shadow rounded-circle"></img>
                        <p class="xenio-subtitle mt-3">Bar</p> 
                      </div>
                      <div class="backface px-5">
                        <p class="card-subtitle-clientes">"Testimonio..."</p>
                        <p class="card-subtitle2-clientes  mt-3"></p>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-clientes shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes">Passionaria</p>
												<img src="'.$this->Images(4).'" class="img-fluid mt-3  shadow rounded-circle"></img>
                        <p class="xenio-subtitle mt-3">Florería</p>	
                      </div>
											<div class="backface px-5 ">
												<p class="card-subtitle-clientes">"Testimonio..."</p>
												<p class="card-subtitle2-clientes  mt-3"></p>
											</div>
										</div>
									</div>
								</div>
								<div class="col-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-clientes shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes">Clínica Altaria</p>
												<img src="'.$this->Images(5).'" class="img-fluid mt-3  shadow rounded-circle"></img>
                        <p class="xenio-subtitle mt-3">Clínica y laboratorio</p>
                      </div>
											<div class="backface px-5">
												<p class="card-subtitle-clientes">"Testimonio..."</p>
												<p class="card-subtitle2-clientes  mt-3"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
          <!-- next carrusel items -->
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row  pt-pb-2 justify-content-center">
              <!-- first card -->
								<div class="col-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-clientes shadow text-center">
											<div class="frontface px-5 px-5">
												<p class="card-title-clientes">Punto Tuxtleco</p>
												<img src="'.$this->Images(6).'" class="img-fluid mt-3  shadow rounded-circle"></img>
                        <p class="xenio-subtitle mt-3">Productos regionales</p>
											</div>
											<div class="backface px-5">
												<p class="card-subtitle-clientes">"Testimonio..."</p>
												<p class="card-subtitle2-clientes  mt-3"></p>
											</div>
										</div>
									</div>
								</div>
                <!-- second card -->
								<div class="col-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-clientes shadow text-center">
											<div class="frontface px-5 px-5">
												<p class="card-title-clientes">La Litrería</p>
												<img src="'.$this->Images(7).'" class="img-fluid mt-3  shadow rounded-circle"></img>
                        <p class="xenio-subtitle mt-3">Bar</p>
                      </div>
											<div class="backface px-5">
												<p class="card-subtitle-clientes">"Testimonio..."</p>
												<p class="card-subtitle2-clientes  mt-3"></p>
											</div>
										</div>
									</div>
								</div>
                <!-- third card -->
								<div class="col-3  mx-3">
									<div class="row justify-content-center">
										<div class="card-clientes shadow text-center">
											<div class="frontface px-5 ">
												<p class="card-title-clientes">Go Merca</p>
												<img src="'.$this->Images(8).'" class="img-fluid mt-3  shadow rounded-circle"></img>
                        <p class="xenio-subtitle mt-3">Agencia de publicidad</p>
                      </div>
											<div class="backface px-5">
												<p class="card-subtitle-clientes">"Testimonio..."</p>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
        <!--btns left & right-->
				<button class="carousel-control-prev" type="button" data-bs-target="#carouselClientes" data-bs-slide="prev">
					<span class="carousel-control-prev-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Previous</span>
				</button>
				<button class="carousel-control-next" type="button" data-bs-target="#carouselClientes" data-bs-slide="next">
					<span class="carousel-control-next-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Next</span>
				</button>
			</div>
      <!-- carrucel 2 -->
      <div id="carouselClientes2" class="carousel slide d-block d-sm-none d-md-none d-lg-none d-xl-none d-xxl-none" data-bs-ride="carousel">
				<div class="carousel-inner">
					<div class="carousel-item active">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2">
								<div class="col-10 ">
									<div class="row justify-content-center">
										<div class="card-clientes2 shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes lh-1">Sanguínea</p>
												<img src="'.$this->Images(3).'" class="img-fluid mt-3  shadow rounded-circle"/>
                        <p class="xenio-subtitle mt-3">Bar</p>	
											</div>
											<div class="backface px-3">
												<h6 class="xenio-subtitle">"Testimonio..."</h6>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2">
								<div class="col-10 ">
									<div class="row justify-content-center">
										<div class="card-clientes2 shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes lh-1">Passionaria</p>
												<img src="'.$this->Images(4).'" class="img-fluid mt-3  shadow rounded-circle"/>
                        <p class="xenio-subtitle mt-3">Florería</p>
											</div>
											<div class="backface px-3">
												<h6 class="xenio-subtitle">"Testimonio..."</h6>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2">
								<div class="col-10 ">
									<div class="row justify-content-center">
										<div class="card-clientes2 shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes lh-1">Clínica Altaria</p>
												<img src="'.$this->Images(5).'" class="img-fluid mt-3  shadow rounded-circle"/>
                        <p class="xenio-subtitle mt-3">Clínica y laboratorio</p>
											</div>
											<div class="backface px-3">
												<h6 class="xenio-subtitle">"Testimonio..."</h6>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2">
								<div class="col-10 ">
									<div class="row justify-content-center">
										<div class="card-clientes2 shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes lh-1">Punto Tuxtleco</p>
												<img src="'.$this->Images(6).'" class="img-fluid mt-3  shadow rounded-circle"/>
                        <p class="xenio-subtitle mt-3">Productos regionales</p>
											</div>
											<div class="backface px-3">
												<h6 class="xenio-subtitle">"Testimonio..."</h6>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2">
								<div class="col-10 ">
									<div class="row justify-content-center">
										<div class="card-clientes2 shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes lh-1">La Litrería</p>
												<img src="'.$this->Images(7).'" class="img-fluid mt-3  shadow rounded-circle"/>
                        <p class="xenio-subtitle mt-3">Bar</p>
											</div>
											<div class="backface px-3">
												<h6 class="xenio-subtitle">"Testimonio..."</h6>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="carousel-item">
						<div class="container-fluid">
							<div class="row justify-content-center pt-pb-2">
								<div class="col-10 ">
									<div class="row justify-content-center">
										<div class="card-clientes2 shadow text-center">
											<div class="frontface px-5">
												<p class="card-title-clientes lh-1">Go Merca</p>
												<img src="'.$this->Images(8).'" class="img-fluid mt-3  shadow rounded-circle"/>
                        <p class="xenio-subtitle mt-3">Agencia de publicidad</p>
											</div>
											<div class="backface px-3">
												<h6 class="xenio-subtitle"></h6>
												<p class="card-subtitle2-clientes"></p>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<button class="carousel-control-prev" type="button" data-bs-target="#carouselClientes2" data-bs-slide="prev">
					<span class="carousel-control-prev-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Previous</span>
				</button>
				<button class="carousel-control-next" type="button" data-bs-target="#carouselClientes2" data-bs-slide="next">
					<span class="carousel-control-next-icon" aria-hidden="true"></span>
					<span class="visually-hidden">Next</span>
				</button>
			</div>
		</div>
		';

		return $seccion;
	}
	function clausulas(){
    $seccion='';
    $seccion='
    <!--inicio clausulas planes-->
		<div class="row justify-content-center xenio-bg  py-3 px-xs-0 px-sm-5 px-md-3 px-lg-5 px-xl-5 px-xxl-5  txt-clausulas">
		
			<p><sup>1</sup> Las ventas mensuales especificadas dentro del plan están incluidas en el pago anual realizado y se asignan al inicio de cada mes durante el periodo del plan anual contratado, si requiere de una cantidad mayor mensual a la especificada deberá solicitarla con su ejecutivo.</p>
			<p><sup>2</sup> Las facturas electrónicas (timbres SAT) especificadas dentro del plan están incluidas en el pago anual realizado y se asignan por única ocasión al inicio de la contratación del plan anual, al consumirse las facturas electrónicas (timbres SAT) incluidas deberá solicitar uno de nuestros paquetes de facturas electrónicas (timbres SAT) con su ejecutivo</p>
			<p><sup>3</sup> Las horas de capacitación especificadas dentro del plan están incluidas en el pago anual realizado y se imparten por única ocasión al momento del arranque de la plataforma, si requiere de una cantidad mayor a la especificada deberá solicitarla con su ejecutivo</p>    
		
		</div>';
    return $seccion;
  }
	function footer(){
    /*global $firmaEmpresa;
    $codigoDePais=$footeropciones['EMPCODIGODEPAISWA'];
    $codigoDeArea=$footeropciones['EMPCODIGODEAREAWA'];
    $mensaje= urlencode($footeropciones['EMPMENSAJEWA']);
    $numeroWhatsapp=$footeropciones['EMPNUMEROWHATSAPP'];
    
    $urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
    $botonWhatsApp=is_null($footeropciones['EMPNUMEROWHATSAPP'])?'':'<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fa fa-whatsapp whatsapp-icon"></i></a>';*/

    $codigoDePais="52";
    $codigoDeArea="1";
    $mensaje="¡Hola! Me interesa usar tu sistema en mi negocio, llámame";
    $numeroWhatsapp="9616105465";
    
    $urlWhatsApp='https://wa.me/'.$codigoDePais.$codigoDeArea.$numeroWhatsapp.'?text='.$mensaje;
    $botonWhatsApp='<a href="'.$urlWhatsApp.'" class="whatsapp" target="_blank"> <i class="fab fa-whatsapp whatsapp-icon"></i></a>';
    /*fin boton de whatsapp*/

		$seccion = '';
		$seccion = '
    '.$botonWhatsApp.'
		<footer>
			<div class="container-fluid bg-footer">
        <hr class="hr-footer">
				<div class="row justify-content-center pt-pb-2 mx-3 ">
					<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Dirección</h3>
							<div class="linea"></div>
							<h5 class="footer-texto">18 poniente sur 1667 col. El Zoque Tuxtla Gutiérrez, Chiapas México C.P. 29067.</h5>
						</div>
					</div>
					<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Menú</h3>
							<div class="linea"></div>
							<h5 class="footer-texto"><a href="https://xenioerp.xenio.mx/">ERP</a></h5>
							<h5 class="footer-texto"><a href="https://puntoventa.xenio.mx/">Punto de venta</a></h5>
							<h5 class="footer-texto"><a href="https://tienda.xenio.mx/">Tienda en línea</a></h5>
							<h5 class="footer-texto"><a href="https://menudigital.xenio.mx/">Menú digital</a></h5>
							<h5 class="footer-texto"><a href="https://paginasweb.xenio.mx/">Página web</a></h5>
						</div>
					</div>
					<div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Redes Sociales</h3>
							<div class="linea"></div>
							<h5 class="footer-texto"><a href="https://www.facebook.com/xenioerp/"><i class="fab fa-facebook mr-3"></i> Facebook</a></h5>
							<h5 class="footer-texto"><a href="https://www.youtube.com/channel/UCnvwlHyOlUrCiigMR4RIHCA"><i class="fab fa-youtube mr-3"></i> Youtube</a></h5>
							<h5 class="footer-texto"><a href="https://www.instagram.com/xeniomx/"><i class="fab fa-instagram mr-3"></i> Instagram</a></h5>
						</div>
					</div>
          <div class="col-12 col-sm-12 col-md-3 col-lg-3 col-xl-3 col-xxl-3">
						<div class="text-left">
							<h3 class="footer-title">Contacto</h3>
							<div class="linea"></div>
							<h5 class="footer-texto"><a href="mailto:xenioerp@gmail.com"><i class="fas fa-envelope mr-3"></i>xenioerp@gmail.com</a></h5>
							<h5 class="footer-texto"><a href="tel:+529999036537"><i class="fas fa-phone-alt mr-3"></i>+529999036537</a></h5>
							<h5 class="footer-texto"><a href="tel:+529616105465"><i class="fas fa-phone-alt mr-3"></i>+529616105465</a></h5>
						</div>
					</div>
				</div>
        <hr class="hr-footer">
        <div class="row justify-content-center pt-pb-medio mx-3 ">
          <div class="col-12 col-sm-12 col-md-12 col-lg-12 col-xl-12 col-xxl-12">
            <div class="text-center subfooter">
              <p class="footer-texto"><a href="https://xenio.mx/erpappV2/files/Politicas/Politicas-XENIO.pdf" target="_blank">Políticas de privacidad</a> | <a href="https://xenio.mx/erpappV2/files/Politicas/Terminos-XENIO.pdf" target="_blank">Términos y condiciones</a> | Copyright 2021 Xenio</p>
            </div>
          </div>
        </div>
			</div>
		</footer> 
		';

		return $seccion;
	}

	function facebookPlugin($seccionArt){
		$secciones = '';
		$secciones = '
		<script type="text/javascript">
			var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();
			(function(){
				var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];
				s1.async=true;
				s1.src="https://embed.tawk.to/5de7fa42d96992700fcac4ac/default";
				s1.charset="UTF-8";
				s1.setAttribute("crossorigin","*");
				s0.parentNode.insertBefore(s1,s0);
		})();
		</script>';
		return $secciones;
	}

	
	
}
?>