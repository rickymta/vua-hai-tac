package allBlue.view.fish
{
   import allBlue.view.AllblueWindow;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FishIntroWin extends PopUpWindow
   {
      
      public static const NAME:String = "FishIntroWin";
      
      private var _submitBtn:Button;
      
      private var _tf:TextFormat = new TextFormat("Verdana",12,16772489);
      
      public function FishIntroWin()
      {
         super(463,416,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         this._tf.leading = 3;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(446,342);
         _loc1_.x = 8;
         _loc1_.y = 34;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("annouce_bg");
         _loc2_.setSize(412,145);
         _loc2_.x = 26;
         _loc2_.y = 46;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("annouce_bg");
         _loc3_.setSize(412,170);
         _loc3_.x = 26;
         _loc3_.y = 196;
         this.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("allBlueFish.75"),TextFormatLib.format_0x00FF00_12px);
         _loc4_.y = 50;
         _loc4_.width = 463;
         _loc4_.autoSize = "center";
         this.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("allBlueFish.76"),TextFormatLib.format_0x00FF00_12px);
         _loc5_.y = 198;
         _loc5_.width = 463;
         _loc5_.autoSize = "center";
         this.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("allBlueFish.77"),this._tf);
         _loc6_.x = 40;
         _loc6_.y = 70;
         _loc6_.mouseEnabled = false;
         this.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("allBlueFish.78"),this._tf);
         _loc7_.x = 40;
         _loc7_.y = 90;
         _loc7_.wordWrap = true;
         _loc7_.width = 390;
         _loc7_.mouseEnabled = false;
         this.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("allBlueFish.79"),this._tf);
         _loc8_.x = 40;
         _loc8_.y = 128;
         _loc8_.width = 390;
         _loc8_.wordWrap = true;
         _loc8_.mouseEnabled = false;
         this.addChild(_loc8_);
         var _loc9_:Label = new Label(StringUtil.substitute(Globalization.getString("allBlueFish.80"),AllblueWindow.breedTimesMax),this._tf);
         _loc9_.x = 40;
         _loc9_.y = 148;
         _loc9_.width = 390;
         _loc9_.wordWrap = true;
         _loc9_.mouseEnabled = false;
         this.addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("allBlueFish.81"),this._tf);
         _loc10_.x = 40;
         _loc10_.y = 220;
         _loc10_.width = 390;
         _loc10_.wordWrap = true;
         _loc10_.mouseEnabled = false;
         this.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("allBlueFish.82"),this._tf);
         _loc11_.x = 40;
         _loc11_.y = 270;
         _loc11_.width = 390;
         _loc11_.wordWrap = true;
         _loc11_.mouseEnabled = false;
         this.addChild(_loc11_);
         var _loc12_:Label = new Label(Globalization.getString("allBlueFish.83"),this._tf);
         _loc12_.x = 40;
         _loc12_.y = 320;
         _loc12_.width = 390;
         _loc12_.wordWrap = true;
         _loc12_.mouseEnabled = false;
         this.addChild(_loc12_);
         this._submitBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this._submitBtn.x = 195;
         this._submitBtn.y = 376;
         this.addChild(this._submitBtn);
         this._submitBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

