// SistemaAnimacion - Maneja animaciones de sprites
class SistemaAnimacion {
  PImage spritesheet;
  int frameAncho;
  int frameAlto;
  int frameActual;
  int totalFrames;
  float velocidadAnimacion; // frames por segundo
  float tiempoUltimoFrame;
  
  PImage[] frames;
  
  SistemaAnimacion(PImage spritesheet, int frameAncho, int frameAlto, int totalFrames, float fps) {
    this.spritesheet = spritesheet;
    this.frameAncho = frameAncho;
    this.frameAlto = frameAlto;
    this.totalFrames = totalFrames;
    this.velocidadAnimacion = 1000.0 / fps; // convertir FPS a milisegundos
    this.frameActual = 0;
    this.tiempoUltimoFrame = millis();
    
    cargarFrames();
  }
  
  void cargarFrames() {
    frames = new PImage[totalFrames];
    int columnas = spritesheet.width / frameAncho;
    
    for (int i = 0; i < totalFrames; i++) {
      int x = (i % columnas) * frameAncho;
      int y = (i / columnas) * frameAlto;
      frames[i] = spritesheet.get(x, y, frameAncho, frameAlto);
    }
  }
  
  void actualizar() {
    if (millis() - tiempoUltimoFrame > velocidadAnimacion) {
      frameActual = (frameActual + 1) % totalFrames;
      tiempoUltimoFrame = millis();
    }
  }
  
  PImage obtenerFrameActual() {
    return frames[frameActual];
  }
  
  void reiniciar() {
    frameActual = 0;
    tiempoUltimoFrame = millis();
  }
}

// GestorAnimaciones - Maneja múltiples animaciones por personaje
class GestorAnimaciones {
  HashMap<String, SistemaAnimacion> animaciones;
  String animacionActual;
  
  GestorAnimaciones() {
    animaciones = new HashMap<String, SistemaAnimacion>();
    animacionActual = "";
  }
  
  void agregarAnimacion(String nombre, SistemaAnimacion animacion) {
    animaciones.put(nombre, animacion);
    if (animacionActual.equals("")) {
      animacionActual = nombre;
    }
  }
  
  void cambiarAnimacion(String nombre) {
    if (animaciones.containsKey(nombre) && !animacionActual.equals(nombre)) {
      animacionActual = nombre;
      animaciones.get(nombre).reiniciar();
    }
  }
  
  void actualizar() {
    if (animaciones.containsKey(animacionActual)) {
      animaciones.get(animacionActual).actualizar();
    }
  }
  
  PImage obtenerFrameActual() {
    if (animaciones.containsKey(animacionActual)) {
      return animaciones.get(animacionActual).obtenerFrameActual();
    }
    return null;
  }
}
