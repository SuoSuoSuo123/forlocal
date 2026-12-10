class Pointer{
  PVector position;
  PVector speed;
  PVector acc;
  
  Pointer(float tempX,float tempY){
    position=new PVector (0,0);
    position.x=tempX;
    position.y=tempY;
    speed= new PVector (0,0);
    acc= new PVector(0,0);
  }
  
  boolean mouseonleft(){
    if(mouseX>60&&mouseX<100&&mouseY>340&&mouseY<380){
      return true;
    }else{
      return false;
    }
  }
  
  void movingpointer(){
    position.add(speed);
    position.y= constrain(position.y, 100,260);
    speed.add(acc);
  
    if (mousePressed&&mouseonleft()==true){
     
       acc.y=-0.05;
     
    }else{
      speed.y=0.5;
     acc.y=0.05;
    }
  }
  
  
  void drawpointer(){
    ellipse(position.x, position. y,10,5);
  }
}
