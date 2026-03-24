// Jugador - Personaje del jugador
class Jugador {
  float x, y;
  float tamano;
  int ladoActual;
  float posicionEnLado;
  float velocidad;
  
  boolean estaSaltando;
  float progresoSalto;
  float alturaSalto;
  float velocidadSalto;
  
  boolean wPresionada, sPresionada, arribaPresionada, abajoPresionada;
  
  boolean invencible;
  int tiempoInvencibilidad;
  int duracionInvencibilidad;
  
  Cuadrado cuadradoJuego;
  GestorSonido gestorSonido;
  GestorSprites gestorSprites;
  
  Jugador(Cuadrado cuadrado, GestorSonido gs, GestorSprites gsp) {
    this.cuadradoJuego = cuadrado;
    this.gestorSonido = gs;
    this.gestorSprites = gsp;
    this.tamano = 24;
    this.ladoActual = 0;
    this.posicionEnLado = 0.25;
    this.velocidad = 0.008;
    this.alturaSalto = 50;
    this.velocidadSalto = 0.05;
    this.estaSaltando = false;
    this.progresoSalto = 0;
    actualizarPosicion();
    
    this.invencible = false;
    this.tiempoInvencibilidad = 0;
    this.duracionInvencibilidad = 1000;
  }
  
  void establecerVelocidad(float nuevaVelocidad) {
    this.velocidad = nuevaVelocidad;
  }
  
  void actualizar() {
    if (invencible) {
      if (millis() - tiempoInvencibilidad > duracionInvencibilidad) {
        invencible = false;
      }
      return;
    }
    
    if (wPresionada || arribaPresionada) {
      posicionEnLado += velocidad;
      if (posicionEnLado > 1) {
        posicionEnLado -= 1;
        ladoActual = (ladoActual + 1) % 4;
      }
    }
    if (sPresionada || abajoPresionada) {
      posicionEnLado -= velocidad;
      if (posicionEnLado < 0) {
        posicionEnLado += 1;
        ladoActual = (ladoActual - 1 + 4) % 4;
      }
    }
    
    if (estaSaltando) {
      progresoSalto += velocidadSalto;
      if (progresoSalto >= 1) {
        progresoSalto = 0;
        estaSaltando = false;
      }
    }
    
    actualizarPosicion();
  }
  
  void actualizarPosicion() {
    float mitadTamano = cuadradoJuego.tamano / 2;
    float desplazamiento = 23;
    
    float desplazamientoSalto = 0;
    if (estaSaltando) {
      desplazamientoSalto = sin(progresoSalto * PI) * alturaSalto;
    }
    
    if (ladoActual == 0) {
      x = cuadradoJuego.x - mitadTamano + posicionEnLado * cuadradoJuego.tamano;
      y = cuadradoJuego.y - mitadTamano + desplazamiento + desplazamientoSalto;
    } else if (ladoActual == 1) {
      x = cuadradoJuego.x + mitadTamano - desplazamiento - desplazamientoSalto;
      y = cuadradoJuego.y - mitadTamano + posicionEnLado * cuadradoJuego.tamano;
    } else if (ladoActual == 2) {
      x = cuadradoJuego.x + mitadTamano - posicionEnLado * cuadradoJuego.tamano;
      y = cuadradoJuego.y + mitadTamano - desplazamiento - desplazamientoSalto;
    } else {
      x = cuadradoJuego.x - mitadTamano + desplazamiento + desplazamientoSalto;
      y = cuadradoJuego.y + mitadTamano - posicionEnLado * cuadradoJuego.tamano;
    }
  }
  
  void renderizar() {
    PImage sprite = gestorSprites.obtenerSpriteJugador(estaSaltando);
    
    if (invencible && (millis() / 200) % 2 == 0) {
      return;
    }
    
    if (sprite != null) {
      float rotacionSprite = 0;
      if (ladoActual == 1) {
        rotacionSprite = HALF_PI;
      } else if (ladoActual == 2) {
        rotacionSprite = PI;
      } else if (ladoActual == 3) {
        rotacionSprite = -HALF_PI;
      }
      
      gestorSprites.dibujarSprite(sprite, x, y, tamano, tamano, rotacionSprite);
    } else {
      pushStyle();
      fill(255, 100, 100);
      stroke(200, 50, 50);
      strokeWeight(2);
      rectMode(CENTER);
      rect(x, y, 20, 20);
      
      if (estaSaltando) {
        noFill();
        stroke(255, 150, 150, 100);
        strokeWeight(1);
        rect(x, y, 25, 25);
      }
      popStyle();
    }
  }
  
  void manejarTeclaPresionada() {
    if (key == 'w' || key == 'W') wPresionada = true;
    if (key == 's' || key == 'S') sPresionada = true;
    if (keyCode == UP) arribaPresionada = true;
    if (keyCode == DOWN) abajoPresionada = true;
    
    if (key == ' ' && !estaSaltando) {
      estaSaltando = true;
      progresoSalto = 0;
      gestorSonido.reproducirSonidoSalto();
    }
  }
  
  void manejarTeclaLiberada() {
    if (key == 'w' || key == 'W') wPresionada = false;
    if (key == 's' || key == 'S') sPresionada = false;
    if (keyCode == UP) arribaPresionada = false;
    if (keyCode == DOWN) abajoPresionada = false;
  }
  
  void detenerMovimiento() {
    wPresionada = false;
    sPresionada = false;
    arribaPresionada = false;
    abajoPresionada = false;
  }
  
  void reiniciar() {
    ladoActual = 0;
    posicionEnLado = 0.25;
    estaSaltando = false;
    progresoSalto = 0;
    
    invencible = true;
    tiempoInvencibilidad = millis();
  
    actualizarPosicion();
  }
}
