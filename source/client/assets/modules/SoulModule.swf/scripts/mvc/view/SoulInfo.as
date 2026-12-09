package mvc.view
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
   import mx.resources.ResourceManager;
   import util.Globalization;
   
   public class SoulInfo extends PopUpWindow
   {
      
      public static const NAME:String = "SoulInfo";
      
      public var submitBtn:Button;
      
      public function SoulInfo()
      {
         super(465,375,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 8;
         _loc1_.y = 32;
         _loc1_.width = 449;
         _loc1_.height = 300;
         this.addChild(_loc1_);
         this.submitBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this.submitBtn.x = 195;
         this.submitBtn.y = 335;
         this.addChild(this.submitBtn);
         this.submitBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_13");
         _loc2_.x = 28;
         _loc2_.y = 49;
         _loc2_.width = 412;
         _loc2_.height = 102;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_13");
         _loc3_.x = 28;
         _loc3_.y = 157;
         _loc3_.width = 412;
         _loc3_.height = 160;
         this.addChild(_loc3_);
         var _loc4_:Label = new Label(ResourceManager.getInstance().getString("Globalization","SoulI.5"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 194;
         _loc4_.y = 54;
         this.addChild(_loc4_);
         var _loc5_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc5_.leading = 5;
         var _loc6_:Label = new Label(ResourceManager.getInstance().getString("Globalization","SoulI.6"),_loc5_,[FilterLib.glow_0x272727]);
         _loc6_.x = 53;
         _loc6_.y = 78;
         _loc6_.mouseEnabled = false;
         _loc6_.htmlText = ResourceManager.getInstance().getString("Globalization","SoulI.7");
         this.addChild(_loc6_);
         var _loc7_:Label = new Label(ResourceManager.getInstance().getString("Globalization","SoulI.8"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 194;
         _loc7_.y = 162;
         this.addChild(_loc7_);
         var _loc8_:Label = new Label(ResourceManager.getInstance().getString("Globalization","SoulI.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 53;
         _loc8_.y = 185;
         this.addChild(_loc8_);
         var _loc9_:Label = new Label(ResourceManager.getInstance().getString("Globalization","SoulI.10"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.x = 53;
         _loc9_.y = 239;
         this.addChild(_loc9_);
         var _loc10_:Label = new Label(ResourceManager.getInstance().getString("Globalization","SoulI.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 53;
         _loc10_.y = 291;
         this.addChild(_loc10_);
         var _loc11_:Label = new Label("",_loc5_,[FilterLib.glow_0x272727]);
         _loc11_.x = 105;
         _loc11_.y = 185;
         _loc11_.mouseEnabled = false;
         _loc11_.htmlText = ResourceManager.getInstance().getString("Globalization","SoulI.13");
         this.addChild(_loc11_);
         var _loc12_:Label = new Label("",_loc5_,[FilterLib.glow_0x272727]);
         _loc12_.x = 105;
         _loc12_.y = 239;
         _loc12_.mouseEnabled = false;
         _loc12_.htmlText = ResourceManager.getInstance().getString("Globalization","SoulI.15");
         this.addChild(_loc12_);
         var _loc13_:Label = new Label("",_loc5_,[FilterLib.glow_0x272727]);
         _loc13_.x = 105;
         _loc13_.y = 291;
         _loc13_.htmlText = ResourceManager.getInstance().getString("Globalization","SoulI.17");
         this.addChild(_loc13_);
         _loc5_.leading = 0;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

