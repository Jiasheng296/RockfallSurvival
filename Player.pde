class Player {
  PVector position;
  PVector velocity;
  PVector acceleration;
  float radius = 17;
  float startX;
  float startY;

  Player(float x, float y) {
    startX = x;
    startY = y;
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
  }

  void update() {
    acceleration.set(0, 0);
    if (moveLeft) acceleration.x -= 0.6f;
    if (moveRight) acceleration.x += 0.6f;

    // Integrate acceleration and slow down when no direction is held.
    velocity.add(acceleration);
    if (acceleration.x == 0) {
      velocity.x *= 0.85f;
      if (abs(velocity.x) < 0.01f) velocity.x = 0;
    }
    velocity.x = constrain(velocity.x, -4, 4);
    position.add(velocity);

    // Keep the entire player within the window.
    if (position.x < radius) {
      position.x = radius;
      velocity.x = 0;
    } else if (position.x > width - radius) {
      position.x = width - radius;
      velocity.x = 0;
    }
    position.y = startY;
  }

  void display() {
    stroke(25, 70, 145);
    strokeWeight(2);
    fill(60, 135, 235);
    ellipse(position.x, position.y, radius * 2, radius * 2);
    noStroke();
    fill(20, 45, 80);
    ellipse(position.x - 6, position.y - 5, 4, 5);
    ellipse(position.x + 6, position.y - 5, 4, 5);
  }

  void reset() {
    position.set(startX, startY);
    velocity.set(0, 0);
    acceleration.set(0, 0);
  }
}
