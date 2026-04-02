color c1=#FF6B6B;
color c2=#4ECDC4;
color c3=#FFD93D;

color selectedColor;

void setup(){
  size(800,500);
  selectedColor=c1;
}

void draw(){
  background(240);

  drawBox(150,80,120,80,c1);
  drawBox(340,80,120,80,c2);
  drawBox(530,80,120,80,c3);

  drawBox(200,220,400,200,selectedColor);
}

//tactile
void drawBox(float x,float y,float w,float h,color c){
  if(mouseX>x&&mouseX<x+w&&mouseY>y&&mouseY<y+h){
    fill(c-100);
  }else{
    fill(c);
  }
  stroke(50);
  strokeWeight(3);
  rect(x,y,w,h,15);
}

void mousePressed(){
  if(mouseX>150&&mouseX<270&&mouseY>80&&mouseY<160){
    selectedColor=c1;
  }
  if(mouseX>340&&mouseX<460&&mouseY>80&&mouseY<160){
    selectedColor=c2;
  }
  if(mouseX>530&&mouseX<650&&mouseY>80&&mouseY<160){
    selectedColor=c3;
  }
}
