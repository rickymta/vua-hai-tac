package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PackPassWordLockB extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockBWindow";
      
      public function PackPassWordLockB()
      {
         super(320,200);
         this.setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
         _loc1_.width = this.width - 40;
         _loc1_.height = 150;
         _loc1_.x = 20;
         _loc1_.y = 35;
         this.addChild(_loc1_);
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.leading = 10;
         var _loc3_:Label = new Label();
         _loc3_.htmlText = Globalization.getString("PackPassWordLock.3");
         _loc3_.wordWrap = true;
         _loc3_.setTextFormat(_loc2_);
         _loc3_.width = 250;
         _loc3_.x = 35;
         _loc3_.y = 55;
         this.addChild(_loc3_);
         var _loc4_:Button = new Button(Globalization.getString("guide.6"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc4_.x = (this.width - _loc4_.width) / 2;
         _loc4_.y = 140;
         _loc4_.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addChild(_loc4_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

