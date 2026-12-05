Button b1 = new Button(650,400,"Start");
public String statusEffect = "health";                       // current buff type
Icon protagIcon = new Icon(350,500,30,false);                // the player
Icon statusEffectTest = new Icon(450,375,50,statusEffect);   // the collectable
Stage stageOneTest = new Stage(statusEffect);                // the level

void mouseClicked() {
  b1.mouseClicked();
}

// Runs once at the start
void setup(){
  frameRate(90);
  size(1300,600);
  stageOneTest.startingPos();   // place the debuffs
}
 

void draw(){
  if (!stageOneTest.startScreen(b1)) {
    return;
  }
  
  background(128);
  fill(255);
  rect(0,0,1300,100);
  rect(0,500,1300,100);
  //Game Borders
  stageOneTest.drawStatusBars();                                  // draw the stat bars
  stageOneTest.drawStage();                                       // move the debuffs
  stageOneTest.drawDebuffs();                                     // draw the debuffs
  stageOneTest.debuffCollisions(protagIcon,statusEffectTest);     // check debuff hits
  statusEffectTest.drawIcon();                                    // draw the collectable
  statusEffectTest.collectableMovement(stageOneTest);             // move the collectable
  protagIcon.collect(statusEffectTest,stageOneTest);              // check collectable pickup
  protagIcon.protagMovement();                                    // handle key input
  fill(125,125,200);                                              //colors the protagonist
  protagIcon.drawIcon();                                          // draw the player
  protagIcon.jump();                                              // apply jumping/gravity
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
