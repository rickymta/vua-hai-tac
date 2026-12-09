package pushtowerfight.view
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class PushCopyBigView extends UISprite
   {
      
      public var oneTower:MovieClip;
      
      public var twoTower:MovieClip;
      
      public var threeTower:MovieClip;
      
      public var fourTower:MovieClip;
      
      public var fiveTower:MovieClip;
      
      public var bigArray:Array = [];
      
      public var towerLevel1:UISkin;
      
      public var towerLevel2:UISkin;
      
      public var towerLevel3:UISkin;
      
      public var towerLevel4:UISkin;
      
      public var towerLevel5:UISkin;
      
      public var towerLevel6:UISkin;
      
      public var towerLevelArray:Array = [];
      
      public function PushCopyBigView()
      {
         super();
         this.oneTower = AssetManager.getMc("bigTower1");
         this.oneTower.visible = false;
         this.oneTower.x = 10;
         this.oneTower.y = 10;
         addChild(this.oneTower);
         this.twoTower = AssetManager.getMc("bigTower2");
         this.twoTower.visible = false;
         this.twoTower.x = 10;
         this.twoTower.y = 10;
         addChild(this.twoTower);
         this.threeTower = AssetManager.getMc("bigTower3");
         this.threeTower.visible = false;
         this.threeTower.x = 10;
         this.threeTower.y = 10;
         addChild(this.threeTower);
         this.fourTower = AssetManager.getMc("bigTower4");
         this.fourTower.visible = false;
         this.fourTower.x = 10;
         this.fourTower.y = 10;
         addChild(this.fourTower);
         this.fiveTower = AssetManager.getMc("bigTower5");
         this.fiveTower.visible = false;
         this.fiveTower.x = 10;
         this.fiveTower.y = 10;
         addChild(this.fiveTower);
         this.bigArray.push(this.oneTower,this.twoTower,this.threeTower,this.fourTower,this.fiveTower);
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
         this.towerLevelArray.push(this.towerLevel1,this.towerLevel2,this.towerLevel3,this.towerLevel4,this.towerLevel5,this.towerLevel6);
         this.towerLevel6.filters = [FilterLib.enbaleFilter];
         this.oneTower.small6.filters = [FilterLib.enbaleFilter];
         this.oneTower.small6.enabled = false;
         this.twoTower.small6.filters = [FilterLib.enbaleFilter];
         this.twoTower.small6.enabled = false;
         this.threeTower.small6.filters = [FilterLib.enbaleFilter];
         this.threeTower.small6.enabled = false;
         this.fourTower.small6.filters = [FilterLib.enbaleFilter];
         this.fourTower.small6.enabled = false;
         this.fiveTower.small6.filters = [FilterLib.enbaleFilter];
         this.fiveTower.small6.enabled = false;
      }
   }
}

