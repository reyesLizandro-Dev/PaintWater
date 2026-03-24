// Princesa
class Princesa {
  float x, y;
  float tamano;
  boolean liberada;
  float tamanoJaula;
  float desplazamientoAnimacion;
  GestorSprites gestorSprites;
  
  Princesa(float x, float y, GestorSprites gsp) {
    this.x = x;
    this.y = y;
    this.tamano = 30; // Más grande para sprites
    this.liberada = false;
    this.tamanoJaula = 40;
    this.desplazamientoAnimacion = 0;
    this.gestorSprites = gsp;
  }
  
  void liberar() {
    liberada = true;
  }
  
  void renderizar() {
    desplazamientoAnimacion = sin(millis() * 0.002) * 2;
    
    // Princesa
    PImage spritePrincesa = gestorSprites.obtenerSpritePrincesa(liberada);
    
    if (spritePrincesa != null) {
      // Usar sprite de princesa
      gestorSprites.dibujarSprite(spritePrincesa, x, y + desplazamientoAnimacion, tamano, tamano);
    } else {
      // Dibujar princesa geométrica
      pushStyle();
      // Vestido
      fill(100, 200, 255);
      noStroke();
      triangle(x - tamano/2, y + tamano/2 + desplazamientoAnimacion,
               x + tamano/2, y + tamano/2 + desplazamientoAnimacion,
               x, y - tamano/4 + desplazamientoAnimacion);
      
      // Cabeza
      fill(255, 220, 200);
      ellipse(x, y - tamano/2 + desplazamientoAnimacion, tamano/2, tamano/2);
      
      // Corona
      fill(255, 215, 0);
      rect(x - tamano/4, y - tamano/1.5 + desplazamientoAnimacion, tamano/2, tamano/8);
      triangle(x - tamano/4, y - tamano/1.5 + desplazamientoAnimacion,
               x, y - tamano/1.2 + desplazamientoAnimacion,
               x + tamano/4, y - tamano/1.5 + desplazamientoAnimacion);
      popStyle();
    }
    
    // Jaula
    if (!liberada) {
      PImage spriteJaula = gestorSprites.obtenerSpriteJaula();
      
      if (spriteJaula != null) {
        // Usar sprite de jaula
        gestorSprites.dibujarSprite(spriteJaula, x, y, tamanoJaula, tamanoJaula);
      } else {
        // Dibujar jaula geométrica
        pushStyle();
        stroke(150, 150, 150);
        strokeWeight(4);
        noFill();
        
        for (int i = 0; i < 6; i++) {
          float barraX = x - tamanoJaula/2 + (i * tamanoJaula/5);
          line(barraX, y - tamanoJaula/2, barraX, y + tamanoJaula/2);
        }
        
        line(x - tamanoJaula/2, y - tamanoJaula/2, x + tamanoJaula/2, y - tamanoJaula/2);
        line(x - tamanoJaula/2, y + tamanoJaula/2, x + tamanoJaula/2, y + tamanoJaula/2);
        popStyle();
      }
    }
    
    
    
    // Brillo mágico si está liberada
    if (liberada) {
      pushStyle();
      noFill();
      stroke(100, 200, 255, 150 + sin(millis() * 0.01) * 105);
      strokeWeight(2);
      ellipse(x, y + desplazamientoAnimacion, tamano * 2, tamano * 2);
      ellipse(x, y + desplazamientoAnimacion, tamano * 2.5, tamano * 2.5);
      popStyle();
    }
  }
}
