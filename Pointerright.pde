class Pointerright{
  PVector position;
  PVector speed;
  PVector acc;
  
  Pointerright(float tempX,float tempY){
    position=new PVector (0,0);
    position.x=tempX;
    position.y=tempY;
    speed= new PVector (0,0);
    acc= new PVector(0,0);
  }
  //detect is the player pressing the button
  boolean mouseonright(){
    if(mouseX>300&&mouseX<340&&mouseY>340&&mouseY<380){
      return true;
    }else{
      return false;
    }
  }
  //to hold your mouse it will heat up;
  //and if you are not pressing it it will coll down.
  void movingpointerright(){
    position.add(speed);
    position.y= constrain(position.y, 100,260);
    speed.add(acc);
  
    if (mousePressed&&mouseonright()==true){
     
       acc.y=-0.03;
     
    }else{
   speed.y=0.1;
   
    }
  }
  
  
  void drawpointerright(){
    ellipse(position.x, position. y,10,5);
  }
}
