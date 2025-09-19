<?php
// Simulación de variables necesarias para TEMA15
$template_ruta = "./";
$dtEmpresa = [
    'IDEMPRESA' => 1,
    'IDTEMATIPO' => 15,
    'EMPPAGETITULO' => 'Tienda Online - TEMA15',
    'EMPNOMBRE' => 'TechStore',
    'EMPTELEFONO' => '999-123-4567'
];
$idsucursalEmpresa = 1;

// Simular sesión para carrito
$_SISTEMA_SESION = 'PW';
$_SESSION[$_SISTEMA_SESION]['CART']['PRODUCTOS'] = [];
$_SESSION[$_SISTEMA_SESION]['CART']['TOTALES'] = [
    'SUBTOTAL' => 0,
    'IMPUESTO' => 0,
    'TOTAL' => 0
];

require_once('classes/class.bll.php');

$secciones = new Secciones();
$colorMenu = 'menu-purple';
$getAction = isset($_GET['act']) ? $_GET['act'] : '';
$productomd5 = isset($_GET['pd']) ? $_GET['pd'] : '';
$clasificacion = isset($_GET['cl']) ? $_GET['cl'] : '';
$busqueda = isset($_GET['sh']) ? $_GET['sh'] : '';

// Simular datos de banner
$banner_datos = [
    'EMPNOMBRE' => $dtEmpresa['EMPNOMBRE'],
    'EMPLOGOTIPO' => null
];

// Simular opciones de menú
$menuopciones = [
    ['IDCLASIFICACION' => 1, 'CLANOMBRE' => 'Networking'],
    ['IDCLASIFICACION' => 2, 'CLANOMBRE' => 'Seguridad'],
    ['IDCLASIFICACION' => 3, 'CLANOMBRE' => 'Audio/Video']
];

// Simular datos de footer
$varfooter = [
    'EMPNOMBRE' => $dtEmpresa['EMPNOMBRE'],
    'EMPTELEFONO' => $dtEmpresa['EMPTELEFONO'],
    'EMPEMAIL' => 'info@techstore.com',
    'EMPDIRECCION' => 'Av. Tecnología 123, Ciudad Tech'
];

?><!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $dtEmpresa['EMPPAGETITULO']; ?></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .demo-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            text-align: center;
        }
        .tech-theme {
            background: #f8f9fa;
        }
        .product-card {
            border: none;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .product-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body class="tech-theme">
    
    <div class="demo-header">
        <div class="container">
            <h1><i class="fas fa-microchip"></i> TEMA15 - Tienda Online Tecnológica</h1>
            <p class="mb-0">E-commerce especializado en productos de tecnología</p>
        </div>
    </div>

    <div class="container mt-4">
        <div class="row">
            <div class="col-12 mb-4">
                <div class="alert alert-info">
                    <h5><i class="fas fa-info-circle"></i> Características de TEMA15:</h5>
                    <ul class="mb-0">
                        <li><strong>Tienda en línea funcional</strong> - Sistema completo de e-commerce</li>
                        <li><strong>Carrito de compras</strong> - Gestión de productos y cantidades</li>
                        <li><strong>Catálogo de productos</strong> - Con filtros y búsqueda</li>
                        <li><strong>Tema tecnológico</strong> - Diseñado para productos tech</li>
                        <li><strong>Sistema de sesiones</strong> - Manejo de usuarios y pedidos</li>
                    </ul>
                </div>
            </div>
        </div>

        <!-- Simulación de productos tecnológicos -->
        <div class="row">
            <div class="col-12 mb-3">
                <h3>Catálogo de Productos</h3>
            </div>
            
            <div class="col-md-4 mb-4">
                <div class="card product-card">
                    <img src="<?php echo $secciones->defaultImagen(2); ?>" class="card-img-top" alt="Ubiquiti" style="height: 200px; object-fit: contain; padding: 20px;">
                    <div class="card-body">
                        <h5 class="card-title">Ubiquiti UniFi</h5>
                        <p class="card-text">Equipos de networking empresarial</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 text-primary">$299.99</span>
                            <button class="btn btn-primary btn-sm">
                                <i class="fas fa-shopping-cart"></i> Agregar
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4 mb-4">
                <div class="card product-card">
                    <img src="<?php echo $secciones->defaultImagen(3); ?>" class="card-img-top" alt="Cisco" style="height: 200px; object-fit: contain; padding: 20px;">
                    <div class="card-body">
                        <h5 class="card-title">Cisco Switch</h5>
                        <p class="card-text">Switches administrables profesionales</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 text-primary">$599.99</span>
                            <button class="btn btn-primary btn-sm">
                                <i class="fas fa-shopping-cart"></i> Agregar
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4 mb-4">
                <div class="card product-card">
                    <img src="<?php echo $secciones->defaultImagen(4); ?>" class="card-img-top" alt="Panasonic" style="height: 200px; object-fit: contain; padding: 20px;">
                    <div class="card-body">
                        <h5 class="card-title">Panasonic Camera</h5>
                        <p class="card-text">Cámaras de seguridad IP</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="h5 text-primary">$199.99</span>
                            <button class="btn btn-primary btn-sm">
                                <i class="fas fa-shopping-cart"></i> Agregar
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Diferencias con otros temas -->
        <div class="row mt-5">
            <div class="col-12">
                <div class="alert alert-warning">
                    <h5><i class="fas fa-exclamation-triangle"></i> Diferencias con TEMA10-14:</h5>
                    <div class="row">
                        <div class="col-md-6">
                            <h6>TEMA10-14 (Páginas de Planes):</h6>
                            <ul>
                                <li>Páginas informativas</li>
                                <li>Sección de planes de servicio</li>
                                <li>Botones de compra de planes</li>
                                <li>Información de precios anuales</li>
                                <li>Modal de pago para servicios</li>
                            </ul>
                        </div>
                        <div class="col-md-6">
                            <h6>TEMA15 (Tienda Online):</h6>
                            <ul>
                                <li>E-commerce funcional</li>
                                <li>Catálogo de productos físicos</li>
                                <li>Carrito de compras</li>
                                <li>Sistema de inventario</li>
                                <li>Checkout y pedidos</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Estado del sistema -->
        <div class="row mt-4">
            <div class="col-12">
                <div class="alert alert-secondary">
                    <h6><i class="fas fa-cog"></i> Estado del Sistema:</h6>
                    <p><strong>Nota:</strong> TEMA15 requiere configuración completa de base de datos, sistema de sesiones, 
                    gestión de productos y configuración de empresa para funcionar completamente. Este es un demo 
                    simplificado que muestra la estructura y diseño del tema.</p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
