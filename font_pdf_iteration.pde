import processing.pdf.*;
//1.creem la variable
PFont myfont;
boolean record;
boolean check;
float g;
float inc;
void setup() {
  size(500, 500);
  //2.variable recull l'arxiu de font.
  myfont=createFont("HALFourGroteskUnlicensed-Heavy.otf", 40);
  //frameRate(2);
}
void draw() {
  if (record) {
    beginRecord(PDF, "socunaa-####.pdf");
  }
  background(0);
  //3.assignem la variable al text.
  textFont(myfont);
  for (float posy=20; posy<height-30; posy=posy+30) {
    for (float posx=20; posx<width-20; posx=posx+30) {
      pushMatrix();
      translate(posx, posy);

      if (g>=360) {
        check=false;
      } else if (g<=0) {
        check=true;
      }

      if (check==false) {
        inc=-.8;
      } else {
        inc=.1;
      }
      float m=map(mouseX, .1, 30, 0, width);
      g=g+1.4*inc;
      rotate(radians(g));
      text("b", -15, 10);
      popMatrix();
    }
  }

  if (record) {
    endRecord();
    record=false;
  }
  println(record);
}
void mousePressed() {
  record=true;
}
