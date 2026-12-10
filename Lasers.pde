class Laser {
  
  //Lasers movements
  PVector position;
  PVector velocity;
  PVector acceleraion;
  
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
    posX = x;
    posY = y;
    
    //Laser is on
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
    rect(posX -3, posY, 6, 13);
  }
}
