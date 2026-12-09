
// boolean variables
boolean showBox = false;
boolean pageChange = true;

// regular float variables
float contentHeight = 0;
float scrollOffset = 0;
float scrollSpeed = 20; // imma make the box scrollable

//classes
BlackHole hole;
Events Event;

// list of variables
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

void mouseWheel(MouseEvent event) { // only way processing can tell when you scroll
  float X = width/2;
  float Y = height/2;

  if (showBox &&
    mouseX > X - 175 && mouseX < X + 175 &&
    mouseY > Y - 100 && mouseY < Y + 100) {
    scrollOffset -= event.getCount() * scrollSpeed;
    scrollOffset = constrain(scrollOffset, -max(0, contentHeight - 200), 0); // minimum and maximum - no no do not exceed between these numbers
  } // now using max will allow the scroll wheel to adjust automatically(- i need to check if it works) to the number of events
}

void mouseClicked() {
  float X = width / 2 - (width / 4);
  float Y = height / 2 + (height / 4);
  float W = 550;
  float H = 400;
  // If the box is visible as occasionally it fazes out of re
  if (showBox == true) {
    // Check if clicked inside the box
    if (mouseX > X - W/2 && mouseX < X + W/2 &&
      mouseY > Y - H/2 && mouseY < Y + H/2) {
      showBox = false;
    } else if (dist(mouseX, mouseY, width/2, height/2) < 125) {
      showBox = false;
    }
    return;
  }
  // Tooo check if black hole was clicked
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

  float boxX = width / 2 - (width / 4);
  float boxY = height / 2 + (height / 4);

  boolean Mun = pageChange;
  int count = Event.dataHandling(Mun);
  String[] descriptions = Event.FiguredataHandling(Mun);

  pushStyle();
  noLights();
  hint(DISABLE_DEPTH_TEST);

  rectMode(CENTER);
  fill(40);
  stroke(255);
  strokeWeight(2);
  rect(boxX, boxY, 550, 400);

  fill(255);
  textAlign(LEFT, TOP);
  textSize(16);
  rectMode(CORNER);          

  pushMatrix();
  translate(0, scrollOffset);

  if (descriptions != null) {
    for (int i = 0; i < descriptions.length; i++) {
      float y = boxY - 180 + (i * 80);
      text(descriptions[i], boxX - 255, y, 510, 70);
    }
  }
  popMatrix();

  hint(ENABLE_DEPTH_TEST);
  popStyle();
}
