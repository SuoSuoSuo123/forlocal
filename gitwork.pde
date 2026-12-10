//fsagFDczfdw\
PImage[] fireAnimation1;
PImage[] fireAnimation2;
PImage[] fireAnimation3;
int fireframe;


void setup(){
  size(400,400);
  fireAnimation1= new PImage[3];
  for (int i=0; i<fireAnimation1.length; i++){
    fireAnimation1[i] = loadImage("FIRE" + (i+1)+ ".png");}
    
    fireAnimation2= new PImage[3];
  for (int i=0; i<fireAnimation2.length; i++){
    fireAnimation2[i] = loadImage("FIRE" + (i+3)+ ".png");}
    
    fireAnimation3= new PImage[3];
  for (int i=0; i<fireAnimation3.length; i++){
    fireAnimation3[i] = loadImage("FIRE" + (i+6)+ ".png");}
  
}


void draw(){
  if  (frameCount % 10 == 0 && Pointer.position.y) {
