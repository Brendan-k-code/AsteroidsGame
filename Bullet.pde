class Bullet extends Floater{

  Bullet(Spaceship theShip){
    myCenterX = theShip.getX(); 
    myCenterY= theShip.getY(); 
    myXspeed=theShip.getXspeed();
    myYspeed = theShip.getYspeed();
    myPointDirection = theShip.getPointDirection();
    accelerate(6);

    
  }
  public void show(){
    fill(255,0,0);
    ellipse((float)myCenterX, (float)myCenterY, 7,7); 
    fill(0,0,0);
  }
   public double getX() {
    return myCenterX;
  }
  public double getY() {
    return myCenterY; 
  }
}
