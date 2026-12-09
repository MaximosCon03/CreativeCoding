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
  float X = width / 2;
  float Y = height / 2;

  float W = 350;
  float H = 200;
  
  if (showBox == true) {
    if (mouseX > X - W/2 && mouseX < X + W/2 && mouseY > Y - H/2 && mouseY < Y + H/2) {
        showBox = false;
    }
  }
  
  if (dist(mouseX, mouseY, width/2, height/2) < 125) {
    showBox = true;
  } else {
    pageChange = !pageChange;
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

  float boxX = width / 2;
  float boxY = height / 2;

  pushStyle();


  rectMode(CENTER);

  fill(30);
  stroke(255);
  strokeWeight(2);

  rect(boxX, boxY, 350, 200);



  popStyle(); // THIS IS THE BEST FUNCTION - saves my prev theme and creates a point in time where i can edit it before it reverts to before the save point so only some designs do this1!!!! RAH
}
