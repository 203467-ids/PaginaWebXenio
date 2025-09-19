	/*Paginas Web*/
	/*Variables*/
	var jServiceTemplate = 'service_template.php';
	//loader
	$(window).load(function() {
	    $('#loading').hide();
	});

	// muestra informacion de usuario si existe una sesion
	$(document).ready(function() {
	    $("#user_acount").on('click', function() {
	        $("#user_info").toggle(

	        );
	    });
	});

	/*Funciones*/
	function LoadCarrito() {
	    /*carga lista carrito de compra*/
	    $.ajax({
	        type: "POST",
	        url: jUrlRoot + 'templates/TEMA02/ajax/' + jServiceTemplate,
	        data: {
	            'CASE': 'LoadCarrito'
	        },
	        beforeSend: function() {
	            // miLoadS();
	        },
	        success: function(response) {
	            var rstAjax = $.parseJSON(response);
	            if (rstAjax.NUMMENSAJE == '') {
	                /*Exito*/
	                $('#contenedor-page').html(rstAjax.rstData.ListaCarritoHtml);
	                $('#contador').html(rstAjax.rstData.CARTCOUNT);
	            } else {
	                /*Error*/
	                jAlert(rstAjax.MENSAJE, "¡Alerta!");
	            }
	            miLoadH();
	        },
	        error: function(msgError) {
	            miLoadH();
	            // jAlert(msgError);
	        }
	    });
	}

	/*Eventos*/
	/*Change*/
	$('#contenedor-page').on('change', '#SELIDESTADO', function(event) {
	    /*obtiene costo envío compra*/
	    var idSelected = $(this).val();

	    miLoadS();

	    $.ajax({
	        type: "POST",
	        url: jUrlRoot + 'templates/TEMA02/ajax/' + jServiceTemplate,
	        data: {
	            'CASE': 'LoadMunicipios',
	            'ESTADO': idSelected
	        },
	        beforeSend: function() {
	            // miLoadS();
	        },
	        success: function(response) {
	            var rstAjax = $.parseJSON(response);

	            if (rstAjax.NUMMENSAJE == '') {
	                /*Exito*/
	                $('#SELIDMUNICIPIO').html('');
	                $('#TXTMUNICIPIO').val('')
	                $('#SELIDMUNICIPIO').append(rstAjax.rstData);
	                $('#SELIDCOLONIA').html('');
	                $('#SELIDCOLONIA').append('<option value="">*Selecionar una colonia</option>');
	            } else {
	                /*Error*/
	                jAlert(rstAjax.MENSAJE, "¡Alerta!");
	            }
	            miLoadH();
	        },
	        error: function(msgError) {
	            miLoadH();
	            // jAlert(msgError);
	        }
	    });
	});


	$('#contenedor-page').on('change', '#SELIDMUNICIPIO', function(event) {
	    /*obtiene costo envío compra*/
	    var idSelected = $(this).val();
	    var textSelect = $('#SELIDMUNICIPIO option:selected').text();
	    $('#TXTMUNICIPIO').val(textSelect);
	    miLoadS();

	    $.ajax({
	        type: "POST",
	        url: jUrlRoot + 'templates/TEMA02/ajax/' + jServiceTemplate,
	        data: {
	            'CASE': 'LoadColonias',
	            'ESTADO': $('#SELIDESTADO').val(),
	            'MUNICIPIO': idSelected
	        },
	        beforeSend: function() {
	            // miLoadS();
	        },
	        success: function(response) {
	            var rstAjax = $.parseJSON(response);

	            if (rstAjax.NUMMENSAJE == '') {
	                /*Exito*/
	                $('#SELIDCOLONIA').html('');
	                $('#SELIDCOLONIA').append(rstAjax.rstData);
	            } else {
	                /*Error*/
	                jAlert(rstAjax.MENSAJE, "¡Alerta!");
	            }
	            miLoadH();
	        },
	        error: function(msgError) {
	            miLoadH();
	            // jAlert(msgError);
	        }
	    });
	});

	/*Click*/

	$(document).on('click', '.accordion', function() {
	    if (screen.width > 900) return false;
	    this.classList.toggle("active-accordion");
	    var panel = this.nextElementSibling;
	    if (panel.style.display === "block") {
	        panel.style.display = "none";
	        $(panel).removeClass("sombreado");
	    } else {
	        $(panel).addClass("sombreado");
	        panel.style.display = "block";
	    }
	});

	// blur
	$('.setpasswc').on('blur', function(event) {
	    var setpasswc = $(this).val();
	    var setpassw = $('.setpassw').val();
	    if (setpasswc != setpassw) {
	        $.confirm({
	            title: '¡Aviso!',
	            content: 'Las contraseñas no coninciden',
	            buttons: {
	                Confirmar: function() {
	                    $('.setpasswc').val('');
	                }
	            }
	        });
	    }
	});

	//onkeypress



	$(document).on("keypress", ".formato", function(event) {

	    var key = window.Event ? event.which : event.keyCode;
	    var chark = String.fromCharCode(key);
	    var tempValue = this.value + chark;
	    if (tempValue < 1) {
	        return false;
	    }
	    if (key >= 48 && key <= 57) {
	        if (filter(tempValue) === false) {
	            return false;
	        } else {
	            return true;
	        }
	    } else {
	        if (key == 8 || key == 13 || key == 0) {
	            return true;
	        } else if (key == 46) {
	            if (filter(tempValue) === false) {
	                return false;
	            } else {
	                return true;
	            }
	        } else {
	            return false;
	        }
	    }

	});

	function filter(valor) {
	    var formato = new RegExp('^[0-9]+$');
	    if (formato.test(valor) === true) {
	        return true;
	    } else {
	        return false;
	    }

	}

	//funcion para el modulo desc producto tab navigator
	window.onload = function() {
	    const tabs = document.querySelector(".wrapper-product");
	    const tabButton = document.querySelectorAll(".tab-button-product");
	    const contents = document.querySelectorAll(".content-product-tab");
	    const content = document.querySelectorAll(".contentWrapper-product");


	    $('.buttonWrapper-product button').eq(0).addClass('active');
	    $('.contentWrapper-product p').eq(0).addClass('active');
	    tabs.onclick = e => {
	        const id = e.target.dataset.id;
	        if (id) {
	            tabButton.forEach(btn => {
	                btn.classList.remove("active");
	            });
	            e.target.classList.add("active");

	            contents.forEach(content => {
	                content.classList.remove("active");
	            });
	            const element = document.getElementById(id);
	            element.classList.add("active");
	        }
	    }
	};

	/**Carrucel informacion del producto Gallery view */
	$(function() {

	    // PhotoSwipe-HTML
	    function buildPswdHtml() {
	        $("body").append([
	            '<div class="pswp" tabindex="-1" role="dialog" aria-hidden="true">',
	            '  <div class="pswp__bg"></div>',
	            '  <div class="pswp__scroll-wrap">',
	            '    <div class="pswp__container">',
	            '      <div class="pswp__item"></div>',
	            '      <div class="pswp__item"></div>',
	            '      <div class="pswp__item"></div>',
	            '    </div>',
	            '    <div class="pswp__ui pswp__ui--hidden">',
	            '      <div class="pswp__top-bar">',
	            '          <div class="pswp__counter"></div>',
	            '          <button class="pswp__button pswp__button--close" title="Close (Esc)"></button>',
	            '          <button class="pswp__button pswp__button--share" title="Share"></button>',
	            '          <button class="pswp__button pswp__button--fs" title="Toggle fullscreen"></button>',
	            '          <button class="pswp__button pswp__button--zoom" title="Zoom in/out"></button>',
	            '          <div class="pswp__preloader">',
	            '            <div class="pswp__preloader__icn">',
	            '              <div class="pswp__preloader__cut">',
	            '                <div class="pswp__preloader__donut"></div>',
	            '              </div>',
	            '            </div>',
	            '          </div>',
	            '      </div>',
	            '      <div class="pswp__share-modal pswp__share-modal--hidden pswp__single-tap">',
	            '        <div class="pswp__share-tooltip"></div> ',
	            '      </div>',
	            '      <button class="pswp__button pswp__button--arrow--left" title="Previous (arrow left)"></button>',
	            '      <button class="pswp__button pswp__button--arrow--right" title="Next (arrow right)"></button>',
	            '      <div class="pswp__caption">',
	            '        <div class="pswp__caption__center"></div>',
	            '      </div>',
	            '    </div>',
	            '  </div>',
	            '</div>'
	        ].join(""));
	    }


	    // PhotoSwipe items 
	    function getGalleryItems($gallery) {
	        var items = [];

	        $gallery.find("a").each(function() {
	            var $anchor = $(this),
	                size = $anchor.attr("data-size").split("x"),
	                title = $anchor.attr("data-title"),
	                item = {
	                    el: $anchor.get(0),
	                    src: $anchor.attr("href"),
	                    w: parseInt(size[0]),
	                    h: parseInt(size[1])
	                };

	            // Title
	            if (title) item.title = title;

	            items.push(item);
	        });

	        return items;
	    }


	    // PhotoSwipe
	    function openGallery($gallery, index, items, pswpOptions) {

	        var $pswp = $(".pswp"),
	            owl = $gallery.data("owlCarousel"),
	            gallery;

	        // Options
	        var options = $.extend(true, {
	            // index
	            index: index,

	            // Thumbnail
	            getThumbBoundsFn: function(index) {
	                var $thumbnail = $(items[index].el).find("img"),
	                    offset = $thumbnail.offset();
	                return {
	                    x: offset.left,
	                    y: offset.top,
	                    w: $thumbnail.outerWidth()
	                };
	            }
	        }, pswpOptions);

	        // PhotoSwipe
	        gallery = new PhotoSwipe($pswp.get(0), PhotoSwipeUI_Default, items, options);
	        gallery.init();

	        // PhotoSwipe & OwlCarousel
	        gallery.listen("beforeChange", function(x) {
	            owl.goTo(this.getCurrentIndex());
	        });

	        gallery.listen("close", function() {
	            this.currItem.initialLayout = options.getThumbBoundsFn(this.getCurrentIndex());
	        });
	    }


	    // Options OWL
	    function initializeGallery($elem, owlOptions, pswpOptions) {

	        // PhotoSwipe DOM 
	        if ($(".pswp").size() === 0) {
	            buildPswdHtml();
	        }

	        // Gallery
	        $elem.each(function(i) {
	            var $gallery = $(this),
	                uid = i + 1,
	                items = getGalleryItems($gallery),
	                options = $.extend(true, {}, pswpOptions);

	            // OwlCarousel
	            $gallery.owlCarousel(owlOptions);

	            // Options
	            options.galleryUID = uid;
	            $gallery.attr("data-pswp-uid", uid);

	            // PhotoSwipe
	            $gallery.find(".owl-item").on("click", function(e) {

	                if (!$(e.target).is("img")) return;

	                // items PhotoSwipe.init() 
	                openGallery($gallery, $(this).index(), items.concat(), options);
	                return false;
	            });
	        });
	    }


	    //  Options .owl-carousel 
	    var owlOptions = {

	            items: 1,
	            itemsDesktop: false,
	            itemsDesktopSmall: false,
	            itemsTablet: false,
	            itemsTabletSmall: false,
	            itemsMobile: false,
	            responsiveRefreshRate: 0,
	            navigation: false,
	            dots: false,
	            paginationSpeed: 300,
	            rewindSpeed: 400,


	        },
	        pswpOptions = {
	            bgOpacity: 0.9,
	            history: false,
	            shareEl: false
	        };

	    initializeGallery($(".owl-carousel"), owlOptions, pswpOptions);
	    $(".thumb ").click(function() {

	        var item = $(this).attr("data-item");

	        var owl = $(".owl-carousel").data('owlCarousel');
	        owl.goTo(item);

	    });
	});