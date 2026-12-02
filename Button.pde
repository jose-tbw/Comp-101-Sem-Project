public class Button {
  int xPos, yPos;
  String label;
  boolean buttonPressed = false;
  int w = 200;
  int h = 100;
 
  public Button (int x, int y, String s) {
    xPos = x;
    yPos = y;
    label = s;
  }
 
  public void display() {
    rectMode(CENTER);
    textAlign(CENTER, CENTER);
    textSize(64);
 
    if ( mouseX > xPos - w/2 && mouseX < xPos + w/2 && mouseY > yPos - h/2 && mouseY < yPos + h/2) {       
      fill(220);
    } else {
      fill(255);
    }
 
    stroke(125);
    rect(xPos, yPos, w, h);
 
    fill(0);
    text(label, xPos, yPos);
  }
  
  
public void mouseClicked() {
  if (mouseX >= xPos - w / 2 && mouseX <= xPos + w / 2 &&mouseY >= yPos - h / 2 && mouseY <= yPos + h / 2) {
    buttonPressed = true;
  }
}

  
  public boolean booleanVal(){
    return buttonPressed;
  }

  public boolean buttonPressed(){
    if(buttonPressed == true && mouseX >= xPos - 100 && mouseX <= xPos + 100 && mouseY >= yPos - 50 && mouseY <= yPos + 50){
      buttonPressed = true;
    }
    return buttonPressed;
  }

}
