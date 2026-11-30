class Star //note that this class does NOT extend Floater
{
  private float myX;
  private float myY;
  public Star(){
      myX = (int)(Math.random()*400);
      myY = (int)(Math.random()*400);
  }
  
  public void show(){
     fill(100);
     ellipse(myX,myY,5,5);
  }
}
