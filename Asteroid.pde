class Asteroid extends Floater {
  private int rotationspeed;
  public Asteroid () {
    rotationspeed = (int)(Math.random()*20)-10;
    corners = 4;  //the number of corners, a triangular floater has 3
    xCorners = new int[]{-8, 16, -8, -10};
    yCorners = new int[]{-8, 0, 8, 0};
    myColor = 100;
    myCenterX=(Math.random()*400);
    myCenterY = (Math.random()*400); //holds center coordinates
    myXspeed = (Math.random()*4)-2;
    myYspeed = (Math.random()*4)-2; //holds the speed of travel in the x and y directions
    myPointDirection = (int)(Math.random()*360); //holds current direction the ship is pointing in degrees
  }

  public void move() {
    myPointDirection+=rotationspeed;
    myCenterX+=myXspeed;
    myCenterY+=myYspeed;
    if(myCenterX >width)
    {     
      myCenterX = 0;    
    }    
    else if (myCenterX<0)
    {     
      myCenterX = width;    
    }    
    if(myCenterY >height)
    {    
      myCenterY = 0;    
    } 
    
    else if (myCenterY < 0)
    {     
      myCenterY = height;    
    }   
  }
  public double getX() {
    return myCenterX;
  }
  public double getY() {
    return myCenterY; 
  }
  public void setX(double a) {
    myCenterX = a;

  }
  public void setY(double b) {
    myCenterY = b;

  }
}
