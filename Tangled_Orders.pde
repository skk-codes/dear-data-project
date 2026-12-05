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
    x = x + 15 * sin(y * 0.025 + phase * 2);

    return x;
  }
}

Table orders;
Noodle[] noodles;

int selected = 0;
boolean showDetails = true;


// Colours used in platform & background.
color backgroundColour = color(255, 241, 230);

color personColour = color(254, 227, 121);
color websiteColour = color(250, 250, 208);
color phoneColour = color(158, 107, 23);
color justEatColour = color(142, 182, 118);
color uberColour = color(49, 112, 88);


void setup() {

  size(1500, 1500);

  orders = loadTable("orders.csv", "header");

  noodles = new Noodle[orders.getRowCount()];

  for (int i = 0; i < orders.getRowCount(); i++) {

    TableRow row = orders.getRow(i);

    String platform = row.getString("platform");
    String payment = row.getString("payment");
    int items = row.getInt("items");

    noodles[i] = new Noodle(i, platform, payment, items);
  }
}
void draw() {
  
  background(backgroundColour);
  
  for (int i = 0; i < noodles.length; i++) {
    noodles[i].display();
  }

  if (noodles.length > 0) {

    noodles[selected].highlight();

    if (showDetails == true) {
      displayDetails();
    }
  }
}

void keyPressed() {

  if (noodles.length == 0) {
    return;
  }
 
  // RIGHT ARROW: move to the next order.
  if (keyCode == RIGHT) {

    selected = selected + 1;

    if (selected >= noodles.length) {
      selected = 0;
    }
  }
  
  // LEFT ARROW: move to the previous order.
  if (keyCode == LEFT) {

    selected = selected - 1;

    if (selected < 0) {
      selected = noodles.length - 1;
    }
  }

  if (key == 'd' || key == 'D') {
    showDetails = !showDetails;
  }
}

void displayDetails() {

  TableRow row = orders.getRow(selected);

//Panel for detail
  fill(255);
  stroke(220);
  rect(880, 350, 290, 300, 20);

//Panel heading.
  fill(50);
  noStroke();
  textSize(20);
  text("ORDER DETAILS", 910, 390);

//Display info from selected order
  textSize(15);
  text("Order: " + (selected + 1), 910, 430);
  text("Platform: " + row.getString("platform"), 910, 460);
  text("Payment: " + row.getString("payment"), 910, 490);
  text("Items: " + noodles[selected].items, 910, 520);
  text("Total Orders: " + noodles.length, 910, 550);

  // Display keyboard instructions.
  textSize(11);
  fill(0);
  text("Press D to hide details", 910, 580);
  text("LEFT = Previous Order", 910, 600);
  text("RIGHT = Next Order", 910, 620);
}
