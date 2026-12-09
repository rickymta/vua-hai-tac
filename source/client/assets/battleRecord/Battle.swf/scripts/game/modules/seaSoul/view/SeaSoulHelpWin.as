package game.modules.seaSoul.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SeaSoulHelpWin extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.seaSoul.view.SeaSoulHelpWin";
      
      public static const WIDTH:int = 463;
      
      public static const HEIGHT:int = 420;
      
      private var _confrimBtn:Button;
      
      public function SeaSoulHelpWin()
      {
         super(WIDTH,HEIGHT,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(448,294);
         pane.addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         _loc2_.x = 16;
         pane.addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_verdana_0xffed89_12px;
         _loc3_.leading = 4;
         var _loc4_:UISkin = UIManager.getUISkin("train_bg");
         _loc4_.setSize(416,102);
         _loc4_.y = 10;
         _loc2_.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("seaSoul.31"),TextFormatLib.format_verdana_0x00FF00_14px);
         _loc5_.x = 162;
         _loc5_.y = 12;
         _loc2_.addChild(_loc5_);
         var _loc6_:Label = new Label("",_loc3_);
         _loc6_.x = 8;
         _loc6_.y = 32;
         _loc6_.width = 400;
         _loc6_.wordWrap = true;
         _loc6_.mouseEnabled = false;
         _loc6_.multiline = true;
         var _loc7_:XMLList = XmlManager.getXml("seaSoulhelp").top;
         _loc6_.htmlText = _loc7_.toString();
         _loc2_.addChild(_loc6_);
         var _loc8_:UISkin = UIManager.getUISkin("train_bg");
         _loc8_.width = 416;
         _loc8_.height = 164;
         _loc8_.y = 120;
         _loc2_.addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("seaSoul.32"),TextFormatLib.format_verdana_0x00FF00_14px);
         _loc9_.x = 162;
         _loc9_.y = 124;
         _loc2_.addChild(_loc9_);
         var _loc10_:Label = new Label("",_loc3_);
         _loc10_.x = 8;
         _loc10_.y = 145;
         _loc10_.width = 400;
         _loc10_.wordWrap = true;
         _loc10_.mouseEnabled = false;
         _loc10_.multiline = true;
         var _loc11_:XMLList = XmlManager.getXml("seaSoulhelp").buttom;
         _loc10_.htmlText = _loc11_.toString();
         _loc2_.addChild(_loc10_);
         this._confrimBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this._confrimBtn.x = WIDTH - this._confrimBtn.width >> 1;
         this._confrimBtn.y = _loc1_.height + 40;
         this.addChild(this._confrimBtn);
         this._confrimBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.height = this._confrimBtn.y + this._confrimBtn.height + 10;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

