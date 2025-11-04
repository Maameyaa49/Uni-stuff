

PImage london;
color [] samples;

void setup(){
  samples = new color[25];
                  // 25 items in an array // each single colour in the 5 x 5 gird
  size(640,360);
  london = loadImage("London.jpg");


}

void draw(){
image(london,0,0);
// need to work out 3 things x offset, y offset, and a index to stick the colours in the array
// Loop through every column
for (int x = 0; x < width; x++) {
  // Loop through every  row
  for (int y = 0; y < height; y++) {
    // get the pixels using the offset??
  color a = get(mouseX +x, mouseY +y);
    // store them in the array??

  }
  
}

}
