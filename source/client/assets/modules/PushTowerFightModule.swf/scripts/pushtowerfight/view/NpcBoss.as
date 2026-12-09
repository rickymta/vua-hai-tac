package pushtowerfight.view
{
   import flash.display.MovieClip;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import towerarms.ArmyModel;
   
   public class NpcBoss extends UISprite
   {
      
      public var circle:UISkin;
      
      public var personNpc:ArmyModel;
      
      public var ceng:Label;
      
      public var box:MovieClip;
      
      public var textBg:UISkin;
      
      public var data:Object;
      
      public function NpcBoss()
      {
         super();
         this.circle = UIManager.getUISkin("tower_charater");
         this.circle.y = 20;
         addChild(this.circle);
         this.textBg = UIManager.getUISkin("text_bg_11");
         this.textBg.setSize(48,15);
         this.textBg.x = -20;
         this.textBg.y = -4;
         addChild(this.textBg);
         this.ceng = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.ceng.x = -20;
         this.ceng.y = -4;
         this.ceng.width = 48;
         this.ceng.autoSize = "center";
         addChild(this.ceng);
         this.personNpc = new ArmyModel();
         this.personNpc.x = 44;
         this.personNpc.y = 55;
         addChild(this.personNpc);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         var xml:* = undefined;
         var index:int = param1;
         var id:int = param2;
         xml = XmlManager.tuitu_army.children().(@armyId == index);
         this.circle.visible = true;
         this.ceng.text = xml.@name;
         this.personNpc.modelURL = UrlManager.getCopyMapAssets("models",xml.@modleName + ".swf");
         this.personNpc.refreshModelAsset();
      }
   }
}

