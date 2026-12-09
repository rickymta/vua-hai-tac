package treasure.ui
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ExplainTreasure extends PopUpWindow
   {
      
      public static const NAME:String = "ExplainTreasure";
      
      public function ExplainTreasure(param1:int = 100, param2:int = 100)
      {
         super(360,240);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.x = 10;
         _loc3_.y = 28;
         _loc3_.setSize(340,175);
         this.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("treasureShip.9"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.wordWrap = true;
         _loc4_.multiline = true;
         _loc4_.width = 325;
         _loc4_.x = 25;
         _loc4_.y = 40;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("treasureShip.10"),TextFormatLib.format_0xFFB932_12px);
         _loc5_.wordWrap = true;
         _loc5_.multiline = true;
         _loc5_.width = 325;
         _loc5_.x = 25;
         _loc5_.y = _loc4_.y + _loc4_.height + 3;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("treasureShip.11"),TextFormatLib.format_0xFFB932_12px);
         _loc6_.wordWrap = true;
         _loc6_.multiline = true;
         _loc6_.width = 325;
         _loc6_.x = 25;
         _loc6_.y = _loc5_.y + _loc5_.height + 3;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("treasureShip.12"),TextFormatLib.format_0xFFB932_12px);
         _loc7_.wordWrap = true;
         _loc7_.multiline = true;
         _loc7_.width = 325;
         _loc7_.x = 25;
         _loc7_.y = _loc6_.y + _loc6_.height + 3;
         addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("treasureShip.13"),TextFormatLib.format_0xFFB932_12px);
         _loc8_.wordWrap = true;
         _loc8_.multiline = true;
         _loc8_.width = 325;
         _loc8_.x = 25;
         _loc8_.y = _loc7_.y + _loc7_.height + 3;
         addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("treasureShip.14"),TextFormatLib.format_0xFFB932_12px);
         _loc9_.wordWrap = true;
         _loc9_.multiline = true;
         _loc9_.width = 310;
         _loc9_.x = 25;
         _loc9_.y = _loc8_.y + _loc8_.height + 3;
         addChild(_loc9_);
         var _loc10_:Button = new Button(Globalization.getString("treasureShip.15"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc10_.x = 360 - _loc10_.width >> 1;
         _loc10_.y = 205;
         this.addChild(_loc10_);
         _loc10_.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

