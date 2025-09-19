

function ejecutaAjax(ident, pData, pFuncionResult){
    /*ejecuta envío ajax y devuelve un resultado*/
    var rutaAjax=webloc+'/wajax/ajaxpage.php';

    $.ajax({
        type: "POST",
        url: rutaAjax,
        data: pData,
        beforeSend: function(){

        },
        success: function(response) {

            pFuncionResult(ident, true, response);
        },
        error:function(){
            pFuncionResult(ident, false, "Error al cargar los datos");
        }
    });
}


function showMsg(tipo, mensaje) {
    /*muestra mensaje de alerta*/
    switch (tipo) {
        //Error
        case 0:
            swal("Error", mensaje, "error");
            break;
        //Exito
        case 1:
            swal(mensaje, "Gracias por contactarnos", "success");
            break;
        //Informacion
        case 2:
            swal("Información", mensaje, "info");
            break;
    }
}
       
function reloadScript(pRutaScript){
     var head= document.getElementsByTagName('head')[0];
      var script= document.createElement('script');
      script.src= pRutaScript;
      head.appendChild(script);
}