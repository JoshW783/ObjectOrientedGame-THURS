class Player {
  
 PVector position;
 PVector velocity;
 PVector acceleration;
 PImage sprite;
 
 //Where the player will start
Player(float x, float y, PImage playerImage) {
  position = new PVector(x, y);
  velocity = new PVector(0, 0);
  acceleration = new PVector(0, 0);
  
  //Ship Image
sprite = playerImage;
}



//Updates player's movement
void update() {
  
acceleration.x = 0;
   
    //Player moves left if left key is pressed
    if (keyPressed) {
      if(keyCode == LEFT) {
 acceleration.x = - 0.5;
    }
  
  //Player moves right if right key is pressed

      if(keyCode == RIGHT) {
      acceleration.x = 0.5;
    }
  }
  
  //Makes the player able to move 
  velocity.add(acceleration);
  velocity.x = velocity.x * 0.9;
  position.add(velocity);
  
  //Creates barriers so player cannot leave the screen from the left side
  if (position.x < 35) {
    position.x = 35;
    velocity.x = 0;
  }
  
   //Creates barriers so player cannot leave the screen from the right side
   if (position.x > width - 35) {
     position.x = width - 35;
     velocity.x = 0;
   }
}

//Players spaceship
void display() {
  imageMode(CENTER);
  image(sprite, position.x, position.y, 70, 70);

}
}
 
 
