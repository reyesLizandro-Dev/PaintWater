// GestorSprites - Maneja la carga y gestión de sprites
class GestorSprites {
  // Sprites del jugador
  PImage spriteJugador;
  PImage spriteJugadorSaltando;
  
  // Sprites de la princesa
  PImage spritePrincesa;
  PImage spritePrincesaLibre;
  
  // Sprites de obstáculos
  PImage spritePincho;
  PImage spriteJaula;
  
  // Fondos y decoración
  PImage fondoMenu;
  PImage fondoJuego;
  PImage particulaAgua;
  
  // Control de sprites cargados
  boolean spritesDisponibles = false;
  boolean usarSprites = true;
  
  PApplet app;
  
  GestorSprites(PApplet app) {
    this.app = app;
    cargarSprites();
  }
  
  void cargarSprites() {
    println("Cargando sprites...");
    
    try {
      // Intentar cargar sprites del jugador
      try {
        spriteJugador = app.loadImage("jugador.png");
        println("Sprite jugador cargado");
      } catch (Exception e) {
        println("x jugador.png no encontrado");
      }
      
      try {
        spriteJugadorSaltando = app.loadImage("jugador_saltando.png");
        println("Sprite jugador saltando cargado");
      } catch (Exception e) {
        println("x jugador_saltando.png no encontrado - usando jugador normal");
        spriteJugadorSaltando = spriteJugador;
      }
      
      // Intentar cargar sprites de la princesa
      try {
        spritePrincesa = app.loadImage("princesa.png");
        println("Sprite princesa cargado");
      } catch (Exception e) {
        println("x princesa.png no encontrado");
      }
      
      try {
        spritePrincesaLibre = app.loadImage("princesa_libre.png");
        println("Sprite princesa libre cargado");
      } catch (Exception e) {
        println("x princesa_libre.png no encontrado - usando princesa normal");
        spritePrincesaLibre = spritePrincesa;
      }
      
      // Intentar cargar sprites de obstáculos
      try {
        spritePincho = app.loadImage("pincho.png");
        println("Sprite pincho cargado");
      } catch (Exception e) {
        println("x pincho.png no encontrado");
      }
      
      try {
        spriteJaula = app.loadImage("jaula.png");
        println("Sprite jaula cargado");
      } catch (Exception e) {
        println("x jaula.png no encontrado");
      }
      
      // Intentar cargar fondos
      try {
        fondoMenu = app.loadImage("fondo_menu.png");
        println("Fondo menú cargado");
      } catch (Exception e) {
        println("x fondo_menu.png no encontrado");
      }
      
      try {
        fondoJuego = app.loadImage("fondo_juego.png");
        println("Fondo juego cargado");
      } catch (Exception e) {
        println("x fondo_juego.png no encontrado");
      }
      
      try {
        particulaAgua = app.loadImage("particula_agua.png");
        println("Sprite partícula agua cargado");
      } catch (Exception e) {
        println("x particula_agua.png no encontrado");
      }
      
      // Verificar si hay al menos algunos sprites
      if (spriteJugador != null || spritePrincesa != null || spritePincho != null) {
        spritesDisponibles = true;
        println("\nSistema de sprites activado");
      } else {
        println("\nx No se encontraron sprites - usando formas geométricas");
      }
      
    } catch (Exception e) {
      println("Error al cargar sprites: " + e.getMessage());
      spritesDisponibles = false;
    }
  }
  
  // Dibujar sprite con rotación y escala
  void dibujarSprite(PImage sprite, float x, float y, float ancho, float alto, float rotacion) {
    if (sprite != null && usarSprites) {
      pushMatrix();
      pushStyle();
      imageMode(CENTER);
      translate(x, y);
      rotate(rotacion);
      image(sprite, 0, 0, ancho, alto);
      popStyle();
      popMatrix();
    }
  }
  
  // Dibujar sprite sin rotación
  void dibujarSprite(PImage sprite, float x, float y, float ancho, float alto) {
    if (sprite != null && usarSprites) {
      pushStyle();
      imageMode(CENTER);
      image(sprite, x, y, ancho, alto);
      popStyle();
    }
  }
  
  // Dibujar sprite con flip horizontal
  void dibujarSpriteFlip(PImage sprite, float x, float y, float ancho, float alto, boolean flipX, boolean flipY) {
    if (sprite != null && usarSprites) {
      pushMatrix();
      pushStyle();
      translate(x, y);
      scale(flipX ? -1 : 1, flipY ? -1 : 1);
      imageMode(CENTER);
      image(sprite, 0, 0, ancho, alto);
      popStyle();
      popMatrix();
    }
  }
  
  // Dibujar fondo
  void dibujarFondo(PImage fondo) {
    if (fondo != null && usarSprites) {
      pushStyle();
      imageMode(CORNER);
      image(fondo, 0, 0, width, height);
      popStyle();
    }
  }
  
  // Obtener sprites específicos
  PImage obtenerSpriteJugador(boolean saltando) {
    if (!usarSprites) return null;
    return saltando && spriteJugadorSaltando != null ? spriteJugadorSaltando : spriteJugador;
  }
  
  PImage obtenerSpritePrincesa(boolean liberada) {
    if (!usarSprites) return null;
    return liberada && spritePrincesaLibre != null ? spritePrincesaLibre : spritePrincesa;
  }
  
  PImage obtenerSpritePincho() {
    return usarSprites ? spritePincho : null;
  }
  
  PImage obtenerSpriteJaula() {
    return usarSprites ? spriteJaula : null;
  }
  
  PImage obtenerFondoMenu() {
    return usarSprites ? fondoMenu : null;
  }
  
  PImage obtenerFondoJuego() {
    return usarSprites ? fondoJuego : null;
  }
  
  PImage obtenerParticulaAgua() {
    return usarSprites ? particulaAgua : null;
  }
  
  // Activar/desactivar uso de sprites
  void toggleSprites() {
    usarSprites = !usarSprites;
    println(usarSprites ? "Sprites activados" : "Sprites desactivados");
  }
  
  boolean haySprites() {
    return spritesDisponibles && usarSprites;
  }
}
