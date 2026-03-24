// Cuadrado - Cuadrado pintable
class Cuadrado {
  float x, y, tamano;
  int seccionesPorLado;
  int totalSecciones;
  boolean[] seccionesPintadas;
  
  Cuadrado(float x, float y, float tamano) {
    this.x = x;
    this.y = y;
    this.tamano = tamano;
    this.seccionesPorLado = 10;
    this.totalSecciones = seccionesPorLado * 4;
    this.seccionesPintadas = new boolean[totalSecciones];
  }
  
  boolean pintarSeccion(int lado, float posicion) {
    int indiceSeccion = lado * seccionesPorLado + int(posicion * seccionesPorLado);
    if (indiceSeccion >= 0 && indiceSeccion < totalSecciones) {
      if (!seccionesPintadas[indiceSeccion]) {
        seccionesPintadas[indiceSeccion] = true;
        return true; // Se pintó algo nuevo
      }
    }
    return false; // Ya estaba pintado
  }
  
  boolean estaCompletamentePintado() {
    for (int i = 0; i < totalSecciones; i++) {
      if (!seccionesPintadas[i]) return false;
    }
    return true;
  }
  
  int obtenerContadorPintado() {
    int contador = 0;
    for (int i = 0; i < totalSecciones; i++) {
      if (seccionesPintadas[i]) contador++;
    }
    return contador;
  }
  
  int obtenerTotalSecciones() {
    return totalSecciones;
  }
  
  void renderizar() {
    float mitadTamano = tamano / 2;
    float longitudSeccion = tamano / seccionesPorLado;
    float anchoBloque = longitudSeccion;
    float altoBloque = 30;
    
    pushStyle();
    strokeWeight(30);
    stroke(100, 100, 100);
    noFill();
    rectMode(CENTER);
    rect(x, y, tamano, tamano);
    
    noStroke();
    fill(50, 150, 255);
    rectMode(CENTER);
    
    for (int lado = 0; lado < 4; lado++) {
      for (int seccion = 0; seccion < seccionesPorLado; seccion++) {
        int indiceSeccion = lado * seccionesPorLado + seccion;
        
        if (seccionesPintadas[indiceSeccion]) {
          float bloqueX, bloqueY;
          
          if (lado == 0) {
            bloqueX = x - mitadTamano + seccion * longitudSeccion + longitudSeccion/2;
            bloqueY = y - mitadTamano;
            rect(bloqueX, bloqueY, anchoBloque, altoBloque);
          } else if (lado == 1) {
            bloqueX = x + mitadTamano;
            bloqueY = y - mitadTamano + seccion * longitudSeccion + longitudSeccion/2;
            rect(bloqueX, bloqueY, altoBloque, anchoBloque);
          } else if (lado == 2) {
            bloqueX = x + mitadTamano - seccion * longitudSeccion - longitudSeccion/2;
            bloqueY = y + mitadTamano;
            rect(bloqueX, bloqueY, anchoBloque, altoBloque);
          } else {
            bloqueX = x - mitadTamano;
            bloqueY = y + mitadTamano - seccion * longitudSeccion - longitudSeccion/2;
            rect(bloqueX, bloqueY, altoBloque, anchoBloque);
          }
        }
      }
    }
    popStyle();
  }
}
