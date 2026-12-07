// Icon: used for both the player square and the collectable items
public class Icon{
  int iconX;              // x position
  int iconY;              // y position
  int iconSize;           // width/height of the square
  int iconFloor = 470;    // y position of the ground for jumping
  int delta = 10;         // horizontal move speed
  int bounce = -8;        // (currently unused)
  boolean collectable = true;    // true if this icon is a collectable
  String buffType;        // "health", "grades", or "social"
  PImage icon = new PImage(iconX,iconY,ARGB,1);
  float velocity = 0;    // vertical speed
  float gravity = 0.6;   // downward acceleration
  boolean isJumping = true;
  int newEffect = 1;
  boolean penalty = false;
  
  // Constructor for the player
  public Icon(int x,int y, int size, boolean c){
    iconX = x;
    iconY = y;
    iconSize = size;
    collectable = c;
  }
  
  // Constructor for a collectable with a buff type
  public Icon(int x,int y, int size, String s){
    iconX = x;
    iconY = y;
    iconSize = size;
    buffType = s;
  }

  
  public void loadIcon(){
     if(collectable == false){
       icon = loadImage("protagIcon.png");
    } else { 
       icon = loadImage("collectable.png");
    }
  }
  
  // Draw the icon as a square
  public void drawIcon(){
      image(icon, iconX, iconY);
  }
  
  // Handle keyboard controls for the player
  
  public void protagMovement(){
      // Search the list to check which keys are currently held
      if(!isJumping && (isKeyHeld('W') || isKeyHeld(UP))){
        startJump();
      }
      if (isKeyHeld('A') || isKeyHeld(LEFT))  iconX -= delta;
      if (isKeyHeld('D') || isKeyHeld(RIGHT)) iconX += delta;

      // Keep the player inside the screen
      iconX = constrain(iconX, 0, width - iconSize);
      iconY = constrain(iconY, 100, height - 50);

  }
  
  // Scroll the collectable left; wrap to the right side when it leaves the screen
  public void collectableMovement(Stage stage){
    if (iconX > 0 - iconSize) {
        iconX -= stage.stageDelta;
      } else {
        iconX= width + iconSize;
        stage.schedule();
        
        
        if(buffType.equals("health") &&!penalty){
          stage.health -= 25;
          penalty = true;
        } else if(buffType.equals("grades")){
          stage.grades -= 25;
          penalty = true;
        } else if(buffType.equals("social")){
          stage.social -= 25;
          penalty = true;
        }
        if(iconX < width){
          penalty = false;
        }
        
      if(newEffect == 1){
        buffType = "health";
        newEffect++;
      } else if(newEffect == 2){
        buffType = "grades";
        newEffect++;
      } else if(newEffect == 3){
        buffType = "social";
        newEffect++;
      } else if(newEffect == 4){
        buffType = "health";
        newEffect = 1;
      }
        statusEffect = buffType;
      }
      statusEffect = buffType;
  }
  
  // Check if the player touches a collectable and apply its effect
  public void collect(Icon collectable, Stage stage){
    // Check horizontal collision
    boolean horizontalCollision = iconX < collectable.iconX + collectable.iconSize && iconX + iconSize > collectable.iconX;

  // Check vertical collision
  boolean verticalCollision = iconY < collectable.iconY + collectable.iconSize && iconY + iconSize > collectable.iconY;

  // Collect item if both conditions are true
  if(horizontalCollision && verticalCollision) {

  // Advance schedule when collected
  stage.schedule();

  // Increase matching stat
  if(collectable.buffType.equals("health")) {
    stage.health += 10;
  }
  else if(collectable.buffType.equals("grades")) {
    stage.grades += 10;
  }
  else if(collectable.buffType.equals("social")) {
    stage.social += 10;
  }

  // Advance the collectable's effect
  collectable.nextEffect();

  // Respawn collectable
  collectable.iconX = width + collectable.iconSize;
  collectable.iconY = height - (int)(Math.random() * 100) - 150;
}
    // Update the global status effect (used by the debuffs)
    statusEffect = collectable.buffType;
  }
  
  // Getter for the buff type
  public String bufftype(){
    return buffType;
  }
  
  
  
  // Update the player's vertical position while jumping
  public void jump(){
     // Apply gravity if jumping
    
  if (isJumping) {
    iconY += velocity;
    velocity += gravity;

    // Stop jump when rectangle hits "ground"
    if (iconY >= iconFloor) {
      iconY = iconFloor-iconSize;
      isJumping = false;
      velocity = 0;
      }
    }
  }
  
  public void nextEffect() {
  if(newEffect == 1) {
    buffType = "grades";
    newEffect = 2;
  }
  else if(newEffect == 2) {
    buffType = "social";
    newEffect = 3;
  }
  else if(newEffect == 3) {
    buffType = "health";
    newEffect = 4;
  }
  else if(newEffect == 4) {
    buffType = "health";
    newEffect = 1;
  }

  statusEffect = buffType;
}
  
  
  // Launch the player upward
  private void startJump(){
    velocity = -12;
    isJumping = true;
  }
}
 
