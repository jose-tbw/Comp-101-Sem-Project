// Stage: handles the status bars, obstacles (debuffs), and stats
public class Stage{
  public int[] debuffsY = {500,450,500,450};   // y positions of debuffs
  boolean[] debuffHit = new boolean[4];        // tracks if a debuff was already hit
  int stageDelta = 10;                         // scroll speed
  int[] debuffsX = new int[4];                 // x positions of debuffs
  PImage debuffImage;
  PImage title = new PImage();
  int floor = 500;                             // y position of the ground
  int health = 100;                            // player stats
  int grades = 100;
  int social = 100;
  String debuff;
  int day = 1;
  int cycleCheck = 0;
  int scheduleComplete;
  final int ROW_NUMBER = 20;
  String task = "Morning Tasks";
  String dayString = "Monday";
  String scheduleText = "";
  
  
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
    
    int statDisplacement = 400;
    for(int i = 0; i < 3; i++){
      fill(0);
      noStroke();
      rect(30 + (i*statDisplacement),25,15,50);
      rect(50 + (i*statDisplacement),10,110,10);
      rect(50 + (i*statDisplacement),80,110,10);
      rect(165 + (i*statDisplacement),25,15,50);
      rect(180 + (i*statDisplacement),40,15,20);
    }
    fill(0);
    textSize(50);
    text("Health",275,50);
    text("Grades",675,50);
    text("Social",1075,50);
    
    
    if(health <= 33 && health >= 0){
     fill(125,0,0,200);
     rect(50,25,30,50);
     fill(128);
     rect(90,25,30,50);
     rect(130,25,30,50);
    } else if(health <= 66 && health >= 33){
     fill(252,217,13,200);
     rect(50,25,30,50);
     rect(90,25,30,50);
     fill(128);
     rect(130,25,30,50);
    } else {
     fill(0,128,0,200);
     rect(50,25,30,50);
     rect(90,25,30,50);
     rect(130,25,30,50);
    }
    
    if(grades <= 33 && grades >= 0){
     fill(125,0,0,200);
     rect(50 + (statDisplacement),25,30,50);
     fill(128);
     rect(90 + (statDisplacement),25,30,50);
     rect(130 + (statDisplacement),25,30,50);
    } else if(grades <= 66 && grades >= 33){
     fill(252,217,13,200);
     rect(50 + (statDisplacement),25,30,50);
     rect(90 + (statDisplacement),25,30,50);
     fill(128);
     rect(130 + (statDisplacement),25,30,50);
    } else {
     fill(0,128,0,200);
     rect(50 + (statDisplacement),25,30,50);
     rect(90 + (statDisplacement),25,30,50);
     rect(130 + (statDisplacement),25,30,50);
    }
    
    if(social <= 33 && social >= 0){
     fill(125,0,0,200);
     rect(50 + (2*statDisplacement),25,30,50);
     fill(128);
     rect(90 + (2*statDisplacement),25,30,50);
     rect(130 + (2*statDisplacement),25,30,50);
    } else if(social <= 66 && social >= 33){
     fill(252,217,13,200);
     rect(50 + (2*statDisplacement),25,30,50);
     rect(90 + (2*statDisplacement),25,30,50);
     fill(128);
     rect(130 + (2*statDisplacement),25,30,50);
    } else {
     fill(0,128,0,200);
     rect(50 + (2*statDisplacement),25,30,50);
     rect(90 + (2*statDisplacement),25,30,50);
     rect(130 + (2*statDisplacement),25,30,50);
    }


  }
  
  // Set the starting x positions of the debuffs, spaced 400 apart
  public void startingPos(){
    for (int i = 0; i < debuffsX.length;i++) {
      debuffsX[i] = width + (i * 400);
    }
    debuffImage = loadImage("debuffImage.png");
    title = loadImage("title.png");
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
    health = constrain(health, 0, 200);
    grades = constrain(grades, 0, 200);
    social = constrain(social, 0, 200);
  }
  
  // Draw each debuff as a rectangle on the floor
  public void drawDebuffs(){
    for(int i = 0; i < debuffsX.length; i++){      
      fill(i*75);   // different shade for each debuff
      rectMode(CORNERS);
      rect(debuffsX[i], floor, debuffsX[i] - 25, floor - 50);
      image(debuffImage, debuffsX[i] - 25, floor - 50);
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
   if(!(millis() <= 120000)){ 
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

// Advance the schedule when a task is collected or missed
public void schedule() {
  cycleCheck++;                 // one more task finished today

  // Move to the next day after all four tasks
  if(cycleCheck == 4) {
    cycleCheck = 0;
    day++;

    if(day > 5) {
      day = 1;
    }
  }
}

// Draw the NEXT task on the schedule
public void drawSchedule() {
  String[] days  = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday"};
  String[] tasks = {"Morning Tasks", "Classes", "Gym", "Sleep"};

  scheduleText = days[day - 1] + ": " + tasks[cycleCheck];

  fill(0);
  textAlign(CENTER);
  textSize(35);
  text(scheduleText, width/2, 550);
}

public void speedIncrease(){
  if(millis() <= 30000 && millis() >= 0){
    stageDelta = 5;
  } else if(millis() <= 60000 && millis() >= 30000){
    stageDelta = 7;
  } else if(millis() <= 90000 && millis() >= 60000){
    stageDelta = 10;
  } else if(millis() <= 120000 && millis() >= 90000){
    stageDelta = 15;
  }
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
