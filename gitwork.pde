//////////////////////
/////////////////////?????????how to cook nice coffee!????????
///////////////////////press the red button to FIRE!!!
/////////////////////tips 1:keep the temperature of two sides balance
////////////////////tips 2; keep the temperature maintained higher than the green section!
////////////////////tip 3: if you cooked bad coffee or lose your confidence press r to get a new one!
Pointer newPointer;
Pointerright newPointerright;
//there are 3 levels of heat so this is their animations. 
//the effects that the fire gets bigger when heats up.
PImage[] fireAnimation1;
PImage[] fireAnimation2;
PImage[] fireAnimation3;
int fireframe;
//for detecting the distance between two pointers
float D;
//win or lose condition
boolean win= false;
boolean lose= false;
//the progress bar.It is not shown to player. 
Bar newBar;

void setup(){
  size(400,400);
  //have the pointer on left
  newPointer = new Pointer(40,260);
  newPointerright = new Pointerright(360,260);
  newBar= new Bar();
  //set temprature level1
  fireAnimation1= new PImage[3];
  for (int i=0; i<fireAnimation1.length; i++){
    fireAnimation1[i] = loadImage("FIRE" + (i+1)+ ".png");}
   
    //set temprature level2
    fireAnimation2= new PImage[3];
  for (int i=0; i<fireAnimation2.length; i++){
    fireAnimation2[i] = loadImage("FIRE" + (i+3)+ ".png");}
    //set temprature level3
    fireAnimation3= new PImage[3];
  for (int i=0; i<fireAnimation3.length; i++){
    fireAnimation3[i] = loadImage("FIRE" + (i+6)+ ".png");}
 for (int i=0; i<fireAnimation1.length; i++){
   println(fireAnimation1[i]);}
}

void draw(){
  //basic background
   noStroke();
  background(#A0A0A0);
  fill(#E8E8E8);
  rect(100,0,200,320);
  rect(100,260,200,60);
  fill(#555555);
  rect(60,320,280,80);
  noStroke();
  fill(#E8E8E8);
  triangle(100,260,100,320,60,320); 
  triangle(300,260,300,320,340,320);
  stroke(0);
  line(100,260,300,260);
  //the hearth left
  fill(#313131);
  ellipse(130,300,40,20);
  fill(#E8E8E8);
  ellipse(130,310,60,20);
  fill(#313131);
  ellipse(130,300,70,30);
  //the hearth right
  fill(#313131);
  ellipse(270,300,40,20);
  fill(#E8E8E8);
  ellipse(270,310,60,20);
  fill(#313131);
  ellipse(270,300,70,30);
  //the thermometer on left
  noStroke();
  fill(#FA6203);
  rect(40,100,40,20);
  fill(#FAAC03);
  rect(40,120,40,20);
  fill(#FAD503);
  rect(40,140,35,20);
   fill(#FAEE03);
  rect(40,160,35,20);
  fill(#D4FA03);
  rect(40,180,30,20);
  fill(#AFFA03);
  rect(40,200,30,20);
  fill(#03FA04);
 triangle(40,220,40,260,60,220);
 //the thermometer on right
  noStroke();
  fill(#FA6203);
  rect(320,100,40,20);
  fill(#FAAC03);
  rect(320,120,40,20);
  fill(#FAD503);
  rect(325,140,35,20);
   fill(#FAEE03);
  rect(325,160,35,20);
  fill(#D4FA03);
  rect(330,180,30,20);
  fill(#AFFA03);
  rect(330,200,30,20);
  fill(#03FA04);
 triangle(360,220,360,260,340,220);
 
 
 // the button to control the fire
 fill(0);
 ellipse(80,360,40,40);
 fill(0);
 ellipse(320,360,40,40);
 fill(#812C2C);
 ellipse(80,360,20,20);
 fill(#812C2C);
 ellipse(320,360,20,20);
 
 
 
 //call left pointer
 newPointer.movingpointer();
 newPointer.drawpointer();
 //call right pointer
  newPointerright.movingpointerright();
 newPointerright.drawpointerright();
 //detect the distance between the two pointers
 //if they are in the same height, the distance is 320. so if they are not balance it will add or minus on this number. 
 D= dist (newPointer.position.x,newPointer.position.y,newPointerright.position.x,newPointerright.position.y);
//if the player keep them balance and the high temnperature  the coffee will be good
if (D>321.5||D<320){
  newBar.L=newBar.L+0.7;
}

if (D<321.5&&D>320&&newPointer.position.y<180&&newPointerright.position.y<180){
  newBar.L=newBar.L-0.7;
}
 newBar.drawBar();
 //test
 println(newBar.L);

 
 
 
 //playanimation level1 left
if (newPointer.position.y<260&&newPointer.position.y>200){
  if(frameCount%10==0){
    fireframe=(fireframe+1)%fireAnimation1.length;}
    image(fireAnimation1[fireframe],75,260,100,100);}
     //playanimation level2 left
    if (newPointer.position.y<200&&newPointer.position.y>140){
  if(frameCount%10==0){
    fireframe=(fireframe+1)%fireAnimation2.length;}
    image(fireAnimation2[fireframe],70,250,120,120);}
 //playanimation level3 left
 if (newPointer.position.y<140&&newPointer.position.y>100||newPointer.position.y==100){
  if(frameCount%10==0){
    fireframe=(fireframe+1)%fireAnimation3.length;}
    image(fireAnimation3[fireframe],65,240,130,130);}
    
    //playanimation level3 right
    if (newPointerright.position.y<260&&newPointerright.position.y>200){
  if(frameCount%10==0){
    fireframe=(fireframe+1)%fireAnimation1.length;}
    image(fireAnimation1[fireframe],210,260,100,100);}
    //playanimation level3 right
    if (newPointerright.position.y<200&&newPointerright.position.y>140){
  if(frameCount%10==0){
    fireframe=(fireframe+1)%fireAnimation2.length;}
    image(fireAnimation2[fireframe],200,250,120,120);}
//playanimation level3 right
 if (newPointerright.position.y<140&&newPointer.position.y>100||newPointerright.position.y==100){
  if(frameCount%10==0){
    fireframe=(fireframe+1)%fireAnimation3.length;}
    image(fireAnimation3[fireframe],190,240,130,130);}
    
    //call coffee
    drawcoffee();
    
    
    //win condition.
     if(newBar.L<=-200){
      win=true;
    }
    if (win==true){
      fill(255);
      rect(0,0,400,400);
      textSize(60);
      fill(#6C561F);
      text("nice coffee!!!",50,100);

    }
    
    //lose condition(?)
    if(newBar.L>=200){
      lose=true;}
      if (lose==true){
        fill(255);
        rect(0,0,400,400);
        textSize(60);
      fill(#6C561F);
      text("bad coffee!!!",50,100);

      }
      

    
    
}



















void drawcoffee(){
  noStroke();
 
  fill(#7BB6C1);
  ellipse(160,250,40,40);
   fill( #E8E8E8);
   ellipse(160,250,30,30);
    fill(#7BB6C1);
  rect(160,220,80,60);
  fill(#95896A);
  ellipse(200,220,80,10);
  fill(#7BB6C1);
  ellipse(200,280,80,10);

}
//reset system
void keyPressed(){
  if(key=='r'){
    reset();
  }
}

void reset(){
 win= false;
 lose= false;
  newBar.L=0;
  newPointer.position.y=260;
newPointerright.position.y=260;
newPointer.speed.y=0;
newPointer.acc.y=0;
newPointerright.speed.y=0;
newPointerright.acc.y=0;
}
