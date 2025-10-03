// PADDLE 3D
// Archivo: paddle_3d.pde
// Instrucciones:
// Jugador 1: W (arriba) / S (abajo)
// Jugador 2: ↑ (arriba) / ↓ (abajo)
// ESPACIO: Comenzar partida
// R: Reiniciar marcador

PVector ballPos, ballSpeed;
float ballRadius = 10;
PVector paddle1Pos, paddle2Pos;
float paddleWidth = 10, paddleHeight = 60, paddleDepth = 10;
float paddleSpeed = 8;
int score1 = 0, score2 = 0;
boolean gameStarted = false;

void setup() {
  size(800, 400, P3D);
  ballPos = new PVector(width / 2, height / 2, 0);
  ballSpeed = new PVector(4, 3, 2);
  paddle1Pos = new PVector(30, height / 2 - paddleHeight / 2, 0);
  paddle2Pos = new PVector(width - 40, height / 2 - paddleHeight / 2, 0);
}

void draw() {
  background(20, 20, 40);
  
  // Iluminación
  ambientLight(50, 50, 50);
  pointLight(255, 255, 255, width/2, height/2, 200);
  directionalLight(150, 150, 150, 0, 0, -1);
  
  // Dibujar campo de juego
  drawField();
  
  // Mostrar marcador
  displayScore();
  
  if (!gameStarted) {
    displayStartMessage();
    return;
  }
  
  // Mover pelota
  ballPos.add(ballSpeed);
  
  // Colisiones con paredes superior e inferior
  if (ballPos.y - ballRadius < 0 || ballPos.y + ballRadius > height) {
    ballSpeed.y *= -1;
    ballPos.y = constrain(ballPos.y, ballRadius, height - ballRadius);
  }
  
  // Colisiones con paredes delantera y trasera (eje Z)
  if (ballPos.z - ballRadius < -100 || ballPos.z + ballRadius > 100) {
    ballSpeed.z *= -1;
  }
  
  // Punto para jugador 2 (pelota sale por la izquierda)
  if (ballPos.x < 0) {
    score2++;
    resetBall();
  }
  
  // Punto para jugador 1 (pelota sale por la derecha)
  if (ballPos.x > width) {
    score1++;
    resetBall();
  }
  
  // Colisión con paddle 1 (izquierda)
  if (ballPos.x - ballRadius < paddle1Pos.x + paddleWidth &&
      ballPos.x + ballRadius > paddle1Pos.x &&
      ballPos.y > paddle1Pos.y &&
      ballPos.y < paddle1Pos.y + paddleHeight &&
      abs(ballPos.z) < paddleDepth + ballRadius) {
    ballSpeed.x = abs(ballSpeed.x);
    ballPos.x = paddle1Pos.x + paddleWidth + ballRadius;
    // Agregar efecto de ángulo según dónde golpea
    float hitPos = (ballPos.y - paddle1Pos.y - paddleHeight/2) / (paddleHeight/2);
    ballSpeed.y += hitPos * 2;
  }
  
  // Colisión con paddle 2 (derecha)
  if (ballPos.x + ballRadius > paddle2Pos.x &&
      ballPos.x - ballRadius < paddle2Pos.x + paddleWidth &&
      ballPos.y > paddle2Pos.y &&
      ballPos.y < paddle2Pos.y + paddleHeight &&
      abs(ballPos.z) < paddleDepth + ballRadius) {
    ballSpeed.x = -abs(ballSpeed.x);
    ballPos.x = paddle2Pos.x - ballRadius;
    // Agregar efecto de ángulo según dónde golpea
    float hitPos = (ballPos.y - paddle2Pos.y - paddleHeight/2) / (paddleHeight/2);
    ballSpeed.y += hitPos * 2;
  }
  
  // Control de raquetas
  handlePaddleMovement();
  
  // Dibujar elementos
  drawPaddle(paddle1Pos, color(255, 100, 100));
  drawPaddle(paddle2Pos, color(100, 100, 255));
  drawBall();
}

void drawField() {
  // Línea central
  pushMatrix();
  translate(width/2, height/2, 0);
  stroke(255, 255, 255, 100);
  strokeWeight(2);
  for (int i = -200; i < 200; i += 30) {
    line(0, i, -50, 0, i+15, -50);
  }
  popMatrix();
  
  // Bordes del campo
  noFill();
  stroke(100, 100, 200);
  strokeWeight(3);
  pushMatrix();
  translate(width/2, height/2, 0);
  box(width, height, 200);
  popMatrix();
}

void drawPaddle(PVector pos, color c) {
  pushMatrix();
  translate(pos.x + paddleWidth/2, pos.y + paddleHeight/2, pos.z);
  
  fill(c);
  stroke(255);
  strokeWeight(1);
  box(paddleWidth, paddleHeight, paddleDepth * 2);
  
  popMatrix();
}

void drawBall() {
  pushMatrix();
  translate(ballPos.x, ballPos.y, ballPos.z);
  
  fill(255, 255, 100);
  stroke(255);
  strokeWeight(1);
  sphere(ballRadius);
  
  popMatrix();
}

void displayScore() {
  // Cambiar a 2D para el texto
  camera();
  hint(DISABLE_DEPTH_TEST);
  
  fill(255);
  textSize(32);
  textAlign(LEFT);
  text(score1, 50, 40);
  
  textAlign(RIGHT);
  text(score2, width - 50, 40);
  
  // Línea divisoria del marcador
  stroke(255, 100);
  strokeWeight(2);
  line(width/2, 20, width/2, 50);
  
  hint(ENABLE_DEPTH_TEST);
  
  // Volver a perspectiva 3D
  perspective();
}

void displayStartMessage() {
  camera();
  hint(DISABLE_DEPTH_TEST);
  
  fill(255, 255, 100);
  textSize(24);
  textAlign(CENTER);
  text("PADDLE 3D", width/2, height/2 - 40);
  
  fill(255);
  textSize(16);
  text("Jugador 1: W / S", width/2, height/2);
  text("Jugador 2: ↑ / ↓", width/2, height/2 + 25);
  
  fill(100, 255, 100);
  textSize(18);
  text("Presiona ESPACIO para comenzar", width/2, height/2 + 70);
  
  hint(ENABLE_DEPTH_TEST);
  perspective();
}

void handlePaddleMovement() {
  // Paddle 1 (W/S)
  if (keyPressed) {
    if (key == 'w' || key == 'W') {
      paddle1Pos.y -= paddleSpeed;
    }
    if (key == 's' || key == 'S') {
      paddle1Pos.y += paddleSpeed;
    }
    
    // Paddle 2 (Flechas)
    if (keyCode == UP) {
      paddle2Pos.y -= paddleSpeed;
    }
    if (keyCode == DOWN) {
      paddle2Pos.y += paddleSpeed;
    }
  }
  
  // Limitar movimiento de paddles
  paddle1Pos.y = constrain(paddle1Pos.y, 0, height - paddleHeight);
  paddle2Pos.y = constrain(paddle2Pos.y, 0, height - paddleHeight);
}

void resetBall() {
  ballPos = new PVector(width / 2, height / 2, 0);
  
  // Dirección aleatoria
  float angle = random(-PI/4, PI/4);
  float direction = random(1) > 0.5 ? 1 : -1;
  
  ballSpeed = new PVector(4 * direction, 3 * sin(angle), random(-2, 2));
  
  // Pausa breve
  delay(500);
}

void keyPressed() {
  if (!gameStarted && key == ' ') {
    gameStarted = true;
  }
  
  // Reiniciar juego con R
  if (key == 'r' || key == 'R') {
    score1 = 0;
    score2 = 0;
    resetBall();
    gameStarted = true;
  }
}
