// Rockfall Survival: avoid the falling rocks for 20 seconds.
final int PLAYING = 0;
final int WIN = 1;
final int LOSE = 2;
final int ROUND_LENGTH = 20000;

Player player;
Rock[] rocks;
boolean moveLeft = false;
boolean moveRight = false;
int gameState;
int startTime;
int elapsedTime;

void setup() {
  size(400, 400);
  frameRate(60);
  ellipseMode(CENTER);
  rectMode(CORNER);
  textAlign(CENTER, CENTER);

  player = new Player(200, 350);
  rocks = new Rock[5];
  for (int i = 0; i < rocks.length; i++) {
    rocks[i] = new Rock(12 + i * 2);
  }
  restartGame();
}

void draw() {
  if (gameState == PLAYING) {
    updateGame();
  }

  // The background communicates the current game state.
  if (gameState == WIN) {
    background(210, 245, 210);
  } else if (gameState == LOSE) {
    background(250, 210, 210);
  } else {
    background(255);
  }

  stroke(0);
  strokeWeight(1);
  line(0, 380, width, 380);
  for (int i = 0; i < rocks.length; i++) {
    rocks[i].display();
  }
  player.display();
  displayProgress();

  // Only two text calls are used for both end states.
  if (gameState != PLAYING) {
    noStroke();
    fill(255);
    rect(75, 151, 250, 98, 8);
    fill(30);
    textSize(28);
    text(gameState == WIN ? "You win!" : "Game over", width / 2, 181);
    textSize(16);
    text("Press R to restart", width / 2, 222);
  }
}

void updateGame() {
  elapsedTime = constrain(millis() - startTime, 0, ROUND_LENGTH);
  player.update();

  // Update the array and compare each rock with the player.
  for (int i = 0; i < rocks.length; i++) {
    rocks[i].update();
    float distance = PVector.dist(player.position, rocks[i].position);
    if (distance <= player.radius + rocks[i].radius) {
      gameState = LOSE;
      return;
    }
  }

  if (elapsedTime >= ROUND_LENGTH) {
    gameState = WIN;
  }
}

void displayProgress() {
  float progress = constrain(elapsedTime / (float) ROUND_LENGTH, 0, 1);
  noStroke();
  fill(255);
  rect(20, 20, 360, 12);
  fill(65, 175, 80);
  rect(20, 20, 360 * progress, 12);
  noFill();
  stroke(0);
  rect(20, 20, 360, 12);
}

void restartGame() {
  moveLeft = false;
  moveRight = false;
  player.reset();
  for (int i = 0; i < rocks.length; i++) {
    rocks[i].reset();
  }
  elapsedTime = 0;
  startTime = millis();
  gameState = PLAYING;
}

void keyPressed() {
  if (gameState != PLAYING) {
    if (key == 'r' || key == 'R') {
      restartGame();
    }
    return;
  }

  // Separate flags allow continuous movement while a key is held.
  if (key == CODED) {
    if (keyCode == LEFT) moveLeft = true;
    if (keyCode == RIGHT) moveRight = true;
  }
}

void keyReleased() {
  if (key == CODED) {
    if (keyCode == LEFT) moveLeft = false;
    if (keyCode == RIGHT) moveRight = false;
  }
}
