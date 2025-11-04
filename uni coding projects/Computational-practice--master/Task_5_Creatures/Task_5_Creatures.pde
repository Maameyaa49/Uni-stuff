color a = color(255, 0, 247);// attracted// pink
color b = color(255, 26, 0);// Afraid // red
color c = color(0, 255, 179);// Idle// turquoise


ArrayList<Creature>creatures;
int creatureCount= 100; 

// storing the mouse in a PVector
PVector mouseVector;


void setup() {
  size(850, 600);
  // creatin an arraylist
  creatures= new ArrayList<Creature>();
  // addinf creatures to the arraylist
  for (int i = 0; i < creatureCount; i++) {
    creatures.add(new Creature(random(width), random(height)));
  }

  mouseVector = new PVector(0, 0);
}

void draw() {
  background(255);
  updateMouseVector();

  for (Creature c : creatures) {
    c.update();
    c.applyBehaviours(mouseVector, creatures);
    c.display();
  }
}

void updateMouseVector() {
  mouseVector.set(mouseX, mouseY);
}
