// PantallaPausa - Menú de pausa con controles de audio
class PantallaPausa {
  GestorSonido gestorSonido;
  GestorJuego gestorJuego;
  
  // Posiciones de sliders
  float sliderX = 300;
  float sliderAncho = 200;
  float sliderAlto = 10;
  
  PantallaPausa(GestorSonido gs, GestorJuego gj) {
    this.gestorSonido = gs;
    this.gestorJuego = gj;
  }
  
  void renderizar() {
    pushStyle();
    fill(0, 0, 0, 180);
    rect(0, 0, width, height);
    
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(60);
    text("PAUSA", width/2, 150);
    
    textSize(20);
    fill(200);
    text("Presiona P o ESC para continuar", width/2, 220);
    
    renderizarSlider("Volumen General", gestorSonido.volumenGeneral, 320);
    renderizarSlider("Música", gestorSonido.volumenMusica, 420);
    renderizarSlider("Efectos de Sonido", gestorSonido.volumenEfectos, 520);
    
    renderizarBoton("Continuar", width/2, 650);
    renderizarBoton("Menú Principal", width/2, 720);
    
    popStyle();
  }
  
  void renderizarSlider(String nombre, float valor, float y) {
    pushStyle();
    
    fill(255);
    textAlign(LEFT, CENTER);
    textSize(18);
    text(nombre, sliderX - 20, y - 30);
    
    fill(100);
    rect(sliderX, y, sliderAncho, sliderAlto, 5);
    
    fill(100, 200, 255);
    rect(sliderX, y, sliderAncho * valor, sliderAlto, 5);
    
    float circleX = sliderX + sliderAncho * valor;
    fill(255);
    stroke(100, 200, 255);
    strokeWeight(3);
    ellipse(circleX, y + sliderAlto/2, 20, 20);
    
    noStroke();
    textAlign(RIGHT, CENTER);
    textSize(16);
    fill(200);
    text(int(valor * 100) + "%", sliderX + sliderAncho + 50, y);
    
    popStyle();
  }
  
  void renderizarBoton(String texto, float x, float y) {
    pushStyle();
    float ancho = 250;
    float alto = 50;
    
    rectMode(CENTER);
    if (mouseX > x - ancho/2 && mouseX < x + ancho/2 &&
        mouseY > y - alto/2 && mouseY < y + alto/2) {
      fill(100, 220, 255);
    } else {
      fill(70, 150, 220);
    }
    rect(x, y, ancho, alto, 10);
    
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(22);
    text(texto, x, y);
    popStyle();
  }
  
  void manejarClickMouse() {
    // Botón Continuar
    if (mouseX > width/2 - 125 && mouseX < width/2 + 125 &&
        mouseY > 625 && mouseY < 675) {
      gestorJuego.reanudarJuego();
    }
    
    // Botón Menú
    if (mouseX > width/2 - 125 && mouseX < width/2 + 125 &&
        mouseY > 695 && mouseY < 745) {
      gestorJuego.volverAlMenuDesdePausa();
    }
    
    manejarSliders();
  }
  
  void manejarSliders() {
    float[] posicionesY = {320, 420, 520};
    
    for (int i = 0; i < 3; i++) {
      float y = posicionesY[i];
      if (mouseY > y - 10 && mouseY < y + 20) {
        if (mouseX > sliderX && mouseX < sliderX + sliderAncho) {
          float valor = (mouseX - sliderX) / sliderAncho;
          valor = constrain(valor, 0, 1);
          
          if (i == 0) {
            gestorSonido.establecerVolumenGeneral(valor);
          } else if (i == 1) {
            gestorSonido.establecerVolumenMusica(valor);
          } else if (i == 2) {
            gestorSonido.establecerVolumenEfectos(valor);
          }
        }
      }
    }
  }
}
