
Spaceship ship = new Spaceship();
public void setup() 
{

  size(400,400);
}

public void keyPressed(){
  if ((key == 'a')||(key=='A')){ 
    ship.turn(-2.5);
  }
  if ((key == 'd')||(key=='D')){
    ship.turn(2.5);
  }
  if (key=='w'){
    ship.accelerate(1.2);
  }
  if (key=='w'){
    ship.accelerate(1.2);
  }
  if (key=='f'){
    ship.hyperspace();
  }
}
public void draw() 
{
  
  
  background(0,0,0);
  ship.show();
  ship.move();
}
