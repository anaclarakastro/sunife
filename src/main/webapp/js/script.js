// --- Carrossel SUNIFE com pausa ao clicar nas setas ---
let currentSlide = 0;
const slidesContainer = document.querySelector(".slides");
const slides = document.querySelectorAll(".slide");
const totalSlides = slides.length;
const intervalo = 5000; // 5 segundos
let autoSlideAtivo = true; // controla se o carrossel está girando
let autoSlide;

// Função para exibir o slide certo
function mostrarSlide(index) {
  if (index < 0) currentSlide = totalSlides - 1;
  else if (index >= totalSlides) currentSlide = 0;
  else currentSlide = index;

  slidesContainer.style.transform = `translateX(-${currentSlide * 100}%)`;
}

// Inicia o autoplay
function iniciarAutoSlide() {
  autoSlide = setInterval(() => {
    if (autoSlideAtivo) {
      mostrarSlide(currentSlide + 1);
    }
  }, intervalo);
}

// Para o autoplay
function pararAutoSlide() {
  autoSlideAtivo = false;
  clearInterval(autoSlide);
}

// Botões de navegação
document.querySelector(".next").addEventListener("click", () => {
  mostrarSlide(currentSlide + 1);
  pararAutoSlide(); // desativa a rotação automática
});

document.querySelector(".prev").addEventListener("click", () => {
  mostrarSlide(currentSlide - 1);
  pararAutoSlide(); // desativa a rotação automática
});

// Inicia o carrossel automaticamente ao carregar a página
mostrarSlide(currentSlide);
iniciarAutoSlide();
