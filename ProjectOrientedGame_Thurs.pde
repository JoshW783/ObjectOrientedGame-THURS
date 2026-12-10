Player player;
Enemy[] enemies = new Enemy[12];
Laser[] lasers = new Laser[20];



int gameState = 0;

void setup() {
  size(600,600);
  
  //Creates the player near the bottom of the screen
  player = new Player(300, 530);
  
  //Creates 12 Enemies in 3 rows
  for (int i = 0; i < enemies.length; i++) {
    
    //Enemies starting Pos 
    float x = 100 + (i % 4) * 130;
    float y = 80 + (i / 4) * 70;
    
    enemies[i] = new Enemy(x, y);
  }
  //Creates the Lasers
  for (int i = 0; i < lasers.length; i++) {
    lasers[i] = new Laser();
    
  }
}

void draw() {
  background(0);
  
  if (gameState == 0) {
  
    player.update();
    player.display();
    
    //Updates the enemies and displays them
    for (int i = 0; i < enemies.length; i++) {
      if(enemies[i].alive == true) {
      enemies[i].update();
      enemies[i].display();
    }
  }
  
  //Checks to see if lasers are working and being displayed
  for (int i = 0; i < lasers.length; i++) {
    
    if (lasers[i].on == true) {
      lasers[i].update();
      lasers[i].display();
      
      //Checks if the laser hits the enemy
      for (int ii = 0; ii < enemies.length; ii++) {
        
if (lasers[i].on == true && enemies[ii].alive == true) {
  
  //Compares the lasers pos with the enemies pos
  if (lasers[i].position.x > enemies[ii].position.x - 20 && lasers[i].position.x < enemies[ii].position.x + 20 && lasers[i].position.y > enemies[ii].position.y - 20 && lasers[i].position.y < enemies[ii].position.y + 20) {
    
    //if the enemy is hit then the laser will disappear
    enemies[ii].alive = false;
    lasers[i].on = false;
  }
}
      }
      
      //Makes the laser disappear when exiting the screen 
      if (lasers[i].position.y < 0) {
        lasers[i].on = false;
      }
    }
  }
  
  //Sees how many enemies are alive
  int remaining = 0;
  
  for(int i = 0; i < enemies.length; i++) {
    if (enemies[i].alive == true) {
      remaining = remaining + 1;
    }
  }

  
  //changes to the winning screen when theres no enemies
  if(remaining == 0) {
    gameState = 1;
  }
  

  
  } else {
  
  //Displays the win or lose screen 
  background(0);
  fill(255);
  textSize(40);
  
  if (gameState == 1) {
    text("YOU WIN, Press R to Restart", 100, 300);
  } else { 
    text( "YOU LOSE, Press R to Restart", 100, 300);
  }
}
}

void keyPressed() {
  
  //Shoots a laser if spacebar is pressed
  if (key == ' ' && gameState == 0) {
    
    boolean fired = false;
    
    //Laser that is not being used
    for (int i = 0; i < lasers.length; i++) {
      if (lasers[i].on == false && fired == false) {
        
        //Places laser on top of player
        lasers[i].shoot(player.position.x, player.position.y - 25);
        fired = true;
      }
    }
  }
  
  //Restart the game when r is pressed
  if (key == 'r') {
    
    //Returns games to playing
    gameState = 0;
    
    //Reset the player's starting position
    player = new Player (300, 530);
    
    //Creates all the enemies back at starting position
    for (int i = 0; i < enemies.length; i++) {
    
      
      float x = 100 + (i % 4) * 130;
      float y = 80 + ( i / 4) * 70;
    
      
      enemies[i] = new Enemy(x, y);
    }
    
    for (int i = 0; i < lasers.length; i ++) {
      lasers[i].on = false;
    }
  }
}
      
      
      

  
  
  
  
