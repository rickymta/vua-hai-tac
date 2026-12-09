package blacksmith.ui
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HammeringDescWin extends PopUpWindow
   {
      
      private var okBtn:Button;
      
      public function HammeringDescWin()
      {
         super(440,244,UIManager.getUISkin("win_guide"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(424,172);
         _loc1_.x = 8;
         _loc1_.y = 26;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 404;
         _loc1_.x = 18;
         _loc1_.y = 60;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("equipUpgrade.13"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 8;
         _loc2_.y = 36;
         _loc2_.width = 424;
         addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc3_.leading = 10;
         _loc2_ = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         _loc3_.leading = 0;
         _loc2_.x = 18;
         _loc2_.y = 70;
         _loc2_.multiline = true;
         _loc2_.wordWrap = true;
         _loc2_.width = 410;
         addChild(_loc2_);
         var _loc4_:String = Globalization.getString("equipUpgrade.8");
         _loc4_ = _loc4_ + Globalization.getString("equipUpgrade.9");
         _loc4_ = _loc4_ + Globalization.getString("equipUpgrade.10");
         _loc4_ = _loc4_ + Globalization.getString("equipUpgrade.11");
         _loc4_ = _loc4_ + Globalization.getString("equipUpgrade.12");
         _loc2_.htmlText = _loc4_;
         this.closeBtn.visible = false;
         this.okBtn = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = 182;
         this.okBtn.y = 204;
         addChild(this.okBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

