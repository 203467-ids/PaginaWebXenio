function cargarDatosPage() {

}


/*global jQuery:false */
jQuery(document).ready(function($) {
"use strict";


    /*ENVIAR CORREO*/
    $('form.contactForm_').submit(function(e)
    {
        e.preventDefault();
        var f = $(this).find('.form-group'), 
        ferror = false, 
        emailExp = /^[^\s()<>@,;:\/]+@\w[\w\.-]+\.[a-z]{2,}$/i;

        f.children('input').each(function(){ // run all inputs

            var i = $(this); // current input
            var rule = i.attr('data-rule');
            if( rule !== undefined ){
                var ierror=false; // error flag for current input
                var pos = rule.indexOf( ':', 0 );
                if( pos >= 0 ){
                    var exp = rule.substr( pos+1, rule.length );
                    rule = rule.substr(0, pos);
                }else{
                    rule = rule.substr( pos+1, rule.length );
                }
                
                switch( rule ){
                    case 'required':
                    if( i.val()==='' ){ ferror=ierror=true; }
                    break;
                    
                    case 'maxlen':
                    if( i.val().length<parseInt(exp) ){ ferror=ierror=true; }
                    break;

                    case 'email':
                    if( !emailExp.test(i.val()) ){ ferror=ierror=true; }
                    break;

                    case 'checked':
                    if( !i.attr('checked') ){ ferror=ierror=true; }
                    break;

                    case 'regexp':
                    exp = new RegExp(exp);
                    if( !exp.test(i.val()) ){ ferror=ierror=true; }
                    break;
                }
                i.next('.validation').html( ( ierror ? (i.attr('data-msg') !== undefined ? i.attr('data-msg') : 'wrong Input') : '' ) ).show('blind');
            }
        });
        f.children('textarea').each(function(){ // run all inputs

            var i = $(this); // current input
            var rule = i.attr('data-rule');

            if( rule !== undefined ){
            var ierror=false; // error flag for current input
            var pos = rule.indexOf( ':', 0 );
            if( pos >= 0 ){
                var exp = rule.substr( pos+1, rule.length );
                rule = rule.substr(0, pos);
            }else{
                rule = rule.substr( pos+1, rule.length );
            }
            
            switch( rule ){
                case 'required':
                if( i.val()==='' ){ ferror=ierror=true; }
                break;
                
                case 'maxlen':
                if( i.val().length<parseInt(exp) ){ ferror=ierror=true; }
                break;
            }
                i.next('.validation').html( ( ierror ? (i.attr('data-msg') != undefined ? i.attr('data-msg') : 'wrong Input') : '' ) ).show('blind');
            }
        });

        f.children('select').each(function(){ // run all inputs

            var i = $(this); // current input
            var rule = i.attr('data-rule');

            if( rule !== undefined ){
            var ierror=false; // error flag for current input
            var pos = rule.indexOf( ':', 0 );
            if( pos >= 0 ){
                var exp = rule.substr( pos+1, rule.length );
                rule = rule.substr(0, pos);
            }else{
                rule = rule.substr( pos+1, rule.length );
            }
            
            switch( rule ){
                case 'required':
                if( i.val()==='' ){ ferror=ierror=true; }
                break;
                
                case 'maxlen':
                if( i.val().length<parseInt(exp) ){ ferror=ierror=true; }
                break;
            }
                i.next('.validation').html( ( ierror ? (i.attr('data-msg') != undefined ? i.attr('data-msg') : 'wrong Input') : '' ) ).show('blind');
            }
        });
        if( ferror ) return false; 
            // else var str = $(this).serialize();      
            
            $.ajax({
                type: "POST",
                url: webloc+'/wajax/envioCorreo.php',
                data: {
                    'MailGiro' : $('#selMailGiro').val(),
                    'MailNombre' : $('#txtMailNombre').val(),
                    'MailCorreo' : $('#txtMailCorreo').val(),
                    'MailAsunto' : $('#txtMailAsunto').val(),
                    'MailMensaje' : $('#txtMailMensaje').val()
                },
                beforeSend: function() {
                    $("#btnSubmitCorreo").attr("disabled", true);
                },
                success: function(msg){
                    $("#btnSubmitCorreo").attr("disabled", false);
                    var objResp = JSON.parse(msg);
                    if (objResp.EXITO==1) {

                        $('#txtMailNombre').val('');
                        $('#txtMailCorreo').val('');
                        $('#txtMailAsunto').val('');
                        $('#txtMailMensaje').val('');
                        showMsg(1, objResp.MENSAJE);

                    }else{
                        showMsg(0, objResp.MENSAJE);
                    }

                }
            });
                return false;
    });



    /*ENVIAR CORREO*/
    $('form.contactFacebookForm_').submit(function(e)
    {
        e.preventDefault();
        var f = $(this).find('.form-group'), 
        ferror = false, 
        emailExp = /^[^\s()<>@,;:\/]+@\w[\w\.-]+\.[a-z]{2,}$/i;

        f.children('input').each(function(){ // run all inputs

            var i = $(this); // current input
            var rule = i.attr('data-rule');
            if( rule !== undefined ){
                var ierror=false; // error flag for current input
                var pos = rule.indexOf( ':', 0 );
                if( pos >= 0 ){
                    var exp = rule.substr( pos+1, rule.length );
                    rule = rule.substr(0, pos);
                }else{
                    rule = rule.substr( pos+1, rule.length );
                }
                
                switch( rule ){
                    case 'required':
                    if( i.val()==='' ){ ferror=ierror=true; }
                    break;
                    
                    case 'maxlen':
                    if( i.val().length<parseInt(exp) ){ ferror=ierror=true; }
                    break;

                    case 'email':
                    if( !emailExp.test(i.val()) ){ ferror=ierror=true; }
                    break;

                    case 'checked':
                    if( !i.attr('checked') ){ ferror=ierror=true; }
                    break;
                    
                    case 'regexp':
                    exp = new RegExp(exp);
                    if( !exp.test(i.val()) ){ ferror=ierror=true; }
                    break;
                }
                i.next('.validation').html( ( ierror ? (i.attr('data-msg') !== undefined ? i.attr('data-msg') : 'wrong Input') : '' ) ).show('blind');
            }
        });
        f.children('textarea').each(function(){ // run all inputs

            var i = $(this); // current input
            var rule = i.attr('data-rule');

            if( rule !== undefined ){
            var ierror=false; // error flag for current input
            var pos = rule.indexOf( ':', 0 );
            if( pos >= 0 ){
                var exp = rule.substr( pos+1, rule.length );
                rule = rule.substr(0, pos);
            }else{
                rule = rule.substr( pos+1, rule.length );
            }
            
            switch( rule ){
                case 'required':
                if( i.val()==='' ){ ferror=ierror=true; }
                break;
                
                case 'maxlen':
                if( i.val().length<parseInt(exp) ){ ferror=ierror=true; }
                break;
            }
                i.next('.validation').html( ( ierror ? (i.attr('data-msg') != undefined ? i.attr('data-msg') : 'wrong Input') : '' ) ).show('blind');
            }
        });

        f.children('select').each(function(){ // run all inputs

            var i = $(this); // current input
            var rule = i.attr('data-rule');

            if( rule !== undefined ){
            var ierror=false; // error flag for current input
            var pos = rule.indexOf( ':', 0 );
            if( pos >= 0 ){
                var exp = rule.substr( pos+1, rule.length );
                rule = rule.substr(0, pos);
            }else{
                rule = rule.substr( pos+1, rule.length );
            }
            
            switch( rule ){
                case 'required':
                if( i.val()==='' ){ ferror=ierror=true; }
                break;
                
                case 'maxlen':
                if( i.val().length<parseInt(exp) ){ ferror=ierror=true; }
                break;
            }
                i.next('.validation').html( ( ierror ? (i.attr('data-msg') != undefined ? i.attr('data-msg') : 'wrong Input') : '' ) ).show('blind');
            }
        });
        if( ferror ) return false; 
            // else var str = $(this).serialize();      
            
            $.ajax({
                type: "POST",
                url: webloc+'/wajax/envioCorreoFb.php',
                data: {
                    'MailGiro' : $('#selMailGiro').val(),
                    'MailNombre' : $('#txtMailNombre').val(),
                    'MailCorreo' : $('#txtMailCorreo').val(),
                    'MailAsunto' : $('#txtMailAsunto').val(),
                    'MailMensaje' : $('#txtMailMensaje').val()
                },
                beforeSend: function() {
                    $("#btnSubmitCorreo").attr("disabled", true);
                },
                success: function(msg){
                    $("#btnSubmitCorreo").attr("disabled", false);
                    var objResp = JSON.parse(msg);
                    if (objResp.EXITO==1) {

                        $('#txtMailNombre').val('');
                        $('#txtMailCorreo').val('');
                        $('#txtMailAsunto').val('');
                        $('#txtMailMensaje').val('');
                        showMsg(1, 'Correo enviado, en breve nos comunicaremos contigo');
                        /*redireccion a xenio.mx*/
                        setTimeout(function(){ 
                            window.location.href = "http://xenio.mx/";
                        }, 5000);

                    }else{
                        showMsg(0, objResp.MENSAJE);
                    }

                }
            });
                return false;
    });


    $('form.contactForm').on( 'submit', function (event) {
        /*guarda mensaje*/
        event.stopPropagation();
        event.preventDefault();   

        var jForm=$(this);
        var jFormData=$(this).serialize();
        $.ajax({
            type: "POST",
            url: webloc+'/wajax/web.service.php',
            data: jFormData+"&CASE=AddMensaje",
            beforeSend: function(){
                // miLoadS();
            },
            success: function(response) {
                console.log(response);
                var rstAjax= $.parseJSON(response);
                if(rstAjax.NUMMENSAJE==''){
                    $(jForm)[0].reset();
                    showMsg(1, rstAjax.MENSAJE);
                }else{
                    showMsg(0, rstAjax.MENSAJE);
                }
            },
            error:function(msgError){
                miLoadH();
                jAlert(msgError);
            }
        });
     });



    $('form.contactFacebookForm').on( 'submit', function (event) {
        /*guarda mensaje*/
        event.stopPropagation();
        event.preventDefault();   

        var jForm=$(this);
        var jFormData=$(this).serialize();
        $.ajax({
            type: "POST",
            url: webloc+'/wajax/web.service.php',
            data: jFormData+"&CASE=AddMensajeFb",
            beforeSend: function(){
                // miLoadS();
            },
            success: function(response) {
                console.log(response);
                var rstAjax= $.parseJSON(response);
                if(rstAjax.NUMMENSAJE==''){
                    $(jForm)[0].reset();
                    showMsg(1, rstAjax.MENSAJE);
                }else{
                    showMsg(0, rstAjax.MENSAJE);
                }
            },
            error:function(msgError){
                miLoadH();
                jAlert(msgError);
            }
        });
     });




    $('.read-more-trigger-1').on('click',function(){
    
        $(".read-more-1").attr("style", "display:table-row;");
        $(".read-less-trigger-1").attr("style", "display:inline-block;");
        $(".read-more-trigger-1").attr("style", "display:none;");
        
     });
     
     $('.read-more-trigger-2').on('click',function(){
    
        $(".read-more-2").attr("style", "display:table-row;");
        $(".read-less-trigger-2").attr("style", "display:inline-block;");
        $(".read-more-trigger-2").attr("style", "display:none;");
        
     });
     
     $('.read-more-trigger-3').on('click',function(){
    
        $(".read-more-3").attr("style", "display:table-row;");
        $(".read-less-trigger-3").attr("style", "display:inline-block;");
        $(".read-more-trigger-3").attr("style", "display:none;");
        
     });
/** */
     $('.read-less-trigger-1').on('click',function(){
    
        $(".read-more-1").attr("style", "display:none;");
        $(".read-more-trigger-1").attr("style", "display:inline-block;");
        $(".read-less-trigger-1").attr("style", "display:none;");
        
     });
     $('.read-less-trigger-2').on('click',function(){
    
        $(".read-more-2").attr("style", "display:none;");
        $(".read-more-trigger-2").attr("style", "display:inline-block;");
        $(".read-less-trigger-2").attr("style", "display:none;");
        
     });
     $('.read-less-trigger-3').on('click',function(){
    
        $(".read-more-3").attr("style", "display:none;");
        $(".read-more-trigger-3").attr("style", "display:inline-block;");
        $(".read-less-trigger-3").attr("style", "display:none;");
        
     });






});





 /* jQuery Pre loader
  -----------------------------------------------*/
$(window).load(function(){
    $('.preloader').fadeOut(1000); // set duration in brackets    
});



