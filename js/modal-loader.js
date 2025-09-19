/**
 * Loader y listeners para todos los modales del bundle Xenio
 */

const loadModalBundle = () => {
    return new Promise((resolve, reject) => {
        const script = document.createElement('script');
        script.src = 'https://dqlh9a3yxa.execute-api.us-east-1.amazonaws.com/dev/api/modal-pago';
        script.onload = resolve;
        script.onerror = reject;
        document.head.appendChild(script);
    });
};

window.addEventListener('DOMContentLoaded', async () => {
    try {
        console.log('🟢 Cargando bundle...');
        await loadModalBundle();

        setTimeout(() => {
            console.log('✅ Bundle cargado');
            console.log('- ModalPeriodos:', typeof window.ModalPeriodos?.show);
            console.log('- ModalPago:', typeof window.ModalPago?.show);
            console.log('- ModalReferencia:', typeof window.ModalReferencia?.show);
            console.log('- ModalVerificacionCliente:', typeof window.ModalVerificacionCliente?.show);
            console.log('- ModalLogin:', typeof window.ModalLogin?.show);

            // Botón principal para comprar (abre ModalVerificacionCliente primero)
            document.querySelectorAll('.btn-compra').forEach(btn => {
                btn.addEventListener('click', () => {
                    try {
                        const plan = JSON.parse(btn.getAttribute('data-plan'));
                        console.log('🚀 Click detectado, abriendo ModalVerificacionCliente...');
                        window.ModalVerificacionCliente.show(plan);
                    } catch (err) {
                        console.error('❌ Error:', err);
                    }
                });
            });

            console.log(`✅ ${document.querySelectorAll('.btn-compra').length} listeners configurados`);
        }, 1000);

    } catch (error) {
        console.error('❌ Error al cargar bundle:', error);
    }
});