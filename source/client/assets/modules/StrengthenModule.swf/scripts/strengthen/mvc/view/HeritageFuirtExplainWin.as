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
   
   public class HeritageFuirtExplainWin extends PopUpWindow
   {
      
      private var okBtn:Button;
      
      public function HeritageFuirtExplainWin(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc6_:Label = null;
         super(440,360,UIManager.getUISkin("win_guide"));
         var _loc5_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc5_.setSize(424,289);
         _loc5_.x = 8;
         _loc5_.y = 26;
         addChild(_loc5_);
         _loc5_ = UIManager.getUISkin("split_line2");
         _loc5_.width = 404;
         _loc5_.x = 18;
         _loc5_.y = 60;
         addChild(_loc5_);
         _loc6_ = new Label(Globalization.getString("Strengthen.73"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc6_.autoSize = "center";
         _loc6_.x = 8;
         _loc6_.y = 36;
         _loc6_.width = 424;
         addChild(_loc6_);
         var _loc7_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc7_.leading = 10;
         _loc6_ = new Label("",_loc7_,[FilterLib.glow_0x272727]);
         _loc7_.leading = 0;
         _loc6_.x = 18;
         _loc6_.y = 70;
         _loc6_.multiline = true;
         _loc6_.wordWrap = true;
         _loc6_.width = 400;
         addChild(_loc6_);
         var _loc8_:String = Globalization.getString("Strengthen.144");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.145");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.146");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.147");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.148");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.149");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.169");
         _loc8_ = _loc8_ + Globalization.getString("Strengthen.170");
         _loc6_.htmlText = _loc8_;
         this.closeBtn.visible = false;
         this.okBtn = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         this.okBtn.x = 182;
         this.okBtn.y = 320;
         addChild(this.okBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

