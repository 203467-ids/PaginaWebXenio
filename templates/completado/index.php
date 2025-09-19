<?php
$nombre = isset($_GET['nombre']) ? htmlspecialchars($_GET['nombre']) : 'Cliente XXXX';
$monto = isset($_GET['monto']) ? number_format(floatval($_GET['monto']), 2) : '0.00';
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Pago Completado</title>
    <link rel="stylesheet" href="/component/bootstrap/bootstrap.min.css">
    <link rel="stylesheet" href="/css/master.css">
    <link rel="stylesheet" href="/component/icons/fontawesome/css/all.min.css">
</head>
<body style="background: linear-gradient(135deg, #e0e7ff 0%, #f8fafc 100%);">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        
        .completado-container {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            width: 100%;
        }
        
        .completado-card {
            border: 3.5px solid #0dcaf0;
            border-radius: 2rem;
            background: #fff;
            box-shadow: 0 20px 60px 0 rgba(31, 38, 135, 0.25);
            margin: 0 auto;
            width: 100%;
            max-width: 500px;
            text-align: center;
            overflow: hidden;
        }
        
        .card-content {
            padding: 3rem 2.5rem;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
        }
        
        .completado-logo {
            max-width: 220px;
            width: 100%;
            height: auto;
            margin: 0 auto 2rem auto;
            display: block;
        }
        
        .completado-icon {
            font-size: 5rem;
            color: #198754;
            animation: pop 0.8s cubic-bezier(.68,-0.55,.27,1.55);
            text-shadow: 0 4px 20px rgba(25, 135, 84, 0.3);
            margin-bottom: 1.5rem;
            display: block;
        }
        
        @keyframes pop {
            0% { transform: scale(0.2); opacity: 0; }
            80% { transform: scale(1.15); opacity: 1; }
            100% { transform: scale(1); }
        }
        
        .completado-titulo {
            font-size: 2.8rem;
            font-weight: 900;
            letter-spacing: 1px;
            color: #198754;
            margin-bottom: 1rem;
            text-shadow: 0 2px 15px rgba(25, 135, 84, 0.2);
            text-align: center;
        }
        
        .completado-sub {
            font-size: 1.4rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 2rem;
            text-align: center;
            line-height: 1.4;
        }
        
        .badge-success {
            background: linear-gradient(135deg, #198754, #20c997) !important;
            font-size: 1.1rem;
            padding: 0.75rem 2rem;
            border-radius: 2rem;
            margin-bottom: 2rem;
            display: inline-block;
            box-shadow: 0 4px 15px rgba(25, 135, 84, 0.3);
        }
        
        .completado-resumen {
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            border-radius: 1.5rem;
            padding: 2rem 1.5rem;
            margin-bottom: 2rem;
            border: 2px solid #dee2e6;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            width: 100%;
        }
        
        .resumen-item {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1rem;
            font-size: 1.2rem;
        }
        
        .resumen-item:last-child {
            margin-bottom: 0;
        }
        
        .resumen-icon {
            font-size: 1.5rem;
            margin-right: 0.75rem;
            width: 2rem;
            text-align: center;
        }
        
        .email-section {
            margin-bottom: 2.5rem;
            text-align: center;
        }
        
        .email-icon {
            font-size: 2rem;
            color: #0dcaf0;
            margin-bottom: 1rem;
            display: block;
        }
        
        .email-text {
            font-size: 1.1rem;
            color: #666;
            line-height: 1.5;
            margin: 0;
        }
        
        .completado-btn {
            background: linear-gradient(135deg, #0dcaf0, #0bb5d6) !important;
            border: none;
            font-size: 1.6rem;
            font-weight: 800;
            border-radius: 3rem;
            padding: 1.2rem 3rem;
            letter-spacing: 1px;
            box-shadow: 0 6px 20px rgba(13, 202, 240, 0.4);
            transition: all 0.3s ease;
            width: 100%;
            text-decoration: none;
            color: white !important;
            display: inline-block;
            text-align: center;
        }
        
        .completado-btn:hover {
            background: linear-gradient(135deg, #0bb5d6, #0aa1c2) !important;
            box-shadow: 0 8px 30px rgba(13, 202, 240, 0.6);
            transform: translateY(-3px) scale(1.02);
        }
        
        .card-footer-custom {
            background: #f8f9fa;
            padding: 1.5rem;
            border-top: 1px solid #dee2e6;
            text-align: center;
        }
        
        .footer-text {
            font-size: 0.95rem;
            color: #6c757d;
            margin: 0;
        }
        
        .footer-link {
            color: #0dcaf0;
            text-decoration: none;
            font-weight: 600;
        }
        
        .footer-link:hover {
            color: #0bb5d6;
            text-decoration: underline;
        }
        
        @media (max-width: 576px) {
            .card-content {
                padding: 2rem 1.5rem;
            }
            
            .completado-titulo {
                font-size: 2.2rem;
            }
            
            .completado-sub {
                font-size: 1.2rem;
            }
            
            .completado-btn {
                font-size: 1.4rem;
                padding: 1rem 2rem;
            }
        }
    </style>
    <div class="completado-container">
        <div class="completado-card">
            <div class="card-content">
                <img src="../../files/image/imagesmodal/logo-xenio.png" alt="Logo Xenio" class="completado-logo" />
                
                <i class="fas fa-check-circle completado-icon"></i>
                
                <div class="completado-titulo">¡Pago Completado!</div>
                <div class="completado-sub">¡Gracias por tu confianza, <span style="color: #0dcaf0; font-weight: 700;"><?php echo $nombre; ?></span>!</div>
                
                <span class="badge badge-success">Transacción exitosa</span>
                
                <div class="completado-resumen">
                    <div class="resumen-item">
                        <i class="fas fa-user-circle resumen-icon" style="color: #0dcaf0;"></i>
                        <span style="font-weight: 700; color: #0dcaf0;"><?php echo $nombre; ?></span>
                    </div>
                    <div class="resumen-item">
                        <i class="fas fa-dollar-sign resumen-icon" style="color: #198754;"></i>
                        <span style="font-weight: 700; color: #198754; font-size: 1.4rem;">$<?php echo $monto; ?></span>
                    </div>
                    <div class="resumen-item">
                        <i class="fas fa-calendar-day resumen-icon" style="color: #6c757d;"></i>
                        <span style="font-weight: 600; color: #6c757d;">Fecha: <?php echo date('d/m/Y H:i'); ?></span>
                    </div>
                </div>
                
                <div class="email-section">
                    <i class="fas fa-envelope email-icon"></i>
                    <p class="email-text">En breve recibirás un correo electrónico con la confirmación y detalles de tu compra.</p>
                </div>
                
                <a href="http://web.xenioerp.localhost/wdv2/" class="completado-btn">
                    <i class="fas fa-home" style="margin-right: 0.5rem;"></i>Volver a inicio
                </a>
            </div>
            
            <div class="card-footer-custom">
                <p class="footer-text">¿Tienes dudas? Escríbenos a <a href="mailto:soporte@xenio.mx" class="footer-link">soporte@xenio.mx</a></p>
            </div>
        </div>
    </div>
</body>
</html>
