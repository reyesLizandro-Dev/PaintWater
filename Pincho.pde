// Pincho - Obstáculo pincho
class Pincho {
  int lado;
  float posicion;
  float tamano;
  Cuadrado cuadradoJuego;
  GestorSprites gestorSprites;
  float x, y;
  float rotacion;
  
  Pincho(int lado, float posicion, Cuadrado cuadrado, GestorSprites gsp) {
    this.lado = lado;
    this.posicion = posicion;
    this.tamano = 30; // Más grande para sprites
    this.cuadradoJuego = cuadrado;
    this.gestorSprites = gsp;
    calcularPosicion();
  }
  
  void calcularPosicion() {
    float mitadTamano = cuadradoJuego.tamano / 2;
    float desplazamiento = 19;
    
    if (lado == 0) {
      x = cuadradoJuego.x - mitadTamano + posicion * cuadradoJuego.tamano;
      y = cuadradoJuego.y - mitadTamano + desplazamiento;
      rotacion = 0;
    } else if (lado == 1) {
      x = cuadradoJuego.x + mitadTamano - desplazamiento;
      y = cuadradoJuego.y - mitadTamano + posicion * cuadradoJuego.tamano;
      rotacion = HALF_PI;
    } else if (lado == 2) {
      x = cuadradoJuego.x + mitadTamano - posicion * cuadradoJuego.tamano;
      y = cuadradoJuego.y + mitadTamano - desplazamiento;
      rotacion = PI;
    } else {
      x = cuadradoJuego.x - mitadTamano + desplazamiento;
      y = cuadradoJuego.y + mitadTamano - posicion * cuadradoJuego.tamano;
      rotacion = -HALF_PI;
    }
  }
  
  void renderizar() {
    PImage spritePincho = gestorSprites.obtenerSpritePincho();
    
    if (spritePincho != null) {
      // Usar sprite con rotación
      gestorSprites.dibujarSprite(spritePincho, x, y, tamano, tamano, rotacion);
    } else {
      // Dibujar pincho geométrico
      pushStyle();
      fill(200, 50, 50);
      stroke(150, 30, 30);
      strokeWeight(2);
      
      pushMatrix();
      translate(x, y);
      rotate(rotacion);
      
      // Sombra
      fill(0, 0, 0, 50);
      noStroke();
      triangle(-15/2 - 1, -15/3 + 2,
               15/2 - 1, -15/3 + 2,
               -1, 15 + 2);
      
      // Pincho
      fill(200, 50, 50);
      stroke(150, 30, 30);
      strokeWeight(2);
      triangle(-15/2, -15/3,
               15/2, -15/3,
               0, 15);
      
      // Brillo
      fill(255, 100, 100, 150);
      noStroke();
      triangle(-15/4, -15/6,
               15/4, -15/6,
               0, 15/2);
      
      popMatrix();
      popStyle();
    }
  }
  
  boolean verificarColision(Jugador jugador) {
    if (jugador.ladoActual == lado) {
      float distancia = abs(jugador.posicionEnLado - posicion);
      return distancia < 0.025;
    }
    return false;
  }
}
