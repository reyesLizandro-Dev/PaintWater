// PantallaMenu - Pantalla de inicio
class PantallaMenu {
  float botonAncho, botonAlto;
  GestorSprites gestorSprites;
  
  PantallaMenu(GestorSprites gsp) {
    botonAncho = 200;
    botonAlto = 60;
    gestorSprites = gsp;
  }
  
  void renderizar() {
    // Fondo si hay sprite
    if (gestorSprites.obtenerFondoMenu() != null) {
      gestorSprites.dibujarFondo(gestorSprites.obtenerFondoMenu());
    }
    
    // Título con efecto de brillo
    pushStyle();
    fill(100, 200, 255, 200 + sin(millis() * 0.002) * 55);
    textAlign(CENTER, CENTER);
    textSize(80);
    text("PaintWater", width/2, height/2 - 100);
    
    // Subtítulo
    textSize(24);
    fill(150, 200, 255);
    text("Salva a la Princesa de Agua", width/2, height/2 - 30);
    
    // Botón jugar (centrado)
    float botonX = width/2;
    float botonY = height/2 + 80;
    
    rectMode(CENTER);
    if (mouseX > botonX - botonAncho/2 && mouseX < botonX + botonAncho/2 &&
        mouseY > botonY - botonAlto/2 && mouseY < botonY + botonAlto/2) {
      fill(100, 220, 255);
    } else {
      fill(70, 150, 220);
    }
    rect(botonX, botonY, botonAncho, botonAlto, 10);
    
    fill(255);
    textSize(32);
    text("JUGAR", botonX, botonY);
    rectMode(CORNER);
    
    // Instrucciones
    textSize(30);
    fill(230);
    text("WS o ↑↓: Moverte | ESPACIO: Saltar", width/2, height - 80);
    text("Pinta todo el cuadrado sin tocar los pinchos", width/2, height - 50);
    popStyle();
  }
  
  boolean botonPresionado() {
    float botonX = width/2;
    float botonY = height/2 + 80;
    
    return (mouseX > botonX - botonAncho/2 && mouseX < botonX + botonAncho/2 &&
            mouseY > botonY - botonAlto/2 && mouseY < botonY + botonAlto/2);
  }
}
