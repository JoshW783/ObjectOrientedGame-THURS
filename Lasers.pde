class Laser {
  
  //Lasers movements
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  //Sees if the laser is being used
  boolean on;
  
  //Creates the laser
  Laser() {
    position = new PVector(0, 0);
    velocity = new PVector(0, -6);
    acceleration = new PVector(0, 0);
    
    //Laser starts off
    on = false;
  }
  
  //Laser starting position
  void shoot(float x, float y) {
    position.x = x;
    position.y = y;
    
    //Laser is on
    on = true;
  }
  
  void enemyShoot(float x, float y) {
  position = new PVector(x, y);
  velocity = new PVector(0, 5);
  on = true;
}
  
  //Updates the lasers 
  void update() {
    
    //Applies speed and moves the laser going upward
    velocity.add(acceleration);
    position.add(velocity);
  }
  
  //Creates the laser
  void display() {
    fill(0, 255, 0);
    rect(position.x -3, position.y, 6, 13);
  }
}
