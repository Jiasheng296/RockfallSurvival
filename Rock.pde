class Rock {
  PVector position;
  PVector velocity;
  PVector acceleration;
  float radius;
  float[] outline;

  Rock(float r) {
    radius = r;
    position = new PVector(0, 0);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0.05f);
    outline = new float[8];
  }

  void update() {
velocity.add(acceleration);
velocity.y = constrain(velocity.y, 0, 7);
position.add(velocity);

    // Recycle the rock only after its entire shape leaves the window.
    if (position.y > height + radius) {
      reset();
    }
  }

  void display() {
    fill(150);
    stroke(75);
    strokeWeight(1.5f);
    beginShape();
    for (int i = 0; i < outline.length; i++) {
      float angle = TWO_PI * i / outline.length;
      float x = position.x + cos(angle) * radius * outline[i];
      float y = position.y + sin(angle) * radius * outline[i];
      vertex(x, y);
    }
    endShape(CLOSE);
  }

  void reset() {
    position.set(random(radius, width - radius), random(-250, -30));
    velocity.set(0, random(2, 5));
    acceleration.set(0, 0.05f);

    // Choose a new irregular outline once, not every frame.
    for (int i = 0; i < outline.length; i++) {
      outline[i] = random(0.78f, 1.0f);
    }
  }
}
