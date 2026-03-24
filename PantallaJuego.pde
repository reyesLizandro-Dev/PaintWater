// PantallaJuego - Pantalla de juego
class PantallaJuego {
  Jugador jugador;
  Princesa princesa;
  Cuadrado cuadradoJuego;
  ArrayList<Pincho> pinchos;
  SistemaParticulas sistemaParticulas;
  GestorSonido gestorSonido;

  int nivel;
  boolean nivelCompleto;
  boolean juegoTerminado;
  int vidas;
  int contadorPintura;

  PantallaJuego(int nivel, SistemaParticulas sp, GestorSonido gs, GestorSprites gsp) {
    this.nivel = nivel;
    this.nivelCompleto = false;
    this.juegoTerminado = false;
    this.vidas = 3;
    this.sistemaParticulas = sp;
    this.gestorSonido = gs;
    this.contadorPintura = 0;

    // Crear componentes
    cuadradoJuego = new Cuadrado(width/2, height/2, 500);
    jugador = new Jugador(cuadradoJuego, gestorSonido, gsp);
    princesa = new Princesa(width/2, height/2, gsp);

    // Crear pinchos según el nivel
    pinchos = new ArrayList<Pincho>();
    configurarNivel(nivel, gsp);
  }

  void configurarNivel(int nivel, GestorSprites gsp) {
    pinchos.clear();

    switch(nivel) {
    case 1: // 4 pinchos fijos
      pinchos.add(new Pincho(0, 0.7, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.5, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.3, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.6, cuadradoJuego, gsp));
      jugador.establecerVelocidad(0.008);
      break;

    case 2: // 6 pinchos
      pinchos.add(new Pincho(0, 0.2, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.8, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.3, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.7, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.4, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.6, cuadradoJuego, gsp));
      jugador.establecerVelocidad(0.009);
      break;

    case 3: // 8 pinchos, más rápido
      pinchos.add(new Pincho(0, 0.15, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.5, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.85, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.3, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.7, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.4, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.9, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.2, cuadradoJuego, gsp));
      jugador.establecerVelocidad(0.010);
      break;

    case 4: // 10 pinchos
      pinchos.add(new Pincho(0, 0.1, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.4, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.7, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.2, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.5, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.8, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.3, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.6, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.25, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.75, cuadradoJuego, gsp));
      jugador.establecerVelocidad(0.011);
      break;

    case 5: // 12 pinchos, nivel final
      pinchos.add(new Pincho(0, 0.1, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.35, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.6, cuadradoJuego, gsp));
      pinchos.add(new Pincho(0, 0.85, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.2, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.5, cuadradoJuego, gsp));
      pinchos.add(new Pincho(1, 0.8, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.15, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.45, cuadradoJuego, gsp));
      pinchos.add(new Pincho(2, 0.75, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.3, cuadradoJuego, gsp));
      pinchos.add(new Pincho(3, 0.7, cuadradoJuego, gsp));
      jugador.establecerVelocidad(0.012);
      break;
    }
  }

  void actualizar() {
    jugador.actualizar();

    // Pintar sección actual
    if (!jugador.estaSaltando) {
      boolean pintado = cuadradoJuego.pintarSeccion(jugador.ladoActual, jugador.posicionEnLado);

      // Reproducir sonido de pintura ocasionalmente
      if (pintado) {
        contadorPintura++;
        if (contadorPintura % 5 == 0) {
          gestorSonido.reproducirSonidoPintura();
        }
      }

      // Crear partículas cuando pinta
      if (frameCount % 3 == 0) {
        sistemaParticulas.agregarParticulaPintura(jugador.x, jugador.y);
      }
    }

    // Verificar colisiones con pinchos
    if (!jugador.estaSaltando && !jugador.invencible) {
      for (Pincho pincho : pinchos) {
        if (pincho.verificarColision(jugador)) {
          vidas--;
          gestorSonido.reproducirSonidoExplosion();

          if (vidas <= 0) {
            juegoTerminado = true;
          } else {
            sistemaParticulas.agregarExplosion(jugador.x, jugador.y, color(58, 107, 195));
            jugador.reiniciar();
          }
          break;
        }
      }
    }

    // Verificar nivel completado
    if (cuadradoJuego.estaCompletamentePintado()) {
      nivelCompleto = true;
      princesa.liberar();
    }
  }

  void renderizar() {
    PImage fondoJuego = gestorSprites.obtenerFondoJuego();
    if (fondoJuego != null) {
      gestorSprites.dibujarFondo(fondoJuego);
    }
    cuadradoJuego.renderizar();

    for (Pincho pincho : pinchos) {
      pincho.renderizar();
    }

    princesa.renderizar();
    jugador.renderizar();

    renderizarHUD();
  }

  void renderizarHUD() {
    pushStyle();
    fill(255);
    textAlign(LEFT, TOP);
    textSize(20);
    text("Nivel: " + nivel, 20, 20);
    text("Progreso: " + cuadradoJuego.obtenerContadorPintado() + "/" + cuadradoJuego.obtenerTotalSecciones(), 20, 50);

    // Vidas
    text("Vidas: ", 20, 80);
    for (int i = 0; i < vidas; i++) {
      fill(255, 100, 100);
      rect(90 + i * 30, 80, 20, 20);
    }
    popStyle();
  }

  void manejarTeclaPresionada() {
    jugador.manejarTeclaPresionada();
  }

  void manejarTeclaLiberada() {
    jugador.manejarTeclaLiberada();
  }

  boolean estaNivelCompleto() {
    return nivelCompleto;
  }

  boolean estaJuegoTerminado() {
    return juegoTerminado;
  }
}
