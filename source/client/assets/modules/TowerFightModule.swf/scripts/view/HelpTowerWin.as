package view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HelpTowerWin extends PopUpWindow
   {
      
      public static const NAME:String = "HelpTowerWin";
      
      public function HelpTowerWin()
      {
         super(466,322,UIManager.getUISkin("win_guide"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_black");
         _loc1_.x = 20;
         _loc1_.y = 40;
         _loc1_.setSize(420,240);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("towerfight.27"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 30;
         _loc2_.y = 48;
         _loc2_.width = 395;
         _loc2_.wordWrap = true;
         _loc2_.multiline = true;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("towerfight.28"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 30;
         _loc3_.y = _loc2_.y + _loc2_.height + 10;
         _loc3_.width = 395;
         _loc3_.wordWrap = true;
         _loc3_.multiline = true;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("towerfight.29"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 30;
         _loc4_.y = _loc3_.y + _loc3_.height + 10;
         _loc4_.width = 395;
         _loc4_.wordWrap = true;
         _loc4_.multiline = true;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("towerfight.30"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 30;
         _loc5_.y = _loc4_.y + _loc4_.height + 10;
         _loc5_.width = 395;
         _loc5_.wordWrap = true;
         _loc5_.multiline = true;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("towerfight.32"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 30;
         _loc6_.y = _loc5_.y + _loc5_.height + 10;
         _loc6_.width = 395;
         _loc6_.wordWrap = true;
         _loc6_.multiline = true;
         addChild(_loc6_);
         var _loc7_:Button = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc7_.x = 185;
         _loc7_.y = 285;
         addChild(_loc7_);
         _loc7_.addEventListener(MouseEvent.CLICK,this.onClick);
         this.isLive = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

