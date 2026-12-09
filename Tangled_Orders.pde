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

  size(1200, 1000);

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

  // Right arrow move to the next order.
  if (keyCode == RIGHT) {
    selected = selected + 1;

    if (selected >= noodles.length) {
      selected = 0;
    }
  }

  // Left arrow move to the previous order.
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
