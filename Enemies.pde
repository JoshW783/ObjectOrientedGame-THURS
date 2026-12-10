class Enemy {
  
  //Enemies Movements
  PVector position;
  PVector velocity;
  PVector acceleration;
  PImage sprite;
  
  //Checks if the enemy is dead or still alive
  boolean alive;
  
  //Enemies starting position
  Enemy(float x, float y, PImage enemyImage) {
    position = new PVector(x, y);
    velocity = new PVector(2, 0);
    acceleration = new PVector(0, 0);
    
    //skull image
    sprite = enemyImage;
    
    //Enemies will start alive
    alive = true;
  }
  
  //Update the enemies movement
  void update() {
    
    //Applies the speed and movement for the enemy
    velocity.add(acceleration);
    position.add(velocity);
    
    //Changes the enemies direction when reaching the right side of the screen
    if (position.x > width - 20) {
    velocity.x = -2;
    position.y = position.y + 20;
    }
    
    //Changes the enemies direction when reaching the left side of the screen
    if (position.x < 20) {
      velocity.x =  2;
    position.y = position.y + 20;
  }
  
  //Changes the directions of the enemies when reaching left side of the screen
  if (position.y > 500) {
    gameState = 2;
  }
}

//Creates the enemies on the screen
void display() {
  imageMode(CENTER);
image(sprite, position.x, position.y, 55, 55);
}
}
  
  
  
  
