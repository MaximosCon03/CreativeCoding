
boolean pageChange = true;

BlackHole hole;

void setup() {
  fullScreen(P3D);
  hole = new BlackHole(width / 2, height / 2, 125);

}
void draw() {
  if (pageChange == true) {
    background(255);  // Interesting events
  } else {
    background(0);    // Mundane events
  }

  hole.HoleAndLineDisplay(pageChange);
}

void mouseClicked() {
  pageChange = !pageChange;
}
