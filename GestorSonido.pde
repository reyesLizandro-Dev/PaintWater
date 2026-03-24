// GestorSonido - Maneja música y efectos de sonido
class GestorSonido {
  // Música de fondo
  SoundFile musicaMenu;
  SoundFile musicaJuego;
  SoundFile musicaVictoria;
  
  // Efectos de sonido
  SoundFile sonidoSalto;
  SoundFile sonidoExplosion;
  SoundFile sonidoPintura;
  SoundFile sonidoNivelCompleto;
  SoundFile sonidoGameOver;
  
  boolean sonidosActivados = true;
  boolean musicaActivada = true;
  
  // Guardar volúmenes actuales
  float volumenGeneral = 0.5;
  float volumenMusica = 0.5;
  float volumenEfectos = 0.7;
  
  PApplet app;
  
  GestorSonido(PApplet app) {
    this.app = app;
    cargarSonidos();
  }
  
  void cargarSonidos() {
    try {
      try {
        musicaMenu = new SoundFile(app, "musica_menu.mp3");
        musicaJuego = new SoundFile(app, "musica_juego.mp3");
        musicaVictoria = new SoundFile(app, "musica_victoria.mp3");
      } catch (Exception e) {
        println("No se encontraron archivos de música.");
        musicaActivada = false;
      }
      
      try {
        sonidoSalto = new SoundFile(app, "salto.wav");
        sonidoExplosion = new SoundFile(app, "explosion.wav");
        sonidoPintura = new SoundFile(app, "pintura.wav");
        sonidoNivelCompleto = new SoundFile(app, "nivel_completo.wav");
        sonidoGameOver = new SoundFile(app, "game_over.wav");
      } catch (Exception e) {
        println("No se encontraron efectos de sonido.");
        sonidosActivados = false;
      }
    } catch (Exception e) {
      println("Error al cargar sonidos: " + e.getMessage());
      sonidosActivados = false;
      musicaActivada = false;
    }
  }
  
  void reproducirMusicaMenu() {
    detenerTodasLasMusicas();
    if (musicaActivada && musicaMenu != null) {
      musicaMenu.loop();
      musicaMenu.amp(volumenGeneral * volumenMusica);
    }
  }
  
  void reproducirMusicaJuego() {
    if (musicaActivada && musicaJuego != null) {
      if (!musicaJuego.isPlaying()) {
        detenerTodasLasMusicas();
        musicaJuego.loop();
      }
      musicaJuego.amp(volumenGeneral * volumenMusica);
    }
  }
  
  void reproducirMusicaVictoria() {
    detenerTodasLasMusicas();
    if (musicaActivada && musicaVictoria != null) {
      musicaVictoria.loop();
      musicaVictoria.amp(volumenGeneral * volumenMusica);
    }
  }
  
  void detenerTodasLasMusicas() {
    if (musicaActivada) {
      if (musicaMenu != null) musicaMenu.stop();
      if (musicaJuego != null) musicaJuego.stop();
      if (musicaVictoria != null) musicaVictoria.stop();
    }
  }
  
  void reproducirSonidoSalto() {
    if (sonidosActivados && sonidoSalto != null) {
      sonidoSalto.amp(volumenGeneral * volumenEfectos);
      sonidoSalto.play();
    }
  }
  
  void reproducirSonidoExplosion() {
    if (sonidosActivados && sonidoExplosion != null) {
      sonidoExplosion.amp(volumenGeneral * volumenEfectos);
      sonidoExplosion.play();
    }
  }
  
  void reproducirSonidoPintura() {
    if (sonidosActivados && sonidoPintura != null) {
      sonidoPintura.amp(volumenGeneral * volumenEfectos);
      sonidoPintura.play();
    }
  }
  
  void reproducirSonidoNivelCompleto() {
    if (sonidosActivados && sonidoNivelCompleto != null) {
      sonidoNivelCompleto.amp(volumenGeneral * volumenEfectos);
      sonidoNivelCompleto.play();
    }
  }
  
  void reproducirSonidoGameOver() {
    if (sonidosActivados && sonidoGameOver != null) {
      sonidoGameOver.amp(volumenGeneral * volumenEfectos);
      sonidoGameOver.play();
    }
  }
  
  void establecerVolumenGeneral(float vol) {
    volumenGeneral = constrain(vol, 0, 1);
    aplicarVolumenes();
  }
  
  void establecerVolumenMusica(float vol) {
    volumenMusica = constrain(vol, 0, 1);
    aplicarVolumenes();
  }
  
  void establecerVolumenEfectos(float vol) {
    volumenEfectos = constrain(vol, 0, 1);
    aplicarVolumenes();
  }
  
  void aplicarVolumenes() {
    if (musicaActivada) {
      float volFinal = volumenGeneral * volumenMusica;
      if (musicaMenu != null) musicaMenu.amp(volFinal);
      if (musicaJuego != null) musicaJuego.amp(volFinal);
      if (musicaVictoria != null) musicaVictoria.amp(volFinal);
    }
  }
}
