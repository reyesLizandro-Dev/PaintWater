//Reyes Alcaide Lizandro
// PaintWater - Juego completo de salvar a la princesa de agua

import processing.sound.*;

GestorJuego gestorJuego;
GestorSonido gestorSonido;
GestorSprites gestorSprites;

void setup() {
  size(800, 800, P2D);
  // NO hacer la ventana redimensionable para evitar problemas
  gestorSonido = new GestorSonido(this);
  gestorSprites = new GestorSprites(this);
  gestorJuego = new GestorJuego(gestorSonido, gestorSprites);
}

void draw() {
  gestorJuego.actualizar();
  gestorJuego.renderizar();
}

void mousePressed() {
  gestorJuego.manejarClickMouse();
}

void keyPressed() {
  gestorJuego.manejarTeclaPresionada();
}

void keyReleased() {
  gestorJuego.manejarTeclaLiberada();
}
