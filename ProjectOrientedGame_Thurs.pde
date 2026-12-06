Player player;
Enemy[] enemies = new Enemy[12];
Laser[] lasers = new Laser[20];


int gameState = 0;

void setup() {
  size(600,600);
  
  //Creates the player near the bottom of the screen
  player = Player(300, 530);
  
  //Creates 12 Enemies in 3 rows
  for (int i = 0; i < enemies.length; i++) {
    
    //Enemies starting Pos 
    float x = 
    float y = 
    
    enemies[i] = new Enemy(x, y);
  }
  //Creates the Lasers
  for (int i = 0; i < lasers.length; i++) {
    lasers[i] = new Laser();
    
  }
}
  

  
  
  
  
