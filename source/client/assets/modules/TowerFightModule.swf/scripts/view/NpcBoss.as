package view
{
   import flash.display.MovieClip;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import towerarms.ArmyModel;
   import util.Globalization;
   
   public class NpcBoss extends UISprite
   {
      
      public var circle:UISkin;
      
      public var personNpc:ArmyModel;
      
      public var ceng:Label;
      
      public var box:MovieClip;
      
      public var textBg:UISkin;
      
      public var data:Object;
      
      public var npcZhan:UISkin;
      
      public function NpcBoss()
      {
         super();
         this.circle = UIManager.getUISkin("tower_charater");
         this.circle.y = 20;
         addChild(this.circle);
         this.textBg = UIManager.getUISkin("text_bg_11");
         this.textBg.setSize(30,15);
         this.textBg.x = -20;
         this.textBg.y = -4;
         addChild(this.textBg);
         this.ceng = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.ceng.x = -20;
         this.ceng.y = -4;
         addChild(this.ceng);
         this.personNpc = new ArmyModel();
         this.personNpc.x = 44;
         this.personNpc.y = 55;
         addChild(this.personNpc);
         this.npcZhan = UIManager.getUISkin("npcMode");
         this.npcZhan.x = 65;
         this.npcZhan.y = 18;
         this.npcZhan.visible = false;
         addChild(this.npcZhan);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         this.circle.visible = true;
         this.ceng.text = String(param2 + 1) + Globalization.getString("towerfight.33");
         this.personNpc.modelURL = UrlManager.getCopyMapAssets("models",param1.standName + ".swf");
         this.personNpc.refreshModelAsset();
         if(param1.isNPCMode)
         {
            this.npcZhan.visible = true;
         }
      }
   }
}

