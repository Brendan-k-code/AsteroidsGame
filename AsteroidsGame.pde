private Star[] stars = new Star[50];
private Spaceship ship = new Spaceship();
public void setup() 
{
  for (int x = 0; x<50; x++){
    stars[x] = new Star();
  }
  size(400, 400);
}

public void keyPressed() {
  if ((key == 'a')||(key=='A')) { 
    ship.turn(-2.5);
  }
  if ((key == 'd')||(key=='D')) {
    ship.turn(2.5);
  }
  if (key=='w') {
    ship.accelerate(1.2);
  }
  if (key=='w') {
    ship.accelerate(1.2);
  }
  if (key=='f') {
    ship.hyperspace();
  }
}
public void draw() 
{
    background(0, 0, 0);
  for (int x = 0; x<50; x++){
    stars[x].show(); 
  }


  ship.show();
  ship.move();
}
