

/*Paginas Web*/
	/*Variables*/
	 var jServiceTemplate = 'service_template.php';



	 // muestra informacion de usuario si existe una sesion
	$(document).ready(function() {			
		$("#user_acount").on('click', function(){
			$("#user_info").toggle(
				
			);
		});
	});

	/*Funciones*/
	function LoadCarrito() {
	/*carga lista carrito de compra*/
		$.ajax({
			type: "POST",
			url: jUrlRoot+'templates/TEMA02/ajax/'+jServiceTemplate,
			data: {
				'CASE' : 'LoadCarrito'
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					$('#contenedor-page').html(rstAjax.rstData.ListaCarritoHtml);
					$('#contador').html(rstAjax.rstData.CARTCOUNT);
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
	}

/*Eventos*/
	/*Change*/
	 $('#contenedor-page').on( 'change', '#SELIDESTADO', function (event) {
	 	/*obtiene costo envío compra*/
        var idSelected=$(this).val();
      
	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'templates/TEMA02/ajax/'+jServiceTemplate,
			data: {
				'CASE' : 'LoadMunicipios',
				'ESTADO' : idSelected
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					$('#SELIDMUNICIPIO').html('');
					$('#TXTMUNICIPIO').val('')
					$('#SELIDMUNICIPIO').append(rstAjax.rstData);
					$('#SELIDCOLONIA').html('');
					$('#SELIDCOLONIA').append('<option value="">*Selecionar una colonia</option>');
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


	 $('#contenedor-page').on( 'change', '#SELIDMUNICIPIO', function (event) {
	 	/*obtiene costo envío compra*/
        var idSelected=$(this).val();
        var textSelect=$('#SELIDMUNICIPIO option:selected').text();
        $('#TXTMUNICIPIO').val(textSelect);
	 	miLoadS();

		$.ajax({
			type: "POST",
			url: jUrlRoot+'templates/TEMA02/ajax/'+jServiceTemplate,
			data: {
				'CASE' : 'LoadColonias',
				'ESTADO' : $('#SELIDESTADO').val(),
				'MUNICIPIO' : idSelected
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);

				if(rstAjax.NUMMENSAJE==''){
					/*Exito*/
					$('#SELIDCOLONIA').html('');
					$('#SELIDCOLONIA').append(rstAjax.rstData);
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

	 /*Click*/

	 $(document).on('click', '.accordion', function(){
	 	if (screen.width>900)return false;
		this.classList.toggle("active-accordion");
	    var panel = this.nextElementSibling;
	    if (panel.style.display === "block") {
	      panel.style.display = "none";
	      $(panel).removeClass( "sombreado" );
	    } else {
	      $(panel).addClass( "sombreado" );
	      panel.style.display = "block";
	    }
	});

	// blur
	$('.setpasswc').on( 'blur', function (event) {
		var setpasswc=$(this).val();
		var setpassw =$('.setpassw').val();
		if (setpasswc != setpassw) {
			$.confirm({
				title: '¡Aviso!',
				content: 'Las contraseñas no coninciden',
				buttons: {
					Confirmar: function () {
						$('.setpasswc').val('');
					}
				}
			});
		}
	});

	//onkeypress



	$( document).on("keypress", ".formato", function(event) {

		var key = window.Event ? event.which : event.keyCode;    
		var chark = String.fromCharCode(key);
		var tempValue = this.value+chark;
		if(key >= 48 && key <= 57){
			if(filter(tempValue)=== false){
				return false;
			}else{       
				return true;
			}
		}else{
			if(key == 8 || key == 13 || key == 0) {     
				return true;              
			}else if(key == 46){
				if(filter(tempValue)=== false){
					return false;
				}else{       
					return true;
				}
			}else{
				return false;
			}
		}
	});

	function filter(valor){
		var formato = new RegExp('^[0-9]+$');
		if(formato.test(valor) === true){
			return true;
		}else{
			return false;
		}
    
	}

	// $(document).on('click', '.add-from-catalog', function(event) {
	// 	heightDocument=$("body").height();
	// 	var coordenadas = $(this).offset();
	// 	 $(".jconfirm").css("position", "absolute");
	// 	 $(".jconfirm-scrollpane").css("height", heightDocument+"px");
	// });