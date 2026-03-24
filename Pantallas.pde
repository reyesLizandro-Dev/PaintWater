// Pantallas de Victoria, Derrota y Nivel Completado
class PantallaVictoria {
  void renderizar() {
    pushStyle();
    background(20, 30, 60);
    
    for (int i = 0; i < 50; i++) {
      float estrellaX = (millis() * 0.01 + i * 123.4) % width;
      float estrellaY = (i * 234.5) % height;
      float brillo = 200 + sin(millis() * 0.002 + i) * 55;
      fill(brillo);
      ellipse(estrellaX, estrellaY, 3, 3);
    }
    
    fill(100, 255, 200);
    textAlign(CENTER, CENTER);
    textSize(70);
    text("¡VICTORIA!", width/2, height/2 - 180);
    
    textSize(30);
    fill(150, 255, 220);
    text("Has salvado a la Princesa del Agua", width/2, height/2 - 80);
    text("y purificado el reino de Aguamarina", width/2, height/2 - 40);
    
    textSize(24);
    fill(100, 200, 255);
    text("Pero recuerda...", width/2, height/2 + 20);
    text("En el mundo real, TÚ eres el héroe que", width/2, height/2 + 60);
    text("puede cuidar y proteger el agua cada día.", width/2, height/2 + 95);
    
    textSize(20);
    fill(200, 220, 255);
    text("Cierra la llave de agua cuando no lo uses", width/2, height/2 + 150);
    text("  No tires basura al agua", width/2, height/2 + 180);
    text("Cada gota cuenta", width/2, height/2 + 210);
    
    textSize(18);
    fill(200);
    text("Presiona ESPACIO para volver al menú", width/2, height - 80);
    popStyle();
  }
}

class PantallaDerrota {
  void renderizar(int nivel) {
    pushStyle();
    background(40, 20, 20);
    
    for (int i = 0; i < 30; i++) {
      float toxX = (millis() * 0.02 + i * 87.3) % width;
      float toxY = (millis() * 0.015 + i * 134.7) % height;
      float alpha = 100 + sin(millis() * 0.003 + i) * 50;
      fill(100, 50, 50, alpha);
      ellipse(toxX, toxY, 20, 20);
    }
    
    fill(255, 100, 100);
    textAlign(CENTER, CENTER);
    textSize(60);
    text("DERROTA", width/2, height/2 - 150);
    
    textSize(28);
    fill(255, 150, 150);
    text("La princesa ha sido infectada...", width/2, height/2 - 50);
    text("Las toxinas la han alcanzado", width/2, height/2 - 10);
    text("y el agua permanece contaminada.", width/2, height/2 + 30);
    
    textSize(22);
    fill(255, 200, 200);
    text("Nivel alcanzado: " + nivel, width/2, height/2 + 100);
    
    textSize(18);
    fill(200);
    text("R - Reintentar nivel | M - Menú principal", width/2, height - 100);
    popStyle();
  }
}

class PantallaNivelCompleto {
  void renderizar(int nivelCompletado) {
    pushStyle();
    background(20, 40, 60);
    
    fill(100, 200, 255, 200 + sin(millis() * 0.003) * 55);
    textAlign(CENTER, CENTER);
    textSize(60);
    text("¡Nivel " + nivelCompletado + " Completado!", width/2, height/2 - 100);
    
    textSize(24);
    fill(150, 220, 255);
    text("Has purificado esta sección del reino", width/2, height/2 - 20);
    text("pero aún queda trabajo por hacer...", width/2, height/2 + 20);
    
    textSize(28);
    fill(100, 255, 200);
    text("Siguiente nivel: " + (nivelCompletado + 1), width/2, height/2 + 100);
    
    textSize(18);
    fill(200, 220, 255, 150 + sin(millis() * 0.005) * 105);
    text("Presiona ESPACIO para continuar", width/2, height - 100);
    popStyle();
  }
}
