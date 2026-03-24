// Sistema de Partículas
class SistemaParticulas {
  ArrayList<Particula> particulas;
  GestorSprites gestorSprites;
  
  SistemaParticulas(GestorSprites gsp) {
    particulas = new ArrayList<Particula>();
    gestorSprites = gsp;
  }
  
  void actualizar() {
    for (int i = particulas.size() - 1; i >= 0; i--) {
      Particula p = particulas.get(i);
      p.actualizar();
      if (p.estaMuerta()) {
        particulas.remove(i);
      }
    }
  }
  
  void renderizar() {
    for (Particula p : particulas) {
      p.renderizar();
    }
  }
  
  void agregarParticulaPintura(float x, float y) {
    particulas.add(new Particula(x, y, color(99, 155, 255), 1, gestorSprites));
  }
  
  void agregarExplosion(float x, float y, color c) {
    for (int i = 0; i < 20; i++) {
      particulas.add(new Particula(x, y, c, 2, gestorSprites));
    }
  }
}

class Particula {
  float x, y;
  float vx, vy;
  color c;
  float vida;
  float vidaMaxima;
  float tamano;
  int tipo;
  GestorSprites gestorSprites;
  
  Particula(float x, float y, color c, int tipo, GestorSprites gsp) {
    this.x = x;
    this.y = y;
    this.c = c;
    this.tipo = tipo;
    this.gestorSprites = gsp;
    
    if (tipo == 1) {
      this.vx = random(-1, 1);
      this.vy = random(-2, 0);
      this.vidaMaxima = 30;
      this.tamano = random(3, 6);
    } else {
      float angulo = random(TWO_PI);
      float velocidad = random(2, 5);
      this.vx = cos(angulo) * velocidad;
      this.vy = sin(angulo) * velocidad;
      this.vidaMaxima = 60;
      this.tamano = random(4, 8);
    }
    
    this.vida = vidaMaxima;
  }
  
  void actualizar() {
    x += vx;
    y += vy;
    vy += 0.2;
    vida--;
    
    vx *= 0.98;
    vy *= 0.98;
  }
  
  void renderizar() {
    PImage spriteParticula = gestorSprites.obtenerParticulaAgua();
    float alpha = map(vida, 0, vidaMaxima, 0, 255);
    
    if (spriteParticula != null && tipo == 1) {
      // Usar sprite de partícula de agua
      pushStyle();
      tint(255, alpha);
      gestorSprites.dibujarSprite(spriteParticula, x, y, tamano, tamano);
      noTint();
      popStyle();
    } else {
      // Usar círculo por defecto
      pushStyle();
      fill(red(c), green(c), blue(c), alpha);
      noStroke();
      ellipse(x, y, tamano, tamano);
      popStyle();
    }
  }
  
  boolean estaMuerta() {
    return vida <= 0;
  }
}
