/*############### SLIDER SUPERIOR - Inicia ###############*/

const slider = document.querySelector("#slider");
let sliderSection = document.querySelectorAll(".slider-section");
let sliderSectionLast = sliderSection[sliderSection.length-1];

slider.insertAdjacentElement('afterbegin', sliderSectionLast);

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

setInterval(function() {
	Next();
}, 4000);

/*############### SLIDER SUPERIOR - Termina ###############*/


/*############### SLIDER INFERIOR - Inicia ###############*/

const slider2 = document.querySelector("#slider2");
let sliderSection2 = document.querySelectorAll(".slider-section2");
let sliderSectionLast2 = sliderSection2[sliderSection2.length-1];

slider2.insertAdjacentElement('afterbegin', sliderSectionLast2);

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

setInterval(function() {
	Next2();
}, 4000);

/*############### SLIDER INFERIOR - Termina ###############*/