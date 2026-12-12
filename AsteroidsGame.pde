private Star[] stars = new Star[50];
Spaceship ship = new Spaceship();
ArrayList <Asteroid> astlist = new ArrayList<Asteroid>();
ArrayList <Bullet> bullist = new ArrayList<Bullet>();
public void setup()
{
  for (int x = 0; x<50; x++) {
    stars[x] = new Star();
    astlist.add(new Asteroid());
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
    ship.accelerate(2.00);
  }
  if (key=='f') {
    ship.hyperspace();
  }
  if (key ==' ') {
    Bullet newb = new Bullet(ship);
    bullist.add(newb);
  }
}
public void draw()
{


  background(0, 0, 0);
  for (int x = 0; x<50; x++) {
    stars[x].show();
  }
  for (int y = 0; y<astlist.size(); y++) {
    astlist.get(y).show();
    astlist.get(y).move();
    float distance = dist((float)ship.getX(), (float)ship.getY(), (float)astlist.get(y).getX(), (float)astlist.get(y).getY());
    if (distance < 15) {
      astlist.remove(y);
    }
  }
  
  for (int z = 0; z <bullist.size();z++){
    bullist.get(z).move();
    bullist.get(z).show();
    for (int u = 0; u<astlist.size();u++){
      float distance = dist((float)astlist.get(u).getX(), (float)astlist.get(u).getY(), (float)bullist.get(z).getX(), (float)bullist.get(z).getY());
      if (distance <7){
        astlist.remove(u);
        u-=1;
        bullist.remove(z);
        z-=1;
        break;
      }
    }
  }

  ship.show();
  ship.move();
}
