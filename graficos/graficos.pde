// Proyecto: Iniciales Animadas - Axel Derfler
// Materia: Proyecto de Implementación de Sitios web Dinámicos
// Autor: Axel Derfler

PImage fondo;       // Imagen de fondo
PImage sticker;     // Imagen extra
float x, y;         // Posición de la elipse
float vx, vy;       // Velocidad de la elipse
color bolaColor;    // Color de la elipse

void setup() {
  size(800, 600);
  
  // Cargar imágenes (poner tus imágenes en la misma carpeta del sketch)
  fondo = loadImage("fondo.jpg");   // Imagen de fondo
  sticker = loadImage("sticker.png"); // Imagen extra
  
  // Inicializar posición y velocidad de la elipse
  x = width/2;
  y = height/2;
  vx = random(3, 6);
  vy = random(3, 6);
  bolaColor = color(random(255), random(255), random(255));
  
  // Configuración básica
  ellipseMode(CENTER);
  strokeWeight(4);
}

void draw() {
  // Parte 3 – Fondo e imágenes
  background(255);
  image(fondo, 0, 0, width, height); // Fondo escalado al tamaño de la ventana
  image(sticker, width-150, 20, 120, 120); // Sticker en esquina superior derecha
  
  // Parte 1 – Iniciales geométricas
  drawIniciales();
  
  // Parte 2 – Animación con rebote
  fill(bolaColor);
  noStroke();
  ellipse(x, y, 50, 50); // Elipse animada
  
  x += vx;
  y += vy;
  
  // Rebote en los bordes
  if (x < 25 || x > width-25) {
    vx *= -1;
  }
  if (y < 25 || y > height-25) {
    vy *= -1;
  }
}

// Función para dibujar tus iniciales con colores azul y amarillo
void drawIniciales() {
  strokeWeight(4);
  
  // Inicial A (azul)
  stroke(0, 102, 204); // Azul
  fill(0, 102, 204, 150);
  line(100, 500, 150, 300); // lado izquierdo
  line(150, 300, 200, 500); // lado derecho
  line(125, 400, 175, 400); // barra horizontal
  
  // Inicial D (amarillo)
  stroke(255, 204, 0); // Amarillo
  fill(255, 204, 0, 150);
  line(250, 300, 250, 500); // línea vertical
  arc(250, 400, 100, 200, -HALF_PI, HALF_PI); // semicírculo derecho
}

// Parte 4 – Interactividad: cambiar color al hacer click
void mousePressed() {
  // Cambia el color y velocidad de la elipse
  bolaColor = color(random(255), random(255), random(255));
  vx = random(2, 7) * (vx>0 ? 1 : -1);
  vy = random(2, 7) * (vy>0 ? 1 : -1);
}
