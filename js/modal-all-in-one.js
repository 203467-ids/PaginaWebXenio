/**
 * XENIO MODALES - ALL IN ONE
 * Incluye CSS, JS de limpieza y bundle React en un solo archivo
 * Versión: 2.0 - Julio 2025
 */

// ==================== CSS INTEGRADO ====================
(function() {
    const css = `
/* MODAL PERIODOS EFFECTS - INTEGRADO */
.modal-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%) !important;
    color: white !important;
    border-bottom: none !important;
    border-radius: 15px 15px 0 0 !important;
    padding: 20px 30px !important;
    position: relative !important;
    overflow: hidden !important;
}

.modal-header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    opacity: 0.9;
    z-index: 1;
}

.modal-header * {
    position: relative !important;
    z-index: 2 !important;
    color: white !important;
}

.modal-header .modal-title {
    color: white !important;
    font-weight: 600 !important;
    font-size: 1.4rem !important;
    text-shadow: 0 2px 4px rgba(0,0,0,0.3) !important;
}
/* Icono X personalizado */
.modal-header .btn-close::after {
    content: '×';
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    font-size: 1.8rem !important;
    font-weight: bold !important;
    color: #ff0000  !important;
    line-height: 1 !important;
}
.modal-header .btn-close {
    background: rgba(255,255,255,0.2) !important;
    border: 1px solid rgba(255,255,255,0.3) !important;
    border-radius: 50% !important;
    width: 35px !important;
    height: 35px !important;
    opacity: 1 !important;
    filter: brightness(0) invert(1) !important;
    transition: all 0.3s ease !important;
}

.modal-header .btn-close:hover {
    background: rgba(255, 255, 255, 0.3) !important;
    transform: scale(1.1) !important;
}

/* MODAL BODY Y FOOTER */
.modal-body {
    padding: 30px !important;
    background: linear-gradient(180deg, #ffffff 0%, #f8f9ff 100%) !important;
}

.modal-footer {
    background: #f8f9ff !important;
    border-top: 1px solid #e1e5f2 !important;
    border-radius: 0 0 15px 15px !important;
    padding: 20px 30px !important;
}

/* CARDS DE PLANES */
.plan-card {
    background: white !important;
    border: 2px solid #e1e5f2 !important;
    border-radius: 15px !important;
    padding: 25px !important;
    margin: 15px 0 !important;
    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1) !important;
    cursor: pointer !important;
    position: relative !important;
    overflow: hidden !important;
}

.plan-card::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
    transition: left 0.6s ease !important;
}

.plan-card:hover::before {
    left: 100%;
}

.plan-card:hover {
    transform: translateY(-8px) !important;
    box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4) !important;
    border-color: #667eea !important;
}

.plan-card.selected {
    border-color: #667eea !important;
    background: linear-gradient(135deg, #667eea05 0%, #764ba205 100%) !important;
    transform: scale(1.02) !important;
    box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3) !important;
}

/* INPUTS FUNCIONALES */
.modal input,
.modal textarea,
.modal select {
    pointer-events: auto !important;
    user-select: auto !important;
    -webkit-user-select: auto !important;
    -moz-user-select: auto !important;
    position: relative !important;
    z-index: 1003 !important;
    background: white !important;
    border: 2px solid #e1e5f2 !important;
    border-radius: 8px !important;
    padding: 12px 15px !important;
    font-size: 16px !important;
    transition: all 0.3s ease !important;
}

.modal input:focus,
.modal textarea:focus,
.modal select:focus {
    border-color: #667eea !important;
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1) !important;
    outline: none !important;
}

/* BOTONES */
.modal .btn-primary {
    background: linear-gradient(45deg, #667eea, #764ba2) !important;
    border: none !important;
    border-radius: 10px !important;
    padding: 12px 30px !important;
    font-weight: 600 !important;
    transition: all 0.3s ease !important;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4) !important;
}

.modal .btn-primary:hover {
    transform: translateY(-2px) !important;
    box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6) !important;
}

.modal .btn-secondary {
    background: #6c757d !important;
    border: none !important;
    border-radius: 10px !important;
    padding: 12px 25px !important;
    transition: all 0.3s ease !important;
}

.modal .btn-secondary:hover {
    background: #5a6268 !important;
    transform: translateY(-1px) !important;
}

/* ANIMACIONES */
.modal.fade .modal-dialog {
    transition: transform 0.4s cubic-bezier(0.4, 0, 0.2, 1) !important;
}

.modal-dialog {
    border-radius: 15px !important;
    overflow: hidden !important;
    box-shadow: 0 20px 60px rgba(0,0,0,0.3) !important;
}

.modal-content {
    border: none !important;
    border-radius: 15px !important;
    overflow: hidden !important;
}

/* FORZAR FUNCIONALIDAD DE INPUTS */
input[style*="pointer-events"],
textarea[style*="pointer-events"],
select[style*="pointer-events"] {
    pointer-events: auto !important;
}

input[style*="user-select"],
textarea[style*="user-select"],
select[style*="user-select"] {
    user-select: auto !important;
    -webkit-user-select: auto !important;
}

/* RESPONSIVE */
@media (max-width: 768px) {
    .modal-header {
        padding: 15px 20px !important;
    }
    
    .modal-body {
        padding: 20px !important;
    }
    
    .modal-footer {
        padding: 15px 20px !important;
    }
    
    .plan-card {
        padding: 20px !important;
        margin: 10px 0 !important;
    }
}
`;

    // Inyectar CSS
    const style = document.createElement('style');
    style.textContent = css;
    document.head.appendChild(style);
    console.log('✅ CSS de modales inyectado');
})();

