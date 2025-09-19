import processing.serial.*;

Serial puerto;
float dato = 0.0, dato1 = 0.0;
String valor = "";
ArrayList<Float> graf1 = new ArrayList<Float>();
int max = 200;

void setup() {
  size(600, 400);   
  puerto = new Serial(this, "COM9", 115200);
  puerto.bufferUntil('\n');
}

void draw() {
  background(0);  // mejor fondo negro para resaltar líneas y gráfico
  textSize(16);
  fill(255);
  text("Dato Original (0-4095): " + dato, 10, 20);
  text("Dato Mapeado (10-100): " + dato1, 10, 60);

  // Dibujar líneas límite
  stroke(255, 0, 0);  // rojo
  float yLinea100 = map(100, 10, 100, height - 50, 50);  // map según escala de graf1
  line(0, yLinea100, width, yLinea100);
  
  stroke(0, 0, 255);  // azul
  float yLinea10 = map(10, 10, 100, height - 50, 50);
  line(0, yLinea10, width, yLinea10);

  // Dibujar gráfica
  noFill();
  stroke(0, 255, 0);  // verde
  beginShape();
  for (int i = 0; i < graf1.size(); i++) {
    float y = map(graf1.get(i), 10, 100, height - 50, 50);
    vertex(i * (width / float(max)), y);
  }
  endShape();
}

void serialEvent(Serial puerto) {
  valor = puerto.readStringUntil('\n');
  if (valor != null) {
    valor = trim(valor);  // eliminar posibles saltos de línea
    dato = float(valor);
    dato1 = map(dato, 1, 4095, 10, 100);

    graf1.add(dato1);
    if (graf1.size() > max) graf1.remove(0);
  }
}
