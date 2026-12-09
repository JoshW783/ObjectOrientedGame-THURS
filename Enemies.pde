class Enemy {
  
  //Enemies Movements
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  //Checks if the enemy is dead or still alive
  boolean alive;
  
  //Enemies starting position
  Enemy(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(2, 0);
    acceleration = new PVector(0, 0);
    
    //Enemies will start alive
    alive = true;
  }
  
  //Update the enemies movement
  void update() {
    
    //Applies the speed and movement for the enemy
    velocity.add(acceleration);
    position.add(velocity);
    
    //Changes the enemies direction when reaching the right side of the screen
    if (posX > width - 20) {
    velocity.x = -2;
    
    //Moves the enemies down one row
    posY = posY + 20;
  }
  
  //Changes the directions of the enemies when reaching left side of the screen
  if (posY > 500) {
    gameState = 2;
  }
}

//Creates the enemies on the screen
void display() {
  fill(200, 0, 150);
  ellipse(posX, posY, 35, 50);
}
}
  
  
  
  
  
  
  
  
