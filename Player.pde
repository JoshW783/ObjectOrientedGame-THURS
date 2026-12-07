class Player {
  
 PVector position;
 PVector velocity;
 PVector acceleration;
 
 //Where the player will start
Player(float x, float y) {
  position = new PVector(x, y);
  velocity = new PVector(0, 0);
  acceleration = new PVector(0, 0);
}


//Updates player's movement
void update() {
  
  if (keyPressed) {
   
    //Player moves left if left key is pressed
    if (keyPressed == LEFT) {
 acceleration.x = -4;
    }
  
  //Player moves right if right key is pressed
    if (keyPressed == RIGHT) {
      acceleration.x - 4;
    }
  }
  
  //Makes the player able to move 
  velocity.x = acceleration.x;
  position.add(velocity);
  
  //Creates barriers so player cannot leave the screen from the left side
  if (position.x < 20) {
    position.x = 20;
  }
  
   //Creates barriers so player cannot leave the screen from the right side
   if (position.x > 20) {
     position.x = - 20;
   }
}

//Players spaceship
void display() {
  
 
