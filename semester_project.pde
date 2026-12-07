Button b1 = new Button(650,400,"Start");
public String statusEffect = "health";                       // current buff type
Icon protagIcon = new Icon(350,500,30,false);                // the player
Icon statusEffectTest = new Icon(1000,375,50,statusEffect);   // the collectable
Stage stageOneTest = new Stage(statusEffect);                // the level

void mouseClicked() {
  b1.mouseClicked();
}

// Runs once at the start
void setup(){
  frameRate(60);
  size(1300,600);
  stageOneTest.startingPos();   // place the debuffs
  protagIcon.loadIcon();
  statusEffectTest.loadIcon();
}
 

void draw(){
  if (!stageOneTest.startScreen(b1)) {
    return;
  }
  
  background(128);
  fill(255);
  rect(0,0,1300,150);
  rect(0,500,1300,100);
  //Game Borders
  stageOneTest.drawStatusBars();
  stageOneTest.drawSchedule();
  stageOneTest.drawStage();
  stageOneTest.drawDebuffs();
  
  stageOneTest.debuffCollisions(protagIcon,statusEffectTest);
  stageOneTest.speedIncrease();

  statusEffectTest.drawIcon();
  statusEffectTest.collectableMovement(stageOneTest);

  protagIcon.collect(statusEffectTest,stageOneTest);
  protagIcon.protagMovement();

  protagIcon.drawIcon();
  protagIcon.jump();

  stageOneTest.endgame(protagIcon);
 
}
//PLayer movement
ArrayList<Integer> heldKeys = new ArrayList<Integer>();
// Helper method to search the ArrayList 
boolean isKeyHeld(int code) {
      return heldKeys.contains(code);
    }
    
      void keyPressed() {
      if (!heldKeys.contains(keyCode)) {
        heldKeys.add(keyCode);
      }
    }
    
      void keyReleased() {
      heldKeys.remove((Integer) keyCode);
    }
