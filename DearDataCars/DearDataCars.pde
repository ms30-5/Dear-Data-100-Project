ArrayList<Car> cars = new ArrayList<Car>();
class Car {
  String make, model, colour;
  int number, year;
  float x, y, size;
  Car(TableRow row, int i) {
    number = row.getInt("Number");
    make = row.getString("Make").trim();
    model = row.getString("Model");
    colour = row.getString("Colour").trim();
    year = row.getInt("Year");
    x = 55 + (i % 10) * 55;
    y = 110 + (i / 10) * 55;
    size = map(year, 2002, 2026, 14, 48);
  }
  color getColour() {
    if (colour.equals("Blue")) {
      return color(30, 90, 220);
    } else if (colour.equals("Black")) {
      return color(20);
    } else if (colour.equals("Silver")) {
      return color(190);
    } else if (colour.equals("White")) {
      return color(255);
    } else if (colour.equals("Red")) {
      return color(220, 30, 30);
    } else if (colour.equals("Grey")) {
      return color(120);
    } else if (colour.equals("Green")) {
      return color(40, 150, 70);
    } else if (colour.equals("Yellow")) {
      return color(240, 210, 40);
    } else if (colour.equals("Orange")) {
      return color(240, 140, 30);
    } else {
      return color(110, 70, 40);
    }
  }
  boolean isHovered() {
    return dist(mouseX, mouseY, x, y) < size / 2;
  }
  void display() {
    strokeWeight(isHovered() ? 3 : 1);
    fill(getColour());
    ellipse(x, y, size, size);
  }
}
void setup() {
  size(650, 700);
  textSize(14);
  Table table = loadTable("Dear Data 100 Project.csv", "header");
  for (int i = 0; i < table.getRowCount(); i++) {
    cars.add(new Car(table.getRow(i), i));
  }
}
void draw() {
  background(240);
  fill(0);
  text("Cars passing campus: 100 observations", 30, 32);
  text("Colour = car colour. Bigger circle = newer car. Hover for details.", 30, 54);
  for (Car c : cars) {
    c.display();
    if (c.isHovered()) {
      fill(0);
      text("Number " + c.number + ": " + c.make + " " + c.model + " (" + c.year + ")", 30, 680);
    }
  }
}
