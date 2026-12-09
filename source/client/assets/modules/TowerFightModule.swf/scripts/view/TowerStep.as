package view
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TowerStep extends UISprite
   {
      
      public var redTower:MovieClip;
      
      public var monsterTower:MovieClip;
      
      public var hunderTower:MovieClip;
      
      public var fourTower:MovieClip;
      
      public var fiveTower:MovieClip;
      
      public var sixTower:MovieClip;
      
      public var towerLevel1:UISkin;
      
      public var towerLevel2:UISkin;
      
      public var towerLevel3:UISkin;
      
      public var towerLevel4:UISkin;
      
      public var towerLevel5:UISkin;
      
      public var towerLevel6:UISkin;
      
      public var openlevel1:Label;
      
      public var openlevel2:Label;
      
      public var openlevel3:Label;
      
      public var openlevel4:Label;
      
      public var openlevel5:Label;
      
      public var openlevel6:Label;
      
      public function TowerStep()
      {
         super();
         this.redTower = AssetManager.getMc("redHell");
         this.redTower.visible = false;
         this.redTower.x = 10;
         this.redTower.y = 10;
         addChild(this.redTower);
         this.monsterTower = AssetManager.getMc("monsterHell");
         this.monsterTower.visible = false;
         this.monsterTower.x = 10;
         this.monsterTower.y = 10;
         addChild(this.monsterTower);
         this.hunderTower = AssetManager.getMc("hungerHell");
         this.hunderTower.visible = false;
         this.hunderTower.x = 10;
         this.hunderTower.y = 10;
         addChild(this.hunderTower);
         this.fourTower = AssetManager.getMc("fourHell");
         this.fourTower.visible = false;
         this.fourTower.x = 10;
         this.fourTower.y = 10;
         addChild(this.fourTower);
         this.fiveTower = AssetManager.getMc("fiveTowerHell");
         this.fiveTower.visible = false;
         this.fiveTower.x = 10;
         this.fiveTower.y = 10;
         addChild(this.fiveTower);
         this.sixTower = AssetManager.getMc("sixTowerHell");
         this.sixTower.visible = false;
         this.sixTower.x = 10;
         this.sixTower.y = 10;
         addChild(this.sixTower);
         this.towerLevel1 = UIManager.getUISkin("tower_level1");
         this.towerLevel1.x = -20;
         this.towerLevel1.y = -200;
         addChild(this.towerLevel1);
         this.towerLevel2 = UIManager.getUISkin("tower_level2");
         this.towerLevel2.x = -20;
         this.towerLevel2.y = -124;
         addChild(this.towerLevel2);
         this.towerLevel3 = UIManager.getUISkin("tower_level3");
         this.towerLevel3.x = -20;
         this.towerLevel3.y = -48;
         addChild(this.towerLevel3);
         this.towerLevel4 = UIManager.getUISkin("tower_level4");
         this.towerLevel4.x = -20;
         this.towerLevel4.y = 28;
         addChild(this.towerLevel4);
         this.towerLevel5 = UIManager.getUISkin("tower_level5");
         this.towerLevel5.x = -20;
         this.towerLevel5.y = 104;
         addChild(this.towerLevel5);
         this.towerLevel6 = UIManager.getUISkin("tower_level6");
         this.towerLevel6.x = -20;
         this.towerLevel6.y = 180;
         addChild(this.towerLevel6);
      }
   }
}

