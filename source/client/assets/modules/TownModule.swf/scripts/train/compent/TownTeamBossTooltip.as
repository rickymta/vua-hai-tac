package train.compent
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TownTeamBossTooltip extends UISprite
   {
      
      public function TownTeamBossTooltip(param1:int)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         var _loc2_:XML = XmlManager.abyss_enemyanchorHash[param1];
         var _loc3_:UISkin = addChild(UIManager.getUISkin("info_bg")) as UISkin;
         _loc3_.setSize(224,85);
         var _loc4_:String = UrlManager.getHeroUrl(_loc2_.@armyIcon.toString());
         var _loc5_:String = Globalization.getString("townteamfight.6");
         var _loc6_:int = int(_loc2_.@armyLevel);
         var _loc7_:String = _loc2_.@armyName;
         var _loc8_:String = _loc2_.@victoryInfo;
         var _loc9_:UISprite = addChild(new UISprite()) as UISprite;
         _loc9_.x = 10;
         _loc9_.y = 10;
         var _loc10_:UISkin = _loc9_.addChild(UIManager.getUISkin("icon_bg")) as UISkin;
         _loc10_.setSize(70,70);
         var _loc11_:Icon = _loc9_.addChild(new Icon()) as Icon;
         _loc11_.setData(_loc4_);
         var _loc12_:Label = addChild(new Label(StringUtil.substitute("Lv.{0} {1}",_loc6_,_loc7_),TextFormatLib.format_0x00FF00_12px)) as Label;
         _loc12_.x = 80;
         _loc12_.y = 10;
         _loc3_ = addChild(UIManager.getUISkin("line2")) as UISkin;
         _loc3_.setSize(100,2);
         _loc3_.x = _loc12_.x;
         _loc3_.y = _loc12_.y + 25;
         var _loc13_:Label = addChild(new Label(_loc5_,TextFormatLib.format_0x178BF6_12px)) as Label;
         _loc13_.x = _loc12_.x;
         _loc13_.y = _loc3_.y + 10;
         var _loc14_:Label = addChild(new Label(_loc8_,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc14_.x = _loc12_.x;
         _loc14_.y = _loc13_.y + 20;
      }
   }
}

