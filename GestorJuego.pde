// GestorJuego - Controla el flujo del juego
class GestorJuego {
  final int MENU = 0;
  final int HISTORIA = 1;
  final int JUGANDO = 2;
  final int VICTORIA = 3;
  final int DERROTA = 4;
  final int NIVEL_COMPLETO = 5;
  final int PAUSA = 6;

  int estadoActual;
  int nivelActual;
  final int MAX_NIVELES = 5;
  boolean juegoPausado = false;

  PantallaMenu pantallaMenu;
  PantallaHistoria pantallaHistoria;
  PantallaJuego pantallaJuego;
  PantallaVictoria pantallaVictoria;
  PantallaDerrota pantallaDerrota;
  PantallaNivelCompleto pantallaNivelCompleto;
  SistemaParticulas sistemaParticulas;
  GestorSonido gestorSonido;
  GestorSprites gestorSprites;
  PantallaPausa pantallaPausa;

  int tiempoInicioHistoria;
  final int DURACION_HISTORIA = 30000;

  GestorJuego(GestorSonido gs, GestorSprites gsp) {
    estadoActual = MENU;
    nivelActual = 1;
    gestorSonido = gs;
    gestorSprites = gsp;

    pantallaMenu = new PantallaMenu(gestorSprites);
    pantallaHistoria = new PantallaHistoria();
    pantallaVictoria = new PantallaVictoria();
    pantallaDerrota = new PantallaDerrota();
    pantallaNivelCompleto = new PantallaNivelCompleto();
    sistemaParticulas = new SistemaParticulas(gestorSprites);
    pantallaPausa = new PantallaPausa(gestorSonido, this);

    gestorSonido.reproducirMusicaMenu();
  }

  void actualizar() {
    sistemaParticulas.actualizar();

    if (estadoActual == JUGANDO && pantallaJuego != null) {
      pantallaJuego.actualizar();

      if (pantallaJuego.estaNivelCompleto()) {
        if (nivelActual >= MAX_NIVELES) {
          estadoActual = VICTORIA;
          gestorSonido.reproducirMusicaVictoria();
        } else {
          estadoActual = NIVEL_COMPLETO;
          gestorSonido.reproducirSonidoNivelCompleto();
        }
      }

      if (pantallaJuego.estaJuegoTerminado()) {
        estadoActual = DERROTA;
        gestorSonido.reproducirSonidoGameOver();
        gestorSonido.detenerTodasLasMusicas();
      }
    }
  }

  void renderizar() {
    background(20, 20, 40);

    switch(estadoActual) {
    case MENU:
      pantallaMenu.renderizar();
      break;
    case HISTORIA:
      pantallaHistoria.renderizar(nivelActual);
      if (millis() - tiempoInicioHistoria > DURACION_HISTORIA) {
        empezarNivel(nivelActual);
      } else {
        float progreso = (float)(millis() - tiempoInicioHistoria) / DURACION_HISTORIA;
        mostrarBarraProgreso(progreso);
      }
      break;
    case JUGANDO:
      if (pantallaJuego != null) {
        pantallaJuego.renderizar();
      }
      break;
    case VICTORIA:
      pantallaVictoria.renderizar();
      break;
    case DERROTA:
      pantallaDerrota.renderizar(nivelActual);
      break;
    case NIVEL_COMPLETO:
      pantallaNivelCompleto.renderizar(nivelActual);
      break;
    case PAUSA:
      if (pantallaJuego != null) {
        pantallaJuego.renderizar();
      }
      pantallaPausa.renderizar();
      break;
    }

    sistemaParticulas.renderizar();
  }

  void mostrarBarraProgreso(float progreso) {
    pushStyle();
    fill(100, 200, 255, 100);
    noStroke();
    rectMode(CORNER);
    rect(width/2 - 200, height - 60, 400 * progreso, 10, 5);

    noFill();
    stroke(100, 200, 255);
    strokeWeight(2);
    rect(width/2 - 200, height - 60, 400, 10, 5);

    fill(150, 200, 255);
    textAlign(CENTER);
    textSize(14);
    text("Presiona ESPACIO para saltar", width/2, height - 30);
    popStyle();
  }

  void empezarJuego() {
    nivelActual = 1;
    tiempoInicioHistoria = millis();
    estadoActual = HISTORIA;
  }

  void empezarNivel(int nivel) {
    nivelActual = nivel;
    pantallaJuego = new PantallaJuego(nivel, sistemaParticulas, gestorSonido, gestorSprites);
    estadoActual = JUGANDO;
    gestorSonido.reproducirMusicaJuego();
  }

  void siguienteNivel() {
    nivelActual++;
    tiempoInicioHistoria = millis();
    estadoActual = HISTORIA;
  }

  void reiniciarNivel() {
    empezarNivel(nivelActual);
  }

  void volverAlMenu() {
    estadoActual = MENU;
    nivelActual = 1;
    gestorSonido.reproducirMusicaMenu();
  }

  void manejarClickMouse() {
    if (estadoActual == PAUSA) {
      pantallaPausa.manejarClickMouse();
      return;
    }
    if (estadoActual == MENU) {
      if (pantallaMenu.botonPresionado()) {
        empezarJuego();
      }
    }
  }

  void manejarTeclaPresionada() {
    if (key == 'p' || key == 'P' || key == ESC) {
      key = 0;
      if (estadoActual == JUGANDO) {
        pausarJuego();
      } else if (estadoActual == PAUSA) {
        reanudarJuego();
      }
      return;
    }

    if (estadoActual == PAUSA) {
      if (key == 'm' || key == 'M') {
        volverAlMenuDesdePausa();
      }
      return;
    }
    
    if (estadoActual == JUGANDO && pantallaJuego != null) {
      pantallaJuego.manejarTeclaPresionada();
    } else if (estadoActual == HISTORIA && key == ' ') {
      empezarNivel(nivelActual);
    } else if (estadoActual == VICTORIA && key == ' ') {
      volverAlMenu();
    } else if (estadoActual == DERROTA) {
      if (key == 'r' || key == 'R') {
        reiniciarNivel();
      } else if (key == 'm' || key == 'M') {
        volverAlMenu();
      }
    } else if (estadoActual == NIVEL_COMPLETO && key == ' ') {
      siguienteNivel();
    }
  }

  void manejarTeclaLiberada() {
    if (estadoActual == JUGANDO && pantallaJuego != null) {
      pantallaJuego.manejarTeclaLiberada();
    }
  }
  
  void pausarJuego() {
    if (pantallaJuego != null && pantallaJuego.jugador != null) {
      pantallaJuego.jugador.detenerMovimiento();
    }
    estadoActual = PAUSA;
    juegoPausado = true;
  }

  void reanudarJuego() {
    estadoActual = JUGANDO;
    juegoPausado = false;
  }

  void volverAlMenuDesdePausa() {
    estadoActual = MENU;
    nivelActual = 1;
    juegoPausado = false;
    gestorSonido.reproducirMusicaMenu();
  }
}
