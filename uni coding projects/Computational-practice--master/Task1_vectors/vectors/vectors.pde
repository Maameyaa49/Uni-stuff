
color a = color(255, 196, 0);//orange
color b = color(0, 162, 255);//blue
color c = color(198,7,255);//purple

void setup() {
  size(650, 600); 
  background(0);
}


void draw() {

  for (int i = 2; i < width; i+=10) {
    pushMatrix();
    translate(i, 0); 
    rect(0, 0, 5, height);
    stroke(230,0,0);
    popMatrix();
    
// adding colour to each stripe
    if (i % 3 == 1) {
      fill(c);
    }
    else if (i % 3== 0) {
      fill(a);
    }
       
    else{
      fill(b);
    }
    
  }
  
  
}
  
