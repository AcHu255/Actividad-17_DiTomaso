// TA-TE-TÍ 2D
// Archivo: tateti.pde
// Instrucciones: Hacer clic en las casillas para jugar
// X y O se alternan automáticamente

int[][] board = new int[3][3];
boolean xTurn = true;
boolean gameEnded = false;
String winner = "";
int[] winLine = null; // Para almacenar la línea ganadora [tipo, índice]

void setup() {
  size(300, 350);
  textAlign(CENTER, CENTER);
  textSize(20);
  resetGame();
}

void draw() {
  background(240);
  drawBoard();
  drawTurnIndicator();
  checkWin();
  
  if (gameEnded) {
    displayWinner();
    drawResetButton();
  }
}

void resetGame() {
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      board[i][j] = 0;
    }
  }
  xTurn = true;
  gameEnded = false;
  winner = "";
  winLine = null;
}

void drawBoard() {
  stroke(50);
  strokeWeight(3);
  
  // Dibujar líneas del tablero
  for (int i = 1; i < 3; i++) {
    line(i * 100, 0, i * 100, 300);
    line(0, i * 100, 300, i * 100);
  }
  
  // Dibujar las fichas
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (board[i][j] == 1) {
        drawX(i, j);
      } else if (board[i][j] == 2) {
        drawO(i, j);
      }
    }
  }
  
  // Dibujar línea ganadora
  if (winLine != null) {
    drawWinningLine();
  }
}

void drawX(int i, int j) {
  stroke(255, 50, 50);
  strokeWeight(5);
  line(i * 100 + 15, j * 100 + 15, (i + 1) * 100 - 15, (j + 1) * 100 - 15);
  line(i * 100 + 15, (j + 1) * 100 - 15, (i + 1) * 100 - 15, j * 100 + 15);
}

void drawO(int i, int j) {
  noFill();
  stroke(50, 50, 255);
  strokeWeight(5);
  ellipse(i * 100 + 50, j * 100 + 50, 70, 70);
}

void drawTurnIndicator() {
  fill(0);
  textSize(16);
  if (!gameEnded) {
    String turnText = xTurn ? "Turno: X" : "Turno: O";
    fill(xTurn ? color(255, 50, 50) : color(50, 50, 255));
    text(turnText, width/2, 315);
  }
}

void displayWinner() {
  fill(0, 180);
  rect(0, 100, width, 100);
  
  fill(255);
  textSize(24);
  if (winner.equals("EMPATE")) {
    text("¡EMPATE!", width/2, 150);
  } else {
    text("¡Ganó " + winner + "!", width/2, 150);
  }
}

void drawResetButton() {
  fill(100, 200, 100);
  rect(75, 320, 150, 25, 5);
  fill(255);
  textSize(14);
  text("REINICIAR", width/2, 332);
}

void mousePressed() {
  if (gameEnded) {
    // Verificar clic en botón de reinicio
    if (mouseX > 75 && mouseX < 225 && mouseY > 320 && mouseY < 345) {
      resetGame();
    }
    return;
  }
  
  int i = mouseX / 100;
  int j = mouseY / 100;
  
  if (i >= 0 && i < 3 && j >= 0 && j < 3 && board[i][j] == 0) {
    board[i][j] = xTurn ? 1 : 2;
    xTurn = !xTurn;
  }
}

void checkWin() {
  if (gameEnded) return;
  
  // Verificar filas
  for (int j = 0; j < 3; j++) {
    if (board[0][j] != 0 && board[0][j] == board[1][j] && board[1][j] == board[2][j]) {
      winner = board[0][j] == 1 ? "X" : "O";
      winLine = new int[]{0, j}; // tipo 0 = fila
      gameEnded = true;
      return;
    }
  }
  
  // Verificar columnas
  for (int i = 0; i < 3; i++) {
    if (board[i][0] != 0 && board[i][0] == board[i][1] && board[i][1] == board[i][2]) {
      winner = board[i][0] == 1 ? "X" : "O";
      winLine = new int[]{1, i}; // tipo 1 = columna
      gameEnded = true;
      return;
    }
  }
  
  // Verificar diagonal principal
  if (board[0][0] != 0 && board[0][0] == board[1][1] && board[1][1] == board[2][2]) {
    winner = board[0][0] == 1 ? "X" : "O";
    winLine = new int[]{2, 0}; // tipo 2 = diagonal principal
    gameEnded = true;
    return;
  }
  
  // Verificar diagonal secundaria
  if (board[0][2] != 0 && board[0][2] == board[1][1] && board[1][1] == board[2][0]) {
    winner = board[0][2] == 1 ? "X" : "O";
    winLine = new int[]{3, 0}; // tipo 3 = diagonal secundaria
    gameEnded = true;
    return;
  }
  
  // Verificar empate
  boolean full = true;
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (board[i][j] == 0) {
        full = false;
        break;
      }
    }
  }
  
  if (full) {
    winner = "EMPATE";
    gameEnded = true;
  }
}

void drawWinningLine() {
  stroke(50, 255, 50);
  strokeWeight(8);
  
  int type = winLine[0];
  int index = winLine[1];
  
  if (type == 0) { // Fila horizontal
    line(10, index * 100 + 50, 290, index * 100 + 50);
  } else if (type == 1) { // Columna vertical
    line(index * 100 + 50, 10, index * 100 + 50, 290);
  } else if (type == 2) { // Diagonal principal
    line(10, 10, 290, 290);
  } else if (type == 3) { // Diagonal secundaria
    line(10, 290, 290, 10);
  }
}
