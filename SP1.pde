PFont valgtFont;
PImage flag;

void setup () {
  size (800, 400);
  flag = loadImage("Russia.png");  
  valgtFont = createFont("Arial Bold", 16);
  textFont (valgtFont);
  textSize(16);
}
 
void whiteRect(int x, int y, int width, int height) {
  rectMode (CORNER);
  noStroke();
  fill(255);
  rect(x, y, width, height);
}

void countriesWhiteRect(int x, int y, int width, int height, String country) {
  whiteRect(x, y, width, height);
  fill(0);
  textAlign(LEFT, CENTER);
  text(country, x+110, y+ height / 2);
}

void blueRect (int x, int y, int width, int height) {
  rectMode (CORNER);
  noStroke();
  fill(#27E3F2);
  rect(x, y, width, height);
}

void yellowRect (int x, int y, int width, int height) {
  rectMode (CORNER);
  noStroke();
  fill(#E1F227);
  rect(x, y, width, height);
}

void shadowRect (int x, int y, int width, int height) {
  rectMode (CORNER);
  fill(0, 0, 0, 50);
  noStroke();
  rect(x, y, width, height);
}
