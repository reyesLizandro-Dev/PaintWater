// PantallaHistoria - Pantalla de historia con narrativa completa
class PantallaHistoria {
  
  void renderizar(int nivel) {
    pushStyle();
    fill(100, 200, 255);
    textAlign(CENTER, CENTER);
    
    switch(nivel) {
      case 1:
        renderizarHistoriaNivel1();
        break;
      case 2:
        renderizarHistoriaNivel2();
        break;
      case 3:
        renderizarHistoriaNivel3();
        break;
      case 4:
        renderizarHistoriaNivel4();
        break;
      case 5:
        renderizarHistoriaNivel5();
        break;
    }
    
    popStyle();
  }
  
  void renderizarHistoriaNivel1() {
    textSize(50);
    fill(100, 200, 255);
    text("Nivel 1: El Despertar", width/2, 120);
    
    textSize(22);
    fill(200, 220, 255);
    text("El reino de Aguamarina alguna vez fue próspero.", width/2, 220);
    text("Sus aguas cristalinas daban vida a todo ser viviente.", width/2, 250);
    text("", width/2, 280);
    
    fill(255, 150, 150);
    text("Pero la descuido y la contaminación comenzaron a crecer.", width/2, 320);
    text("Plásticos, químicos y desechos tóxicos", width/2, 350);
    text("envenenaron las aguas puras del reino.", width/2, 380);
    text("", width/2, 410);
    
    fill(150, 200, 255);
    text("La Princesa del Agua, guardiana de este recurso vital,", width/2, 450);
    text("ha sido atrapada por los pinchos de la contaminación.", width/2, 480);
    text("", width/2, 510);
    
    fill(100, 220, 255);
    text("Pinta los cuadrados de azul para purificar el agua.", width/2, 550);
    text("Cada gota limpia es una vida salvada.", width/2, 580);
    text("¡El futuro del agua está en tus manos!", width/2, 610);
  }
  
  void renderizarHistoriaNivel2() {
    textSize(50);
    fill(100, 200, 255);
    text("Nivel 2: Ríos Envenenados", width/2, 120);
    
    textSize(22);
    fill(200, 220, 255);
    text("Los ríos que una vez fluyeron libres", width/2, 220);
    text("ahora cargan el peso de la contaminación industrial.", width/2, 250);
    text("", width/2, 280);
    
    fill(255, 150, 150);
    text("Metales pesados, aguas residuales sin tratar,", width/2, 320);
    text("y basura que nadie recogió...", width/2, 350);
    text("Todo termina en nuestros ríos y océanos.", width/2, 380);
    text("", width/2, 410);
    
    fill(150, 200, 255);
    text("Cada minuto se vierten toneladas de contaminantes", width/2, 450);
    text("al agua que todos necesitamos para vivir.", width/2, 480);
    text("", width/2, 510);
    
    fill(100, 220, 255);
    text("La princesa representa toda el agua del planeta.", width/2, 550);
    text("Si ella cae, todos caemos.", width/2, 580);
  }
  
  void renderizarHistoriaNivel3() {
    textSize(50);
    fill(100, 200, 255);
    text("Nivel 3: Crisis del Agua Potable", width/2, 120);
    
    textSize(22);
    fill(200, 220, 255);
    text("Millones de personas en el mundo", width/2, 220);
    text("no tienen acceso a agua limpia y segura.", width/2, 250);
    text("", width/2, 280);
    
    fill(255, 150, 150);
    text("Mientras algunos desperdician agua potable,", width/2, 320);
    text("otros caminan kilómetros por un vaso de agua sucia.", width/2, 350);
    text("La desigualdad del agua es real.", width/2, 380);
    text("", width/2, 410);
    
    fill(150, 200, 255);
    text("Solo el 1% del agua del planeta es potable.", width/2, 450);
    text("Y la estamos contaminando más rápido", width/2, 480);
    text("de lo que la naturaleza puede limpiarla.", width/2, 510);
    text("", width/2, 540);
    
    fill(100, 220, 255);
    text("Este es el punto crítico.", width/2, 580);
    text("¿Actuaremos antes de que sea demasiado tarde?", width/2, 610);
  }
  
  void renderizarHistoriaNivel4() {
    textSize(50);
    fill(100, 200, 255);
    text("Nivel 4: Ecosistemas en Peligro", width/2, 120);
    
    textSize(22);
    fill(200, 220, 255);
    text("Los océanos, ríos y lagos son el hogar", width/2, 220);
    text("de millones de especies que luchan por sobrevivir.", width/2, 250);
    text("", width/2, 280);
    
    fill(255, 150, 150);
    text("Plásticos en el océano, peces envenenados,", width/2, 320);
    text("corales blanqueados, ecosistemas muriendo.", width/2, 350);
    text("La cadena alimenticia está colapsando.", width/2, 380);
    text("", width/2, 410);
    
    fill(150, 200, 255);
    text("Cada litro de agua contaminada afecta", width/2, 450);
    text("no solo a los humanos, sino a toda la vida", width/2, 480);
    text("que depende del agua para existir.", width/2, 510);
    text("", width/2, 540);
    
    fill(100, 255, 200);
    text("Pero aún hay esperanza.", width/2, 580);
    text("Cada acción cuenta. ¡Sigamos adelante!", width/2, 610);
  }
  
  void renderizarHistoriaNivel5() {
    textSize(50);
    fill(255, 215, 0);
    text("Nivel 5: El Futuro del Agua", width/2, 120);
    
    textSize(22);
    fill(255, 200, 100);
    text("Este es el momento decisivo para nuestro planeta.", width/2, 220);
    text("El agua es vida. Sin ella, no hay futuro.", width/2, 250);
    text("", width/2, 280);
    
    fill(150, 200, 255);
    text("Cada día se contaminan 2 millones de toneladas", width/2, 320);
    text("de aguas residuales en ríos y mares.", width/2, 350);
    text("Pero podemos cambiar esto... juntos.", width/2, 380);
    text("", width/2, 410);
    
    fill(100, 255, 200);
    text("Cerrar la llave, no tirar basura al agua,", width/2, 450);
    text("reciclar, reutilizar... pequeñas acciones", width/2, 480);
    text("que hacen una gran diferencia.", width/2, 510);
    text("", width/2, 540);
    
    fill(255, 215, 0, 200 + sin(millis() * 0.005) * 55);
    textSize(26);
    text("SALVA A LA PRINCESA DEL AGUA", width/2, 590);
    text("Y APRENDE A CUIDAR ESTE RECURSO VITAL.", width/2, 625);
    textSize(22);
    fill(100, 220, 255);
    text("¡El planeta cuenta contigo!", width/2, 670);
  }
}
