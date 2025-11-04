
ArrayList <Leaves> leaves;
PVector gravity;
PVector wind;




void setup() {
  size(750, 600);
  
  
  //creating an arraylist
  leaves= new ArrayList<Leaves>();


  // forces 
  gravity = new PVector (0, 0.01);
  wind = new PVector(0.015, 0);
}




void draw() {
  background(16,194,239);



  //adding a leafs to arraylist
  leaves.add( new Leaves(random(width), 0));

  // iterating over leaves applying the forces to the leaves

  for (int i =0; i<leaves.size(); i++) {
    Leaves l = leaves.get(i);

  
    l.applyForce(gravity);
    l.applyForce(wind);
    l.update();
    l.display();
  }
}
