package strengthen.mvc.view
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
   
   public class HeritageExplanationWin extends PopUpWindow
   {
      
      private var okBtn:Button;
      
      public function HeritageExplanationWin()
      {
         var _loc2_:Label = null;
         super(440,220,UIManager.getUISkin("win_guide"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(424,148);
         _loc1_.x = 8;
         _loc1_.y = 26;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 404;
         _loc1_.x = 18;
         _loc1_.y = 60;
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("Strengthen.73"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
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
         var _loc4_:String = Globalization.getString("Strengthen.77");
         _loc4_ = _loc4_ + Globalization.getString("Strengthen.78");
         _loc4_ = _loc4_ + Globalization.getString("Strengthen.79");
         _loc4_ = _loc4_ + Globalization.getString("Strengthen.80");
         _loc2_.htmlText = _loc4_;
         this.closeBtn.visible = false;
         this.okBtn = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = 182;
         this.okBtn.y = 180;
         addChild(this.okBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

