/*Funciones*/
	function miLoadS(){
		$("#loader").addClass('loader');
	}
	function miLoadH(){
		$("#loader").removeClass('loader');
	}
	function reloadPage(){
		miLoadS();
		location.href = "login.php";
	}
	function redirectPage(){ 
		miLoadS();
		location.href = "index.php";
	}
	function jAlert(msj){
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

/*Login*/
	/*Variables*/
	 var jService = 'login.service.php';

	/*Eventos*/
	 /*submit*/
	 $("#frmLogin").submit(function(event){
	 	event.preventDefault();
	 	var jCodUsuario = $('#frmCodUsuario').val();
		$.ajax({
			type: "POST",
			url: 'ajax/'+jService,
			data: {
				'PCODUSUARIO':jCodUsuario,
				'CASE':'getlogin'
			},
			beforeSend: function(){
				miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.session==1){
					if(rstAjax.NUMMENSAJE==''){
						redirectPage();
					}else{
						miLoadH();
						jAlert(rstAjax.MENSAJE,"¡Alerta!");
					}
				}else{
					reloadPage();
				}
			},
			error:function(){
				miLoadH();
				jAlert(msgError);
			}
		});
	 });