boolean showBox = false;
boolean pageChange = true;

BlackHole hole;
Events Event;

int starCount = 250;

float[] starX = new float[starCount];
float[] starY = new float[starCount];
float[] starSize = new float[starCount];

void setup() {
  size(1500, 1500, P3D);
  strokeWeight(8);
  hole = new BlackHole(width / 2, height / 2, 125);
  Event = new Events();

  // background stars
  for (int i = 0; i < starCount; i++) {
    starX[i] = random(width);
    starY[i] = random(height);
    starSize[i] = random(1, 3);
  }
}
void draw() {
  if (pageChange == true) {
    background(255);  // Interesting events
  } else {
    background(0);    // Mundane events
  }
  
  drawStars();
  
  hole.LineDisplay(pageChange);
  hole.Hole(pageChange);
  
  if (showBox == true) {
    drawBox();
  }
}

void mouseClicked() {
  if (dist(mouseX, mouseY, width/2, height/2) < 125) {
    showBox = true;
  } else {
    pageChange = !pageChange;
  }
  if (showBox = true) {
    if () {
    }
  }
}

void drawStars() {

  noStroke();

  if (pageChange == true) {
    fill(100); // Dark stars on light background
  } else {
    fill(255); // White stars on dark background
  }

  for (int i = 0; i < starCount; i++) {
    ellipse(starX[i], starY[i], starSize[i], starSize[i]);
  }
}

void drawBox() {
  
  
  
}
