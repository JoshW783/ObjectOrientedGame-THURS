Player player;
Enemy[] enemies = new Enemy[12];
Laser[] lasers = new Laser[20];

// Enemy shooting
Laser[] enemyLasers = new Laser[4];
int enemyShotTimer = 0;

int gameState = 0;
PImage ShipImage;
PImage SkullImage;

void setup() {
  size(600, 600);

  // Images for player and enemies
  ShipImage = loadImage("Ship.png");
  SkullImage = loadImage("Skull.png");

  // Creates the player near the bottom of the screen
  player = new Player(300, 530, ShipImage);

  // Creates 12 enemies in 3 rows
  for (int i = 0; i < enemies.length; i++) {
    float x = 100 + (i % 4) * 130;
    float y = 80 + (i / 4) * 70;
    enemies[i] = new Enemy(x, y, SkullImage);
  }

  // Creates player lasers
  for (int i = 0; i < lasers.length; i++) {
    lasers[i] = new Laser();
  }

  // Creates 4 enemy lasers
  for (int i = 0; i < enemyLasers.length; i++) {
    enemyLasers[i] = new Laser();
  }
}

void draw() {
  background(0);

  if (gameState == 0) {
    player.update();
    player.display();

    // Updates and displays the enemies
    for (int i = 0; i < enemies.length; i++) {
      if (enemies[i].alive == true) {
        enemies[i].update();
        enemies[i].display();
      }
    }

    // Checks player lasers
    for (int i = 0; i < lasers.length; i++) {
      if (lasers[i].on == true) {
        lasers[i].update();
        lasers[i].display();

        // Checks if the laser hits an enemy
        for (int ii = 0; ii < enemies.length; ii++) {
          if (lasers[i].on == true && enemies[ii].alive == true) {
            if (lasers[i].position.x > enemies[ii].position.x - 20 &&
                lasers[i].position.x < enemies[ii].position.x + 20 &&
                lasers[i].position.y > enemies[ii].position.y - 20 &&
                lasers[i].position.y < enemies[ii].position.y + 20) {

              enemies[ii].alive = false;
              lasers[i].on = false;
            }
          }
        }

        // Makes player laser disappear at the top
        if (lasers[i].position.y < 0) {
          lasers[i].on = false;
        }
      }
    }

    // ENEMY SHOOTING
    enemyShotTimer++;

    // Makes the first 4 enemies shoot every 90 frames
    if (enemyShotTimer > 90) {
      for (int i = 0; i < 4; i++) {
        if (enemies[i].alive == true && enemyLasers[i].on == false) {
          enemyLasers[i].enemyShoot(
            enemies[i].position.x,
            enemies[i].position.y + 20
          );
        }
      }

      enemyShotTimer = 0;
    }

    // Updates and displays enemy lasers
    for (int i = 0; i < enemyLasers.length; i++) {
      if (enemyLasers[i].on == true) {
        enemyLasers[i].update();
        enemyLasers[i].display();

        // Checks if an enemy laser hits the player
        if (enemyLasers[i].position.x > player.position.x - 35 &&
            enemyLasers[i].position.x < player.position.x + 35 &&
            enemyLasers[i].position.y > player.position.y - 35 &&
            enemyLasers[i].position.y < player.position.y + 35) {
          gameState = 2;
        }

        // Allows enemy laser to be reused
        if (enemyLasers[i].position.y > height) {
          enemyLasers[i].on = false;
        }
      }
    }

    // Sees how many enemies are alive
    int remaining = 0;

    for (int i = 0; i < enemies.length; i++) {
      if (enemies[i].alive == true) {
        remaining = remaining + 1;
      }
    }

    // Changes to the winning screen when there are no enemies
    if (remaining == 0) {
      gameState = 1;
    }

  } else {
    // Displays the win or lose screen
    background(0);
    fill(255);
    textSize(40);

    if (gameState == 1) {
      text("YOU WIN, Press R to Restart", 100, 300);
    } else {
      text("YOU LOSE, Press R to Restart", 100, 300);
    }
  }
}

void keyPressed() {

  // Shoots a laser if spacebar is pressed
  if (key == ' ' && gameState == 0) {
    boolean fired = false;

    for (int i = 0; i < lasers.length; i++) {
      if (lasers[i].on == false && fired == false) {
        lasers[i].shoot(player.position.x, player.position.y - 25);
        fired = true;
      }
    }
  }

  // Restarts the game when R is pressed
  if (key == 'r') {
    gameState = 0;
    enemyShotTimer = 0;

    // Resets the player's starting position
    player = new Player(300, 530, ShipImage);

    // Creates enemies back at their starting positions
    for (int i = 0; i < enemies.length; i++) {
      float x = 100 + (i % 4) * 130;
      float y = 80 + (i / 4) * 70;
      enemies[i] = new Enemy(x, y, SkullImage);
    }

    // Resets player lasers
    for (int i = 0; i < lasers.length; i++) {
      lasers[i].on = false;
    }

    // Resets enemy lasers
    for (int i = 0; i < enemyLasers.length; i++) {
      enemyLasers[i].on = false;
    }
  }
}
