/*############### SLIDER SUPERIOR - Inicia ###############*/

const slider = document.querySelector("#slider");
const btnLeft = document.querySelector('#btn-left');
const btnRight = document.querySelector('#btn-right');

let itemsSlider = document.querySelectorAll(".slider-section");
let numItems = itemsSlider.length;
let widthSlider = (numItems*100)+"%";
slider.style.width = widthSlider;

let sliderSection = document.querySelectorAll(".slider-section");
let sliderSectionLast = sliderSection[sliderSection.length-1];

slider.insertAdjacentElement('afterbegin', sliderSectionLast);

if (numItems==1) {
	slider.style.marginLeft = "0%";
}else if (numItems==2) {
	sliderSection = document.querySelectorAll(".slider-section");
	sliderSectionLast = sliderSection[sliderSection.length-1];
	slider.insertAdjacentElement('afterbegin', sliderSectionLast);
	slider.style.marginLeft = "0%";
	function Next() {
		let sliderSectionFirst = document.querySelectorAll(".slider-section")[0];
		slider.style.marginLeft = "-100%";
		slider.style.transition = "all 0.5s";
		setTimeout(function() {
			slider.style.transition ="none";
			slider.insertAdjacentElement('beforeend', sliderSectionFirst);
			slider.style.marginLeft = "0%";
		}, 500);
	}
}else{
	function Next() {
		let sliderSectionFirst = document.querySelectorAll(".slider-section")[0];
		slider.style.marginLeft = "-200%";
		slider.style.transition = "all 0.5s";
		setTimeout(function() {
			slider.style.transition ="none";
			slider.insertAdjacentElement('beforeend', sliderSectionFirst);
			slider.style.marginLeft = "-100%";
		}, 500);
	}
}

if (numItems==1) {
	slider.style.marginLeft = "0%";
}else{
	function Prev() {
		let sliderSection = document.querySelectorAll(".slider-section");
		let sliderSectionLast = sliderSection[sliderSection.length-1];
		slider.style.marginLeft = "0";
		slider.style.transition = "all 0.5s";
		setTimeout(function() {
			slider.style.transition ="none";
			slider.insertAdjacentElement('afterbegin', sliderSectionLast);
			slider.style.marginLeft = "-100%";
		}, 500);
	}
}

setInterval(function() {
	Next();
}, 4000);

btnLeft.addEventListener('click', function() {
	Prev();
});
btnRight.addEventListener('click', function() {
	Next();
});

/*############### SLIDER SUPERIOR - Termina ###############*/

/*############### SLIDER MOVIL - Inicia ###############*/

const sliderMovil = document.querySelector("#slider-movil");
const btnLeftMovil = document.querySelector('#btn-left-movil');
const btnRightMovil = document.querySelector('#btn-right-movil');

let itemsSliderMovil = document.querySelectorAll(".slider-section-movil");
let numItemsMovil = itemsSliderMovil.length;
let widthSliderMovil = (numItemsMovil*100)+"%";
sliderMovil.style.width = widthSliderMovil;

let sliderSectionMovil = document.querySelectorAll(".slider-section-movil");
let sliderSectionLastMovil = sliderSectionMovil[sliderSectionMovil.length-1];

sliderMovil.insertAdjacentElement('afterbegin', sliderSectionLastMovil);

if (numItemsMovil==1) {
	sliderMovil.style.marginLeft = "0%";
}else if (numItemsMovil==2) {
	sliderSectionMovil = document.querySelectorAll(".slider-section-movil");
	sliderSectionLastMovil = sliderSectionMovil[sliderSectionMovil.length-1];
	sliderMovil.insertAdjacentElement('afterbegin', sliderSectionLastMovil);
	sliderMovil.style.marginLeft = "0%";
	function NextMovil() {
		let sliderSectionFirstMovil = document.querySelectorAll(".slider-section-movil")[0];
		sliderMovil.style.marginLeft = "-100%";
		sliderMovil.style.transition = "all 0.5s";
		setTimeout(function() {
			sliderMovil.style.transition ="none";
			sliderMovil.insertAdjacentElement('beforeend', sliderSectionFirstMovil);
			sliderMovil.style.marginLeft = "0%";
		}, 500);
	}
}else{
	function NextMovil() {
		let sliderSectionFirstMovil = document.querySelectorAll(".slider-section-movil")[0];
		sliderMovil.style.marginLeft = "-200%";
		sliderMovil.style.transition = "all 0.5s";
		setTimeout(function() {
			sliderMovil.style.transition ="none";
			sliderMovil.insertAdjacentElement('beforeend', sliderSectionFirstMovil);
			sliderMovil.style.marginLeft = "-100%";
		}, 500);
	}
}

if (numItemsMovil==1) {
	sliderMovil.style.marginLeft = "0%";
}else{
	function PrevMovil() {
		let sliderSectionMovil = document.querySelectorAll(".slider-section-movil");
		let sliderSectionLastMovil = sliderSectionMovil[sliderSectionMovil.length-1];
		sliderMovil.style.marginLeft = "0";
		sliderMovil.style.transition = "all 0.5s";
		setTimeout(function() {
			sliderMovil.style.transition ="none";
			sliderMovil.insertAdjacentElement('afterbegin', sliderSectionLastMovil);
			sliderMovil.style.marginLeft = "-100%";
		}, 500);
	}
}

setInterval(function() {
	NextMovil();
}, 4000);

btnLeftMovil.addEventListener('click', function() {
	PrevMovil();
});
btnRightMovil.addEventListener('click', function() {
	NextMovil();
});

/*############### SLIDER MOVIL - Termina ###############*/


/*############### SLIDER INFERIOR - Inicia ###############*/

const slider2 = document.querySelector("#slider2");
const btnLeft2 = document.querySelector('#btn-left2');
const btnRight2 = document.querySelector('#btn-right2');

let itemsSlider2 = document.querySelectorAll(".slider-section2");
let numItems2 = itemsSlider2.length;
let widthSlider2 = (numItems2*100)+"%";
slider2.style.width = widthSlider2;

let sliderSection2 = document.querySelectorAll(".slider-section2");
let sliderSectionLast2 = sliderSection2[sliderSection2.length-1];

slider2.insertAdjacentElement('afterbegin', sliderSectionLast2);

if (numItems2==1) {
	slider2.style.marginLeft = "0%";
}else if (numItems2==2) {
	sliderSection2 = document.querySelectorAll(".slider-section2");
	sliderSectionLast2 = sliderSection2[sliderSection2.length-1];
	slider2.insertAdjacentElement('afterbegin', sliderSectionLast2);
	slider2.style.marginLeft = "0%";
	function Next2() {
		let sliderSectionFirst2 = document.querySelectorAll(".slider-section2")[0];
		slider2.style.marginLeft = "-100%";
		slider2.style.transition = "all 0.5s";
		setTimeout(function() {
			slider2.style.transition ="none";
			slider2.insertAdjacentElement('beforeend', sliderSectionFirst2);
			slider2.style.marginLeft = "0%";
		}, 500);
	}
}else{
	function Next2() {
		let sliderSectionFirst2 = document.querySelectorAll(".slider-section2")[0];
		slider2.style.marginLeft = "-200%";
		slider2.style.transition = "all 0.5s";
		setTimeout(function() {
			slider2.style.transition ="none";
			slider2.insertAdjacentElement('beforeend', sliderSectionFirst2);
			slider2.style.marginLeft = "-100%";
		}, 500);
	}
}

if (numItems2==1) {
	slider2.style.marginLeft = "0%";
}else{
	function Prev2() {
		let sliderSection2 = document.querySelectorAll(".slider-section2");
		let sliderSectionLast2 = sliderSection2[sliderSection2.length-1];
		slider2.style.marginLeft = "0";
		slider2.style.transition = "all 0.5s";
		setTimeout(function() {
			slider2.style.transition ="none";
			slider2.insertAdjacentElement('afterbegin', sliderSectionLast2);
			slider2.style.marginLeft = "-100%";
		}, 500);
	}
}

setInterval(function() {
	Next2();
}, 4000);

btnLeft2.addEventListener('click', function() {
	Prev2();
});
btnRight2.addEventListener('click', function() {
	Next2();
});

/*############### SLIDER INFERIOR - Termina ###############*/