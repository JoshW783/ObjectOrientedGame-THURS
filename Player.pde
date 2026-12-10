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
  
acceleration.x = 0;
   
    //Player moves left if left key is pressed
    if (keyPressed) {
      if(keyCode == LEFT) {
 acceleration.x = - 4;
    }
  
  //Player moves right if right key is pressed

      if(keyCode == RIGHT) {
      acceleration.x = 4;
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
   if (position.x > width - 20) {
     position.x =  - 20;
   }
}

//Players spaceship
void display() {
  fill(0, 150, 255);
  
  triangle(position.x, position.y - 25, position.x - 20, position.y + 20, position.x + 20, position.y + 20);
}

}
  
 
