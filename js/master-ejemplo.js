/*Funciones*/
	function miLoadS(){
		$("#loader").addClass('loader');
	}
	function miLoadH(){
		$("#loader").removeClass('loader');
	}
	function reloadPage(){
		miLoadS();
		location.href = "index.php";
	}
	function backPage(){ //opcional
		miLoadS();
		location.href = "login.php";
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

/*WebAsis - Wizard*/
	/*Variables*/
	 var jPregunta = 0;
	 var jEmpleado = 0;
	 var jService = 'wizard.service.php';
	
	/*Funciones*/
	 function getWizard(){
	 	$.ajax({
			type: "POST",
			url: 'ajax/'+jService,
			data: {
				'CASE':'getwizard'
			},
			beforeSend: function(){
				miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.session==1){
					if(rstAjax.NUMMENSAJE==''){
						jEmpleado = rstAjax.rstData['rstEmpleado'];
						jPregunta = rstAjax.rstData['rstPregunta'];
						if(jEmpleado>0){
							$('#content-question').html(rstAjax.rstData['htmlQuestion']);
							$('#content-answer').html(rstAjax.rstData['htmlAnswer']);
						}else{
							backPage();
						}
					}else{
						jAlert(rstAjax.MENSAJE,"¡Alerta!");
					}
					miLoadH();
				}else{
					reloadPage();
				}
			},
			error:function(){
				miLoadH();
				jAlert(msgError);
			}
		});
	 }
	 function cleanWizard(){
	 	jPregunta=0;
		jEmpleado=0;
		$('#content-question').html('');
		$('#content-answer').html('');
	 }

	/*Inicio documento*/
	 $(document).ready(function() {
		getWizard();
	 });

	/*Eventos*/
	 /*Click*/
	 $('#content-answer').on( 'click','a.btn-options', function () {
	 	miLoadS();
	 	var jRespuesta = this.id;
		$.ajax({
			type: "POST",
			url: 'ajax/'+jService,
			data: {
				'PEMPLEADO':jEmpleado,
				'PPREGUNTA':jPregunta,
				'PRESPUESTA':jRespuesta,
				'CASE':'setwizard'
			},
			beforeSend: function(){
				// miLoadS();
			},
			success: function(response) {
				var rstAjax= $.parseJSON(response);
				if(rstAjax.session==1){
					if(rstAjax.NUMMENSAJE==''){
						cleanWizard();
						getWizard();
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