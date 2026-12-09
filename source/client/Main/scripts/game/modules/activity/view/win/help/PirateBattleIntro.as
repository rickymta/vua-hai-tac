package game.modules.activity.view.win.help
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PirateBattleIntro extends PopUpWindow
   {
      
      public static const NAME:String = "PirateBattleIntro";
      
      public static const WIDTH:int = 463;
      
      public static const HEIGHT:int = 376;
      
      private var _confrimBtn:Button;
      
      private var _tf:TextFormat = new TextFormat("Verdana",12,16772489);
      
      private var _greenTF:TextFormat = new TextFormat("Verdana",12,65280);
      
      public function PirateBattleIntro()
      {
         var _loc5_:Label = null;
         super(WIDTH,HEIGHT,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         this._tf.leading = 3;
         this._greenTF.leading = 3;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(446,292);
         _loc1_.x = 8;
         _loc1_.y = 34;
         this.addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(448,272);
         _loc2_.y = 42;
         this.addChild(_loc2_);
         var _loc3_:Sprite = new Sprite();
         _loc3_.x = -8;
         _loc2_.addToPane(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("activity.41"),TextFormatLib.format_0x00FF00_12px_verdana);
         _loc4_.width = WIDTH;
         _loc4_.autoSize = "center";
         _loc3_.addChild(_loc4_);
         _loc5_ = new Label(Globalization.getString("activity.42"),this._tf);
         _loc5_.x = 40;
         _loc5_.y = _loc4_.y + _loc4_.height + 6;
         _loc5_.mouseEnabled = false;
         _loc3_.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("activity.43"),this._tf);
         _loc6_.x = 40;
         _loc6_.y = _loc5_.y + _loc5_.height;
         _loc6_.width = 380;
         _loc6_.wordWrap = true;
         _loc6_.mouseEnabled = false;
         _loc3_.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("activity.44"),this._tf);
         _loc7_.x = 40;
         _loc7_.y = _loc6_.y + _loc6_.height;
         _loc7_.width = 380;
         _loc7_.wordWrap = true;
         _loc7_.mouseEnabled = false;
         _loc3_.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("activity.45"),this._tf);
         _loc8_.x = 40;
         _loc8_.y = _loc7_.y + _loc7_.height;
         _loc8_.width = 380;
         _loc8_.wordWrap = true;
         _loc8_.mouseEnabled = false;
         _loc3_.addChild(_loc8_);
         var _loc9_:Label = new Label(Globalization.getString("activity.46"),this._tf);
         _loc9_.x = 40;
         _loc9_.y = _loc8_.y + _loc8_.height;
         _loc9_.width = 380;
         _loc9_.wordWrap = true;
         _loc9_.mouseEnabled = false;
         _loc3_.addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("activity.47"),this._tf);
         _loc10_.x = 40;
         _loc10_.y = _loc9_.y + _loc9_.height;
         _loc10_.width = 380;
         _loc10_.wordWrap = true;
         _loc10_.mouseEnabled = false;
         _loc3_.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("activity.48"),this._greenTF);
         _loc11_.x = 40;
         _loc11_.y = _loc10_.y + _loc10_.height;
         _loc11_.width = 380;
         _loc11_.wordWrap = true;
         _loc11_.mouseEnabled = false;
         _loc3_.addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.getString("activity.49"),this._tf);
         _loc12_.x = 40;
         _loc12_.y = _loc11_.y + _loc11_.height;
         _loc12_.width = 380;
         _loc12_.wordWrap = true;
         _loc12_.mouseEnabled = false;
         _loc3_.addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.getString("activity.56"),this._tf);
         _loc13_.x = 40;
         _loc13_.y = _loc12_.y + _loc12_.height;
         _loc13_.width = 380;
         _loc13_.wordWrap = true;
         _loc13_.mouseEnabled = false;
         _loc3_.addChild(_loc13_);
         var _loc14_:Label = new Label(Globalization.getString("activity.57"),this._tf);
         _loc14_.x = 40;
         _loc14_.y = _loc13_.y + _loc13_.height;
         _loc14_.width = 380;
         _loc14_.wordWrap = true;
         _loc14_.mouseEnabled = false;
         _loc3_.addChild(_loc14_);
         var _loc15_:Label = new Label(Globalization.getString("activity.58"),this._tf);
         _loc15_.x = 40;
         _loc15_.y = _loc14_.y + _loc14_.height;
         _loc15_.width = 380;
         _loc15_.wordWrap = true;
         _loc15_.mouseEnabled = false;
         _loc3_.addChild(_loc15_);
         var _loc16_:Label = new Label(Globalization.getString("activity.59"),this._greenTF);
         _loc16_.x = 40;
         _loc16_.y = _loc15_.y + _loc15_.height;
         _loc16_.width = 380;
         _loc16_.wordWrap = true;
         _loc16_.mouseEnabled = false;
         _loc3_.addChild(_loc16_);
         var _loc17_:Label = new Label(Globalization.getString("activity.60"),this._tf);
         _loc17_.x = 40;
         _loc17_.y = _loc16_.y + _loc16_.height;
         _loc17_.width = 380;
         _loc17_.wordWrap = true;
         _loc17_.mouseEnabled = false;
         _loc3_.addChild(_loc17_);
         var _loc18_:Label = new Label(Globalization.getString("activity.61"),this._tf);
         _loc18_.x = 40;
         _loc18_.y = _loc17_.y + _loc17_.height;
         _loc18_.width = 380;
         _loc18_.wordWrap = true;
         _loc18_.mouseEnabled = false;
         _loc3_.addChild(_loc18_);
         var _loc19_:Label = new Label(Globalization.getString("activity.63"),this._tf);
         _loc19_.x = 40;
         _loc19_.y = _loc18_.y + _loc18_.height;
         _loc19_.width = 380;
         _loc19_.wordWrap = true;
         _loc19_.mouseEnabled = false;
         _loc3_.addChild(_loc19_);
         this._confrimBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this._confrimBtn.x = WIDTH - this._confrimBtn.width >> 1;
         this._confrimBtn.y = HEIGHT - 45;
         this.addChild(this._confrimBtn);
         this._confrimBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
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

