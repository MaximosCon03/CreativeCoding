
// == and .equals() ar the same thing

class BlackHole {
  float x;
  float y;
  float blackholeSize;
  float rotation;
  float Amount;
  String Figure;

  BlackHole(float xPos, float yPos, float Size) {
    x = xPos;
    y = yPos;
    blackholeSize = Size;
    rotation = 0;
    Amount = 0;
    Figure = "";
  }

  float Hole(boolean BlackOrWhitePage) {
    // Draw the black hole centre
    // Added 3d effect possibly gonna remove it
    noStroke();
    lightSpecular(255, 255, 255);
    if (BlackOrWhitePage == true) {
      fill(0);
      specular(255, 255, 255);
    } else {
      fill(255);
      specular(0, 0, 0);
    }

    shininess(15);
    float hw = width /2;
    float hh = height /2;
    directionalLight(255, 255, 255, -(mouseX-hw)/hw, -(mouseY-hh)/hh, -1);
    pushMatrix();
    translate(x, y, 0);
    sphere(blackholeSize);
    popMatrix();
    return x;
  };

  void LineDisplay(boolean BlackOrWhitePage) {

    Events EV;
    EV = new Events();
    Amount = EV.dataHandling(BlackOrWhitePage);
    rotation = rotation + 0.001; // I regret my decision i believe it be easier to use rotate

    // Select line colour
    if (BlackOrWhitePage == true) {
      fill(255);
      stroke(0);
    } else {
      fill(-1);
      stroke(255);
    }

    strokeWeight(1.5);


    // Load the descriptions
    String[] Figures = EV.FiguredataHandling(BlackOrWhitePage);

    // Make sure the number of lines does not exceed descriptions
    if (Figures == null) {
      return;
    }

    if (Amount > Figures.length) {
      Amount = Figures.length;
    }

    // Draw the curved lines and event shapes. I hate maths
    for (int i = 0; i < Amount; i++) {

      float angle = TWO_PI * i / Amount + rotation;

      float Xstart = x + cos(angle) * blackholeSize;
      float Ystart = y + sin(angle) * blackholeSize;

      float controlX = x + cos(angle + 0.3) * 250;
      float controlY = y + sin(angle + 0.3) * 250;

      float controlX2 = x + cos(angle + 0.6) * 450;
      float controlY2 = y + sin(angle + 0.6) * 450;

      float Xend = x + cos(angle + 2.0) * 950;
      float Yend = y + sin(angle + 2.0) * 950;

      float[] shapeDistance = {
        blackholeSize + 100, // fun
        blackholeSize + 150, // shocking
        blackholeSize + 200, // unexpected
        blackholeSize + 250, // repetitive
        blackholeSize + 400, // non

      };




      // Get the description for the current event
      Figure = Figures[i].trim();
      println("Shape category: " + Figure);

      // Select the shape based on the description
      if (Figure.equals("fun,")) {
        float Xshape = x + cos(angle) * shapeDistance[1];
        float Yshape = y + sin(angle) * shapeDistance[1];

        //-------------- easier to read for me----------------//
        // Draw a square
        rectMode(CENTER);

        rect(Xshape, Yshape, 20, 20);
      } else if (Figure.equals("shocking,")) {

        float Xshape = x + cos(angle) * shapeDistance[0];
        float Yshape = y + sin(angle) * shapeDistance[0];

        //-------------- easier to read for me----------------//
        // Draw Star
        float starSize = 20;
        stroke(255, 204, 0);
        line(Xshape - starSize, Yshape,
          Xshape + starSize, Yshape);

        line(Xshape, Yshape - starSize,
          Xshape, Yshape + starSize);

        line(Xshape - starSize, Yshape - starSize,
          Xshape + starSize, Yshape + starSize);

        line(Xshape - starSize, Yshape + starSize,
          Xshape + starSize, Yshape - starSize);

        lightSpecular(255, 255, 255);
        if (BlackOrWhitePage == true) {
          stroke(0, 0, 0);
        } else {
          stroke(255, 255, 255);
        }
      } else if (Figure.equals("unexpected,")) {

        float Xshape = x + cos(angle) * shapeDistance[2];
        float Yshape = y + sin(angle) * shapeDistance[2];

        //-------------- easier to read for me----------------//
        // Draw a planet
        ellipse(Xshape, Yshape, 30, 30);
        if (BlackOrWhitePage == true) {
          stroke(0, 0, 0);
        } else {
          stroke(255, 255, 255);
        }
      } else if (Figure.equals("repetitive,")) {

        float Xshape = x + cos(angle) * shapeDistance[3];
        float Yshape = y + sin(angle) * shapeDistance[3];

        //-------------- easier to read for me----------------//
        // Draw a small circle
        stroke(255, 100, 0);
        fill(255, 100, 0);
        ellipse(Xshape, Yshape, 15, 15);
        if (BlackOrWhitePage == true) {
          stroke(0, 0, 0);
          fill(255, 255, 255);
        } else {
          stroke(255, 255, 255);
          fill(0, 0, 0);
        }
      } else if (Figure.equals("non,")) {

        float Xshape = x + cos(angle) * shapeDistance[4];
        float Yshape = y + sin(angle) * shapeDistance[4];


        //-------------- easier to read for me----------------//
        // Draw a small square
        rectMode(CENTER);

        ellipse(Xshape, Yshape, 70, 10);
        stroke(255, 0, 0);
        fill(255, 0, 0);

        ellipse(Xshape, Yshape, 20, 20);
        if (BlackOrWhitePage == true) {
          stroke(0, 0, 0);
          fill(255, 255, 255);
        } else {
          stroke(255, 255, 255);
          fill(0, 0, 0);
        }
      }

      // Draw the Bézier curve
      noFill();
      bezier(
        Xstart, Ystart,
        controlX, controlY,
        controlX2, controlY2,
        Xend, Yend
        );
    }
  }
}
