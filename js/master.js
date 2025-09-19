/*Funciones*/
	function miLoadS(){
		$("#loader").addClass('loader');
	}
	function miLoadH(){
		$("#loader").removeClass('loader');
	}
	function reloadPage(){
		miLoadS();
		location.href = "/";
	}
	function reloadLocation(){
		miLoadS();
		location.reload();
	}
	function backPage(){ //opcional
		miLoadS();
		location.href = "login.php";
	}
	function jAlert(msj){
		$.alert({
			title: '¡Aviso!',
			content: msj,
			 buttons: {
				success: {
					text: 'Aceptar',
					action: function(){
					}
				}
			}
		});
	}
	function jConfirmacion(msj){
		$.alert({
			title: '¡Alerta!',
			content: msj,
			 buttons: {
				success: {
					text: 'Aceptar',
					action: function(){
					}
				}
			}
		});
	}
	function bAlert(msj){
		$("#mdalAlert").html("<div class='alert alert-dark alert-dismissable hiddenalertfadeout_info_1'> <button type='button' class='close' data-dismiss='alert' aria-hidden='true'>&times;</button>"+msj+"</div>"); window.setTimeout(function() {
			$(".hiddenalertfadeout_info_1").hide("slow");
		}, 5000);
	}
	function enviotabuladorcolonia(TABULADOR){
	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'TabuladorCostoEnvio',
				'TABULADOR' : TABULADOR
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					$('#enviocarrito').html(rstAjax.rstData.COSTOENVIO);
					$('#totalcarrito').html(rstAjax.rstData.TOTAL);
				}else{
					/*Error*/
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	}

	function getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIOSELEC, COLONIA, CPOSTAL, NUEVO = 0){

	 	switch(identificador){
	 		case 'ESTADO':
	 			var ESTADO = ESTADOSELEC;
	 			$('#ESTADO').val("");
				$('#ESTADO').empty()
	 		break
	 		case 'MUNICIPIO':
	 			var ESTADO = ESTADOSELEC;
	 			$('#MUNICIPIO').val("");
				$('#MUNICIPIO').empty()
				
	 			
	 		break
	 		case 'COLONIA':
	 			var ESTADO = ESTADOSELEC;
				var MUNICIPIO = MUNICIPIOSELEC;

				$('#COLONIA').val("");
				$('#COLONIA').empty()
	 		break
	 	}
	 	// miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'SELECDOMICILIOS',
				'IDENTIFICADOR' : identificador,
				'CPOSTAL' : CPOSTAL,
				'ESTADO' : ESTADO,
				'MUNICIPIO' : MUNICIPIO
			},
			beforeSend: function(){
				miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					var datos = rstAjax.rstData;

					if(identificador == 'ESTADO'){
						rstAjax.rstData.forEach(function(datos,index){
						 	$('#ESTADO').append('<option value="'+datos.IDESTADO+'">'+datos.NOMBREESTADO+'</option>');
						 	if (datos.IDESTADO == ESTADOSELEC) {
						 		// console.log(datos.NOMBREMUNICIPIO);
						 		$('#NOMBREESTADO').val(datos.NOMBREESTADO);
						 	}
							
						});
						if (NUEVO != 1) {
						 	$("#ESTADO option[value="+ ESTADOSELEC +"]").attr("selected",true);
						}
	 				}

					if(identificador == 'MUNICIPIO'){
						rstAjax.rstData.forEach(function(datos,index){
						 	$('#MUNICIPIO').append('<option value="'+datos.IDMUNICIPIO+'">'+datos.NOMBREMUNICIPIO+'</option>');
						 	if (datos.IDMUNICIPIO == MUNICIPIOSELEC) {
						 		// console.log(datos.NOMBREMUNICIPIO);
						 		$('#NOMBREMUNICIPIO').val(datos.NOMBREMUNICIPIO);
						 	}
							
						});
						if (NUEVO != 1) {
						 	$("#MUNICIPIO option[value="+ MUNICIPIOSELEC +"]").attr("selected",true);
						 }
	 				}
	 				if(identificador == 'COLONIA'){
	 					rstAjax.rstData.forEach(function(datos,index){
						 	$('#COLONIA').append('<option value="'+datos.IDCOLONIA+'">'+datos.COLONIA+'</option>');
						 	if (datos.IDCOLONIA == COLONIA) {
						 		// console.log(datos.COLONIA);
						 		$('#NOMBRECOLONIA').val(datos.COLONIA);
						 	}
						});
						if (NUEVO != 1) {
						 	$("#COLONIA option[value="+ COLONIA +"]").attr("selected",true);
						 }
						 getColoniaUpdateCP(); //funcion para optener el nombre de colonia y guardarlo util cuando select solo tiene un registro
	 				}
	 				// mostrarDatosSelect();

				}else{
					/*Error*/
					
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});


	}



	function setFiltroRangoPrecios(valueMin, valueMax) {
	    $.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'LoadRangoPrecios',
				'PRECIOMIN' : valueMin,
				'PRECIOMAX' : valueMax
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
					reloadLocation();
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				// miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});

	}

/*Eventos*/
	/*Change*/
	$(".form-control-file").change(function(){
		var flag=0;
		var file = this.value;
		var idxDot = file.lastIndexOf(".");
		var file_ext = file.substr(idxDot,file.length).toLowerCase();
		var extencion = this.getAttribute("accept");
		if(this.files.length){
			if(extencion!=null && extencion!=''){
				var extencion_array = this.getAttribute("accept").split(',');
				$(extencion_array).each(function(index,value){
					if(value.trim()==file_ext.trim()) flag=1;
		   		});
		   		if (flag==0){
		   			jAlert('Archivo invalido ('+extencion+')');
		   			this.value = '';
		   		}
			}
		}
	});

/*Paginas Web*/
	/*Variables*/
	 var jService = 'web.service.php';
	 

	
	 /*Funciones*/
	/*Inicio documento*/
	 $(document).ready(function() {
	 	
	 	if ( $('.select2-buscador').length ) {
	 		$('.select2-buscador').select2();
		}

	 });

	/*Funciones openpay*/
	 sucess_callbak_openpay = function(response) {
        var token_id = response.data.id;
        var device_id = $("#deviceIdHiddenFieldName").val();
        var valFormaPago = $('input:radio[name=FORMAPAGO]:checked').val();
	    $.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'token': token_id,
				'device': device_id,
				'FORMAPAGO' : valFormaPago,
				'CASE' : 'FinalizaPedido_OpenPay'
			},
			beforeSend: function(){
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.session==1){
					if(rstAjax.NUMMENSAJE==''){
						location.href = "/?act=ok";
						// $.alert({
						// 	title: '¡Aviso!',
						// 	content: rstAjax.MENSAJE,
						// 	 buttons: {
						// 		success: {
						// 			text: 'Aceptar',
						// 			action: function(){
						// 				miLoadS();
						// 				location.href = "/";
						// 			}
						// 		}
						// 	}
						// });
					}else{
						jAlert(rstAjax.MENSAJE,"¡Alerta!");
					}
				                    
				}else{
				    reloadPage();
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
			}
		});
       // $('#payment-form').submit();
	 };

     error_callbak_openpay = function(response) {
        var desc = response.data.description != undefined ? response.data.description : response.message;
        var error_code = response.data.error_code != undefined ? response.data.error_code : response.status;
        /*jAlert("ERROR [" + response.status + "] " + desc);
        miLoadH();*/
        cat_error_openpay(error_code,desc);
     };

     function cat_error_openpay(num_error,msj_error){
     	$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'NUMERROR' : num_error,
				'MSJERROR' : msj_error,
				'CASE' : 'ErrorOpenpay'
			},
			beforeSend: function(){
			},
			success: function(response) {
				var rstAjax = $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					jAlert("ERROR [" + num_error + "] " + rstAjax.rstData['msj_error']);
				}else{
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				jAlert(msgError);
			}
		});
     }
	 
	/*Eventos*/
	 /*Submit*/
	 $('.form-crear-cuenta-login').on( 'submit', function (event) {
	 	/*guarda mensaje*/
	 	event.stopPropagation();
        event.preventDefault();   

	 	miLoadS();

	 	var jForm=$(this);
	 	var jFormData=$(this).serialize();
		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: jFormData+"&CASE=CrearCuentaLogin",
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					$(jForm)[0].reset();
					$.alert({
						title: '¡Aviso!',
						content: rstAjax.MENSAJE,
						 buttons: {
							success: {
								text: 'Aceptar',
								action: function(){
									location.href = "/";
								}
							}
						}
					});
				}else{
					$.alert({
						title: '¡Aviso!',
						content: rstAjax.MENSAJE,
						 buttons: {
							success: {
								text: 'Aceptar',
								action: function(){
								}
							}
						}
					});
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				jAlert(msgError);
			}
		});
	 });


	 $('.form-login').on( 'submit', function (event) {
	 	/*guarda mensaje*/
	 	event.stopPropagation();
        event.preventDefault();   

	 	miLoadS();

	 	var jForm=$(this);
	 	var jFormData=$(this).serialize();
		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: jFormData+"&CASE=Login",
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					$(jForm)[0].reset();
					location.href = "/";
				}else{
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				jAlert(msgError);
			}
		});
	 });

	 $('.form-mensajes').on( 'submit', function (event) {
	 	/*guarda mensaje*/
	 	event.stopPropagation();
        event.preventDefault();   

	 	miLoadS();

	 	var jForm=$(this);
	 	var jFormData=$(this).serialize();
		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: jFormData+"&CASE=AddMensaje",
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					$(jForm)[0].reset();
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}else{
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				jAlert(msgError);
			}
		});
	 });

	$('.contact_info_prueba').on( 'submit', function (event) {
	 	event.stopPropagation();
        event.preventDefault(); 
        console.log('no pasa');
	});


	$('.contact_info').on( 'submit', function (event) {
	 	/*Guarda informacion de contacto*/
	 	event.stopPropagation();
        event.preventDefault();  
        var validar=$('.selectcolonias').val();   


	 	var jForm=$(this);
	 	var jFormData=$(this).serialize();
	 	if (validar > 0) {
	 		miLoadS();
			$.ajax({
				type: "POST",
				url: jUrlRoot+'ajax/'+jService,
				data: jFormData+"&CASE=INFOCONTACT",
				beforeSend: function(){
					// miLoadS();
				},
				success: function(response) {
					var rstAjax= $.parseJSON(response);
					miLoadH();
					if(rstAjax.NUMMENSAJE==''){
						/*Exito*/
						window.location="index.php?step=shipping_method";
					}else{
						/*Error*/
						jAlert(rstAjax.MENSAJE,"¡Alerta!");
					}	
				},
				error:function(msgError){
					miLoadH();
				}
			});
		}
	 });

	  $('.shipping_info').on( 'submit', function (event) {
	 	/*Guarda informacion de contacto*/
	 	event.stopPropagation();
        event.preventDefault();   

	 	miLoadS();

	 	var jForm=$(this);
	 	var jFormData=$(this).serialize();
		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: jFormData+"&CASE=INFOSHIPPING",
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				miLoadH();
				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					window.location="index.php?step=payment_method";
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
			},
			error:function(msgError){
				miLoadH();
			}
		});
	 });

     $('.finaliza_pedido').on( 'submit', function (event) {
  		event.stopPropagation();
    	event.preventDefault(); 
	 	miLoadS();
	 	// Obtener si tiene algun servicio de pago
	 	var valFormaPago = $('input:radio[name=FORMAPAGO]:checked').val();
	 	var idFormaPago = $('input[type=radio][name=FORMAPAGO]:checked').attr('id');
	 	var ServicioPago = $('#serviciopago_'+idFormaPago).val(); 
	 	if(ServicioPago==1){ /*Openpay*/
	 		OpenPay.token.extractFormAndCreate('finaliza_pedido',sucess_callbak_openpay, error_callbak_openpay);
	 	}else{
	 		$.ajax({
				type: "POST",
				url: jUrlRoot+'ajax/'+jService,
				data: {
					'FORMAPAGO' : valFormaPago,
					'CASE' : 'FinalizaPedido'
				},
				beforeSend: function(){
				},
				success: function(response) {
					var rstAjax= $.parseJSON(response);

					if(rstAjax.session==1){
						if(rstAjax.NUMMENSAJE==''){
							location.href = "/?act=ok";
							// $.alert({
							// 	title: '¡Aviso!',
							// 	content: rstAjax.MENSAJE,
							// 	 buttons: {
							// 		success: {
							// 			text: 'Aceptar',
							// 			action: function(){
							// 				miLoadS();
							// 				location.href = "/";
							// 			}
							// 		}
							// 	}
							// });
						}else{
							jAlert(rstAjax.MENSAJE,"¡Alerta!");
						}
					                    
					}else{
					    reloadPage();
					}
					miLoadH();
				},
				error:function(msgError){
					miLoadH();
				}
			});
		}
	 });

	 /*Click*/
	 $('.btn-add-carrito').on( 'click', function (event) {
	 	/*agrega producto a carrito*/
        var PRODUCTO=$('#id-producto').val();   
        var CANTIDAD=$('#cantidad-producto').val();
        var IDFORMATO=$('#IDFORMATO').val();

        if ($(this).hasClass('add-from-catalog')) {
        	var PRODUCTO=$(this).attr("id");
        	var CANTIDAD = $('.' + PRODUCTO).val();
        	if (CANTIDAD < 1) {
				var CANTIDAD='1';
        	}
        }


	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'AddCarrito',
				'CANTIDAD' : CANTIDAD,
				'IDFORMATO' : IDFORMATO,
				'PRODUCTO' : PRODUCTO
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				
				var rstAjax= $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					$('#contador').html(rstAjax.rstData.CARTCOUNT);
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });


 	$('#contenedor-page').on( 'click', '.remove-producto', function (event) {
	 	/*edita cantidad de producto de la lista del carrito de compra*/
        var PRODUCTO=$(this).attr('id');   
        var CANTIDAD=$(this).val();   

	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'RemoveCarrito',
				'CANTIDAD' : CANTIDAD,
				'PRODUCTO' : PRODUCTO
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {

				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					// $('#contador').html(rstAjax.rstData.CARTCOUNT);
					LoadCarrito();
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });

	 /*Guarda metodo de pago en sesion*/
 	 /*$('.payment_class').on( 'click', function (event) {
        var FORMAPAGO=$(this).val();   

	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'FORMAPAGO',
				'FORMAPAGO' : FORMAPAGO
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });*/

 	$('.shipping_class').on( 'click', function (event) {
	 	/*Guarda metodo de pago en sesion*/
        var TABULADOR=$(this).val();   

	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'TabuladorCostoEnvio',
				'TABULADOR' : TABULADOR
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					$('#enviocarrito').html(rstAjax.rstData.COSTOENVIO);
					$('#totalcarrito').html(rstAjax.rstData.TOTAL);
					$('#totalcarritomovil').html(rstAjax.rstData.TOTAL);
				}else{
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });

 	$('.sesionlogout').on( 'click', function (event) {
	 	/**/
        var FORMAPAGO=$(this).val();   

	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'LOGOUT',
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				miLoadH();
				location.href = "/";
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });


	 /*blur*/

	 $('#contenedor-page').on( 'blur', '.cantidad-producto', function (event) {
	 	/*edita cantidad de producto de la lista del carrito de compra*/
        var PRODUCTO=$(this).attr('id');   
        var CANTIDAD=$(this).val();   

	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'UpdateCarrito',
				'CANTIDAD' : CANTIDAD,
				'PRODUCTO' : PRODUCTO
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {

				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					// $('#contador').html(rstAjax.rstData.CARTCOUNT);
					LoadCarrito();
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });

	 $('.emailregistro').on( 'blur', function (event) {
	 	/*obtiene tipo de entrega*/
        var STREMAIL =$(this).val();
        var EMAIL = $.trim(STREMAIL);
        if (EMAIL != '') {
	 	miLoadS();
		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'VERIFICAREMAIL',
				'EMAIL' : EMAIL
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.session==1){
					if(rstAjax.NUMMENSAJE==''){
						/*Exito*/
						if (rstAjax.rstData.estatus == 1) {
								$.confirm({
									title: '¡Aviso!',
									content: 'Esta información ya se ha utilizado ¿Desea volver a utilizarlos? ',
									buttons: {
										Confirmar: function () {
											llenarDatosInfoContacto(rstAjax.rstData.datosusuario);
										},
										heyThere: {
											text: 'Cancelar', // With spaces and symbols
											action: function () {
												
											}
										}
									}
								});
						}
						$('#enviocarrito').html(rstAjax.rstData.COSTOENVIO);
						$('#totalcarrito').html(rstAjax.rstData.TOTAL);
					}else{
						/*Error*/
						// jAlert(rstAjax.MENSAJE,"¡Alerta!");
					}
				}else{
					reloadPage();
				}

				miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
		}
	 });


	 
 $('.codigo_postal').on( 'blur', function (event) {	/*optiene datos de ubucacion por C. P.*/
	 	var codigo_postal = $(this).val();
	 	var NUEVO = 1;
	 	if (codigo_postal != '') {
	 		$.ajax({
				type: "POST",
				url: jUrlRoot+'ajax/'+jService,
				data: {
					'CASE' : 'GETUBICADATOS',
					'IDENTIFICADOR' : codigo_postal,
				},
				beforeSend: function(){
					miLoadS();
				},
				success: function(response) {
					var rstAjax= $.parseJSON(response);
					if(rstAjax.NUMMENSAJE==''){
						var datos = rstAjax.rstData;
						//console.log(rstAjax.rstData.IDESTADO + '  ' + rstAjax.rstData.IDMUNICIPIO);
						var ESTADOSELEC = datos.IDESTADO;
						var MUNICIPIO = datos.IDMUNICIPIO;
						var COLONIA = '';
						var CPOSTAL = codigo_postal;
						var identificador = 'ESTADO';
						getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIO, COLONIA, CPOSTAL, NUEVO);
						var identificador = 'MUNICIPIO';
						getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIO, COLONIA, CPOSTAL, NUEVO);
						var identificador = 'COLONIA';
						getdatosubicacion(identificador, ESTADOSELEC, MUNICIPIO, COLONIA, CPOSTAL, NUEVO);

					}else{
						/*Error*/
					}
					miLoadH();
				},
				error:function(msgError){
					miLoadH();
					// jAlert(msgError);
				}
			});
		}

	});
	

	/*change*/

	
	$(document).on( 'change', '.getdomicilio_old', function (event) {
		var identificadorid = $(this).attr("id");
		var CPOSTAL = $('.codigo_postal').val();
		var ESTADO = '';
		var MUNICIPIO = '';
		if (CPOSTAL != '') {
			switch(identificadorid){
				case 'ESTADO':
					var identificador = 'MUNICIPIO';
					var ESTADO = $('.selectestados').val();
					$('#MUNICIPIO').val("");
					$('#COLONIA').val("");
					$('#MUNICIPIO').empty()
					$('#COLONIA').empty()
				break
				case 'MUNICIPIO':
					var identificador = 'COLONIA';
					var ESTADO = $('.selectestados').val();
					var MUNICIPIO = $('.selectmunicipios').val();
					$('#COLONIA').val();
					$('#COLONIA').empty()
				break
			}
			$.ajax({
				type: "POST",
				url: jUrlRoot+'ajax/'+jService,
				data: {
					'CASE' : 'SELECDOMICILIOS',
					'IDENTIFICADOR' : identificador,
					'CPOSTAL' : CPOSTAL,
					'ESTADO' : ESTADO,
					'MUNICIPIO' : MUNICIPIO
				},
				beforeSend: function(){
					miLoadS();
				},
				success: function(response) {
					var rstAjax= $.parseJSON(response);
					if(rstAjax.NUMMENSAJE==''){
						var datos = rstAjax.rstData;
						if(identificador == 'MUNICIPIO'){
							$('#MUNICIPIO').append('<option  selected="selected">*Seleccionar municipio</option>');
							rstAjax.rstData.forEach(function(datos,index){
							 	$('#MUNICIPIO').append('<option value="'+datos.IDMUNICIPIO+'">'+datos.NOMBREMUNICIPIO+'</option>');
							});
							$('#COLONIA').append('<option  selected="selected">*Seleccionar colonia</option>');
						}
						if(identificador == 'COLONIA'){
							$('#COLONIA').append('<option  selected="selected">*Seleccionar colonia</option>');
							rstAjax.rstData.forEach(function(datos,index){
							 	$('#COLONIA').append('<option value="'+datos.IDCOLONIA+'">'+datos.COLONIA+'</option>');
							});
						}
						// $('.getdomicilio, .selectcolonias').select2({
						// 	theme: 'bootstrap4',
						// });
					}else{
						/*Error*/
					}
					miLoadH();
				},
				error:function(msgError){
					miLoadH();
					// jAlert(msgError);
				}
			});
		}
	});


	 $(document).on( 'change', '#SELECTSUCURSALES', function (event) {
	 	/*obtiene costo envío compra*/
        var SELECTSUCURSALES=$(this);
        var SUCURSAL=$(this).val();
        if (SUCURSAL==-1) return;
	 	// miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'SucursalEmpresa',
				'SUCURSAL' : SUCURSAL
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
					reloadPage();
				}else{
					/*Error*/
					$(SELECTSUCURSALES).val(rstAjax.rstData.SUCURSAL);
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				// miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});
	 });


	 $('input[type=radio][name=rdOrdenamiento]').change(function() {

        var ORDENAMIENTO=$(this).val();
	    $.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'LoadOrdenamiento',
				'ORDENAMIENTO' : ORDENAMIENTO
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
					reloadLocation();
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				// miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});


	});


	$('.checkMarcas').change(function() {

        var vControl=$(this).val();
        var vValorControl=$(this).val();

        var valoresCheck="";
        var etiquetasCheck="";
        $('input:checkbox[name=checkMarcas]:checked').each(function(){
		    separador=valoresCheck==""?"":",";
		    valoresCheck+=separador+$(this).attr('id');

		    etiquetasCheck+=separador+$(this).parent().text();
		});	

	    $.ajax({
			type: "POST",
			url: jUrlRoot+'ajax/'+jService,
			data: {
				'CASE' : 'LoadFiltroMarca',
				'VALORESCHECKMARCAS' : valoresCheck,
				'ETIQUETASCHECK' : etiquetasCheck
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					// jAlert(rstAjax.MENSAJE,"¡Alerta!");
					reloadLocation();
				}else{
					/*Error*/
					jAlert(rstAjax.MENSAJE,"¡Alerta!");
				}
				// miLoadH();
			},
			error:function(msgError){
				miLoadH();
				// jAlert(msgError);
			}
		});


	});


	/*keypress*/
	$('.contact_info').keypress(function(e) {
		if (e.which == 13) {
			return false;
		}
	});