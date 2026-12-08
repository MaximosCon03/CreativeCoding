
boolean pageChange = true;

BlackHole hole;
Events Event;

void setup() {
  size(1500, 1500, P3D);
  strokeWeight(8);
  hole = new BlackHole(width / 2, height / 2, 125);
  Event = new Events();

}
void draw() {
  if (pageChange == true) {
    background(255);  // Interesting events
  } else {
    background(0);    // Mundane events
  }

  hole.LineDisplay(pageChange);
  hole.Hole(pageChange);

}

void mouseClicked() {
  pageChange = !pageChange;
}
