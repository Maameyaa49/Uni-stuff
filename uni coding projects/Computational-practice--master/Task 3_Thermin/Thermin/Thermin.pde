
import processing.sound.*;
SoundFile buzzingbee;
LowPass lp;
PImage bee;
PImage flower;



void setup() {

  size(850, 600);
  flower = loadImage("RedFlower.png");
  bee=loadImage("bubblebee .png");
  buzzingbee = new SoundFile(this, "buzzzzzzz.wav"); 
  lp = new LowPass(this);
  lp.process(buzzingbee);
  buzzingbee.rate(1);
  buzzingbee.amp(1);
}

void draw() { 
  // visuals
  background(111, 179, 255);
  image(flower, 0, 250, 400, 400);
  rect(0, 500, width, 200);
  fill(4, 155, 14);
  image(bee, mouseX, mouseY, 100, 100);

  //sound control
  buzzingbee.amp(map(mouseX, 0, width, 0.09, 0));
  lp.freq(map(mouseY, 0, height, 1000, 80000));
}

// turing the sound on and off
boolean play = false;

void mousePressed() {
  play =  !play;

  if (play) {
    buzzingbee.play();
  } else {
    buzzingbee.stop();
  }
}
