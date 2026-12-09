package spirit.mvc.view.heritage
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HeritageDescWin extends PopUpWindow
   {
      
      public static const NAME:String = "HeritageDescWin";
      
      public function HeritageDescWin()
      {
         var _loc2_:Label = null;
         super(440,262,UIManager.getUISkin("win_guide"),false);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(424,185);
         _loc1_.x = 4;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 404;
         _loc1_.x = 14;
         _loc1_.y = 30;
         pane.addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("Strengthen.73"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 8;
         _loc2_.y = 8;
         _loc2_.width = 424;
         pane.addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc3_.leading = 10;
         _loc2_ = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         _loc3_.leading = 0;
         _loc2_.x = 12;
         _loc2_.y = 40;
         _loc2_.multiline = true;
         _loc2_.wordWrap = true;
         _loc2_.width = 415;
         _loc2_.mouseWheelEnabled = false;
         pane.addChild(_loc2_);
         _loc2_.htmlText = Globalization.getString("spirit.72");
         var _loc4_:Button = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         _loc4_.x = 182;
         _loc4_.y = 189;
         pane.addChild(_loc4_);
         _loc4_.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         param1.currentTarget.removeEventListener(MouseEvent.CLICK,this.doOk);
         PopUpCenter.removePopUp(HeritageDescWin.NAME);
      }
   }
}

