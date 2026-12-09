//Noodle class
class Noodle {

  float startX;
  float phase;
  float frequency;
  float amplitude;
  color noodleColour;
  boolean isCash;
  int items;

  Noodle(int index, String platform, String payment, int itemCount) {

    if (orders.getRowCount() > 1) {
      startX = map(index, 0, orders.getRowCount() - 1, 40, width - 40);
    } else {
      startX = width / 2;
    }

    phase = random(TWO_PI);
    frequency = random(0.008, 0.015);
    amplitude = random(20, 65);


    items = itemCount;

    if (payment.equalsIgnoreCase("Cash")) {
      isCash = true;
    } else {
      isCash = false;
    }

    //Choose colour of noodle based on platform.
    if (platform.equalsIgnoreCase("Person")) {
      noodleColour = personColour;
    } else if (platform.equalsIgnoreCase("Website")) {
      noodleColour = websiteColour;
    } else if (platform.equalsIgnoreCase("Phone")) {
      noodleColour = phoneColour;
    } else if (platform.equalsIgnoreCase("JustEat")) {
      noodleColour = justEatColour;
    } else if (platform.equalsIgnoreCase("Uber")) {
      noodleColour = uberColour;
    } else {
      noodleColour = color(100);
    }
  }


  void display() {

    // Cash orders are shown by dotted noodles.
    if (isCash == true) {

      for (float y = 40; y < height - 40; y = y + 12) {

        float x = noodleX(y);

        noStroke();
        fill(noodleColour);
        ellipse(x, y, 4, 4);
      }
    } else {

      // Card orders are shown by continuous noodles.
      stroke(noodleColour);
      strokeWeight(4);
      noFill();

      beginShape();

      for (float y = 40; y < height - 40; y = y + 5) {

        float x = noodleX(y);
        curveVertex(x, y);
      }

      endShape();
    }
  }


  //Highlights the selected noodle
  void highlight() {

    stroke(0);
    strokeWeight(4);
    noFill();

    if (isCash == true) {

      // Highlight the dotted noodle.
      for (float y = 40; y < height - 40; y = y + 12) {

        float x = noodleX(y);
        ellipse(x, y, 9, 9);
      }
    } else {

      //Highlights the continous noodle.
      beginShape();

      for (float y = 40; y < height - 40; y = y + 5) {

        float x = noodleX(y);
        curveVertex(x, y);
      }

      endShape();
    }
  }

  float noodleX(float y) {

    float x = startX + amplitude * sin(y * frequency + phase);

    return x;
  }
}
