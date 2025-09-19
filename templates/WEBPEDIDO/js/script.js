$(document).ready(function () {
	getTextoSelect();
});

function getTextoSelect(){
	var ESTADO = $('#ESTADO option:selected').html();
	$('#NOMBREESTADO').val(ESTADO);
	var MUNICIPIO = $('#MUNICIPIO option:selected').html();
	$('#NOMBREMUNICIPIO').val(MUNICIPIO);
	var COLONIA = $('#COLONIA option:selected').html();
	$('#NOMBRECOLONIA').val(COLONIA);


}

// click
$(".click2").on("click", function () {
	$( "#continue_button" ).click();
});
$(".click3").on("click", function () {
	$( "#continue_pago" ).click();
});

// change
$("#TIPOENTREGA").on("change", function () {
	var valorDato = $('#TIPOENTREGA').val();
	// cambioselect(valorDato);
});

$("#ESTADO").on("change", function () {
	var texto = $('#ESTADO option:selected').text();
	$('#NOMBREESTADO').val(texto);
});

$("#MUNICIPIO").on("change", function () {
	var texto = $('#MUNICIPIO option:selected').text();
	$('#NOMBREMUNICIPIO').val(texto);
});


$("#COLONIA").on("change", function () {
	var texto = $('#COLONIA option:selected').text();
	$('#NOMBRECOLONIA').val(texto);
});

function getColoniaUpdateCP(){
	var COLONIA = $('#COLONIA option:selected').html();
	$('#NOMBRECOLONIA').val(COLONIA);
}

// inicializacion de selec buscador
	// $(document).ready(function() {
	// 	$('.select_buscador ').select2({
	// 		theme: 'bootstrap4',
	// 	});
	// });



//DESHABILITADO
function cambioselect(valorDato){
	switch(valorDato){
		case '0':
			$( ".inputDomicilio" ).removeAttr( "required" );
			$( ".inputDomicilio" ).removeAttr( "aria-required" );
			$( ".inputDomicilio" ).prop("disabled", true);
			$( ".formDomicilio" ).addClass( "toggle_hidden" );
			$( "#formPhone" ).addClass( "toggle_hidden" );
			$( "#formEmp" ).addClass( "toggle_hidden" );
			break;

		case '2':
			$(".inputDomicilio").prop("aria-required", true);
			$(".inputDomicilio").prop("required", true);
			$( ".inputDomicilio" ).removeAttr( "disabled" );
			$( "#formPhone" ).removeClass( "toggle_hidden" );
			$( ".formDomicilio" ).removeClass( "toggle_hidden" );
			$( "#formEmp" ).addClass( "toggle_hidden" );
			break;

		case '3':
			$( ".inputDomicilio" ).removeAttr( "required" );
			$( ".inputDomicilio" ).removeAttr( "aria-required" );
			$( ".inputDomicilio" ).prop("disabled", true);
			$( "#formPhone" ).removeClass( "toggle_hidden" );
			$( "#formEmp" ).removeClass( "toggle_hidden" );
			$( ".formDomicilio" ).addClass( "toggle_hidden" );
			break;

		default:
			$( ".inputDomicilio" ).removeAttr( "required" );
			$( ".inputDomicilio" ).removeAttr( "aria-required" );
			$( ".inputDomicilio" ).prop("disabled", true);
			$( ".formDomicilio" ).addClass( "toggle_hidden" );
			$( "#formPhone" ).addClass( "toggle_hidden" );
			$( "#formEmp" ).addClass( "toggle_hidden" );
			break;
	}

}

function llenarDatosInfoContacto(datosusuario){
	// if (tipoentrega == 2 ) {
	 	var ESTADOSELEC = datosusuario.IDESTADO;
		var MUNICIPIO = datosusuario.IDMUNICIPIO;
		var COLONIA = datosusuario.IDCOLONIA;
		var CPOSTAL = datosusuario.DOMCODIGOPOSTAL;
		var NUEVO = 0;
		var identificador = 'ESTADO';
		getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIO, COLONIA, CPOSTAL);
		var identificador = 'MUNICIPIO';
		getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIO, COLONIA, CPOSTAL);
		var identificador = 'COLONIA';
		getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIO, COLONIA, CPOSTAL);


		$('#CORREOUSUARIO').val(datosusuario.USUCORREO);
		$('#NOMBRE').val(datosusuario.USUNOMBRE);
		$('#APELLIDOP').val(datosusuario.USUPATERNO);
		$('#APELLIDOM').val(datosusuario.USUMATERNO);
		// $("#TIPOENTREGA option[value="+ tipoentrega +"]").attr("selected",true);
		// cambioselect(tipoentrega);
		$('#CODIGOPOSTAL').val(datosusuario.DOMCODIGOPOSTAL);

		$('#ESTADO').val(datosusuario.IDESTADO);
		$("#ESTADO option[value="+ datosusuario.IDESTADO +"]").attr("selected",true);
		ESTADO = $('#ESTADO option:selected').html();
		$('#NOMBREESTADO').val(ESTADO);
		$('#MUNICIPIO').val(datosusuario.IDMUNICIPIO);
		// $("#MUNICIPIO option[value="+ datosusuario.IDMUNICIPIO +"]").attr("selected",true);
		$('#COLONIA').val(datosusuario.IDCOLONIA);
		// $("#COLONIA option[value="+ datosusuario.IDCOLONIA +"]").attr("selected",true);


		$('#CALLE').val(datosusuario.DOMCALLEPRINCIPAL);
		$('#NUMEROEXT').val(datosusuario.DOMNUMEROEXTERIOR);
		$('#NUMEROINT').val(datosusuario.DOMNUMEROINTERIOR);
		$('#REFERENCIA').val(datosusuario.DOMREFERENCIA);
		$('#TELEFONO').val(datosusuario.DOMCELULAR);



		
		
	// } else if (tipoentrega == 3) {
	// 	$("#TIPOENTREGA option[value="+ tipoentrega +"]").attr("selected",true);
	// 	cambioselect(tipoentrega);
	// }
	
	// $('.select_buscador ').select2({
	// 		theme: 'bootstrap4',
	// 	});
	// 	
		// getTextoSelect();
		
	
}

$('.input-number').on('input', function () { 
	this.value = this.value.replace(/[^0-9]/g,'');
});

$(document).ready(function(){
// mostrar mensaje de formas de pago
if ($("input").hasClass('payment_class')){
    if( $("input[name='FORMAPAGO']:radio").is(':checked')) {  
    	var cadena = $('input:radio[name=FORMAPAGO]:checked').attr("id");
		var getId = cadena.substr(8,cadena.length);
    	$('#payment-gateway-subfields-'+getId).removeClass("hidden");
	}  
}

});
			