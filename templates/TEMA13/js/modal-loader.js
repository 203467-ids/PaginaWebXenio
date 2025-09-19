// Modal Loader para TEMA13
console.log('🚀 Modal loader TEMA13 iniciado');

// Cargar el bundle del modal desde el endpoint
async function loadModalBundle() {
    try {
        const response = await fetch('https://dqlh9a3yxa.execute-api.us-east-1.amazonaws.com/dev/api/modal-pago');
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        
        const script = await response.text();
        
        // Crear y ejecutar el script
        const scriptElement = document.createElement('script');
        scriptElement.textContent = script;
        document.head.appendChild(scriptElement);
        
        console.log('✅ Bundle del modal cargado correctamente');
        return true;
    } catch (error) {
        console.error('❌ Error al cargar el bundle del modal:', error);
        return false;
    }
}

// Función para manejar clicks en botones de carrito
function handleCartButtonClick(event) {
    try {
        const button = event.target.closest('.btn-carrito, .btn-compra, .btn-xenio-cart');
        if (!button) return;
        
        const planData = button.getAttribute('data-plan');
        if (!planData) {
            console.error('❌ No se encontraron datos del plan');
            return;
        }
        
        const plan = JSON.parse(planData);
        console.log('📦 Plan seleccionado:', plan);
        
        // Verificar que el modal esté disponible
        if (typeof window.ModalPago !== 'undefined' && window.ModalPago.show) {
            window.ModalPago.show({ plan });
        } else {
            console.error('❌ Modal no disponible');
            alert('Error: El sistema de pago no está disponible. Por favor, recarga la página.');
        }
    } catch (error) {
        console.error('❌ Error al procesar click del botón:', error);
        alert('Error: No se pudo abrir el modal de pago.');
    }
}

// Inicializar cuando el DOM esté listo
document.addEventListener('DOMContentLoaded', async function() {
    console.log('🔄 Inicializando modal loader...');
    
    // Cargar el bundle del modal
    const bundleLoaded = await loadModalBundle();
    
    if (bundleLoaded) {
        // Agregar event listeners a los botones de carrito
        document.addEventListener('click', handleCartButtonClick);
        console.log('✅ Event listeners agregados a los botones de carrito');
    } else {
        console.error('❌ No se pudo cargar el bundle del modal');
    }
});

// Exportar funciones para uso global
window.TEMA13ModalLoader = {
    loadModalBundle,
    handleCartButtonClick
};
