class Creature {

  // trinity of motion
  PVector position;
  PVector velocity;
  PVector acceleration;
  float maxspeed;
  float maxforce;


  Creature(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector();
    acceleration= new PVector();

    maxspeed= 5;
    maxforce=0.6;
  }




  void applyForce(PVector force) {
    acceleration.add(force);
  }


  PVector seek(PVector target) {
    PVector desired = PVector.sub(target, position);
    desired.normalize();
    desired.mult(maxspeed);
    PVector steer = PVector.sub(desired, velocity);
    steer.normalize();
    steer.limit(maxforce);
    //applyForce(steer);
    return steer;
  }

  PVector flee(PVector target) {
    PVector desired = PVector.sub(target, position);
    desired.normalize();
    desired.mult(maxspeed);
    PVector steer = PVector.sub(desired, velocity);
    steer.normalize();
    steer.limit(maxforce);
    //applyForce(steer);
    return steer;
  }


  PVector seperate(ArrayList<Creature>creatures) {
    float sepRadius= 40;
    PVector sum = new PVector(); // adding vectors to it
    int count=0;
    for (Creature other : creatures) {
      float d = PVector.dist(position, other.position);
      if ((d > 0 ) && (d < sepRadius)) {
        PVector diff = PVector.sub(position, other.position);
        diff.normalize();
        diff.div(d);
        sum.add(diff);
        count++;
      }
    }

    if (count > 0) {
      sum.div(count);
      sum.normalize();
      sum.mult(maxspeed);
      PVector steer = PVector.sub(sum, velocity);
      steer.limit(maxforce);
      return steer ;
    } else {
      return new PVector();
    }
  }

  void applyBehaviours(PVector target, ArrayList<Creature>creatures) {
    PVector seekForce= seek(target);
    seekForce.mult(0.3);

    PVector sepForce = seperate(creatures);
    sepForce.mult(0.7);

    PVector fleeForce= flee(target);
    fleeForce.mult(-0.3);

    // only applying seperation
    applyForce(sepForce);
    fill(c);


    if (mousePressed) {  // if the mouse is pressed and creatures are nerby the will seek the target
      if (dist(mouseX, mouseY, position.x, position.y) < 200) {
        applyForce(seekForce);
        fill(a);
      }
    }
    if (mousePressed== false) { // // if the mouse is not pressed and the creatures are too close to the targte the will flee
      if (dist(mouseX, mouseY, position.x, position.y)< 100) {
        applyForce(fleeForce);
        fill(b);
      }
    }
  }


  void update() {
    velocity.add(acceleration);
    position.add(velocity);
    acceleration.mult(0);
  }


 void display() {
    strokeWeight(2);
    stroke(0);
    pushMatrix();
    translate(position.x, position.y);
    circle(20, 20, 20);
    popMatrix();
  }
  
  
  
  
}
