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
  
  void movingpointer(){
    position.add(speed);
    speed.add(acc);
  
    if (mousePressed){
     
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
