// Stage: handles the status bars, obstacles (debuffs), and stats
public class Stage{
  public int[] debuffsY = {500,450,500,450};   // y positions of debuffs
  boolean[] debuffHit = new boolean[4];        // tracks if a debuff was already hit
  int stageDelta = 10;                         // scroll speed
  int[] debuffsX = new int[4];                 // x positions of debuffs
  int floor = 500;                             // y position of the ground
  int health = 100;                            // player stats
  int grades = 100;
  int social = 100;
  String debuff;
  final int ROW_NUMBER = 20;
  
  public Stage(String d){
    debuff = d;
  }
  
  // Draw the Health, Grades, and Social bars
  public void drawStatusBars(){
  background(128);
  fill(255);
  rectMode(CORNER);
  rect(0,0,1300,100);
  rect(0,500,1300,100);
    
    // Bar outlines and labels
    stroke(3);
    rectMode(CORNER);
    rect(10,10,200,30);
    rect(10,50,200,30);
    rect(230,10,200,30);
    textAlign(CENTER);
    fill(128);
    textSize(25);
    text("Health",100,32);
    text("Grades",100,74);
    text("Social",325,32);
    
    // Colored fill showing the current value of each stat
    noStroke();
    fill(0,125,0,128);
    rect(10,10,health,30);
    fill(125,0,0,128);
    rect(10,50,grades,30);
    fill(0,0,125,128);
    rect(230,10,social,30);

  }
  
  // Set the starting x positions of the debuffs, spaced 400 apart
  public void startingPos(){
    for (int i = 0; i < debuffsX.length;i++) {
      debuffsX[i] = width + (i * 400);
    }
  }
  
  // Scroll the debuffs left and keep the stats within limits
  public void drawStage(){
    for (int i = 0; i < debuffsX.length; i++) {
      if (debuffsX[i] > 0 - 200) {
        debuffsX[i] -= stageDelta;
      } else {
        // Wrap back to the right side
        debuffsX[i] = width + 200 + (i*400);
      }
  }
    // Stats stay between 25 and 200
    health = constrain(health, 25, 200);
    grades = constrain(grades, 25, 200);
    social = constrain(social, 25, 200);
  }
  
  // Draw each debuff as a rectangle on the floor
  public void drawDebuffs(){
    for(int i = 0; i < debuffsX.length; i++){      
      fill(i*75);   // different shade for each debuff
      rectMode(CORNERS);
      rect(debuffsX[i], floor, debuffsX[i] - 25, floor - 50);
    }
  }
  
   // Check if the player runs into a debuff and lower the matching stat
   public void debuffCollisions(Icon icon,Icon collectable){
     for(int i = 0; i < debuffsX.length; i++){
       boolean collision = (icon.iconX < debuffsX[i] + 50 && icon.iconX + icon.iconSize > debuffsX[i]) &&(icon.iconY < floor && icon.iconY + icon.iconSize > floor - 50);
       // Only apply the penalty once per hit
       if(collision && !debuffHit[i]){
        if(collectable.buffType.equals("health")){
          health -= 10;
        } else if(collectable.buffType.equals("grades")){
          grades -= 10;
        } else if(collectable.buffType.equals("social")){
          social -= 10;
        }
         debuffHit[i] = true;
      }
      
      // Reset once the player is no longer touching the debuff
      if(!collision){
        debuffHit[i] = false;
      }
    }
}

  public void endgame(Icon icon){
   if(!(millis() <= 30000)){ 
    stageDelta = 0;
    icon.delta = 0;
    background(0);
    if(health < 75 || social < 75 ||grades < 75){
      fill(0,125,0);
      textAlign(CENTER);
      text("Rough first start but you have time to pick it up.", width / 2,height /2); 
    } else if((health + social == 150) && grades >= 120){
      text("Good first start but you have room to improve.", width / 2,height /2);
    } else if(health + social + grades > 300){
      text("Great Start!", width / 2,height /2);
    }
   } else {
     //do nothing
   }
  }
  
   
public boolean startScreen(Button start) {
  background(0);

  // Game title
  fill(255);
  PImage title = new PImage();
  title = loadImage("title.png");
  image(title, 450, 50);
  // Instructions
  textAlign(CENTER);
  textSize(20);
  text("Use WAD or arrow keys to move", width / 2, height / 2);
  text("Collect items and avoid obstacles!", width / 2, height / 2 + 25);

  // Display the Start button
  start.display();

  // Return true when the button is clicked
  if (start.buttonPressed) {
    return true;
  }

  return false;
}

  
  // Return the x or y array of the debuffs
  public int[] returnArray(String string){
    if(string.equals("y")){
      return debuffsY;
    } else {
      return debuffsX;
    }
  }
}
