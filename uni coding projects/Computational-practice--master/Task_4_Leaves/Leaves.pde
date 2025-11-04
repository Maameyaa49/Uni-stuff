
class Leaves {
  PVector position;
  PVector velocity;
  PVector acceleration;
 


  Leaves(float x, float y) {
    position=new PVector(x, y);
    velocity= new PVector(0, 1.1); 
    acceleration= new PVector(0, 0);
    
  }


  void update() {
    velocity.add(acceleration);
    position.add(velocity);
    acceleration.mult(0);
    if (position.y < height) {
      float offset= map(noise(position.y * 0.03), 0, 1, 3,-2);
      position.add(offset, 1);
    }

    groundCheck();
  }



  void applyForce(PVector force) {
    acceleration.add(force);
  }

  // collecting leaves on the ground 
  void groundCheck() {
    if (position.y > height) {
      velocity.y = 0;
      velocity.x= 0;
    }
  }

  void display() {
    stroke(70, 129, 30);
    fill(94, 159, 50);
    // draw the leaf code in here 
    pushMatrix();
    translate(position.x, position.y);
    rotate(radians(135));
    line(0, 0, 0, 30);
    ellipse(0, 0, 15, 35);
    popMatrix();
  }
}
