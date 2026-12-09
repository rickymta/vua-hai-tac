package game.modules.helpWindow
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.enum.TextLib;
   import util.Globalization;
   
   public class FormationHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "FormationHelpWindow";
      
      public function FormationHelpWindow()
      {
         super();
         isLive = false;
         setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData,-10);
         var _loc1_:Label = new Label(Globalization.getString("formation.46"),TextFormatLib.format_0xFFED89_12px);
         _loc1_.width = 435;
         _loc1_.height = 300;
         var _loc2_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc2_.x = 10;
         _loc2_.y = 30;
         _loc2_.setSize(435 + 25,_loc1_.textHeight + 25);
         _loc1_.x = _loc2_.x + 10;
         _loc1_.y = _loc2_.y + 10;
         addChild(_loc1_);
         setSize(482,_loc2_.height + 70);
         var _loc3_:Button = new Button(TextLib.text1,null,80);
         _loc3_.x = (this.width - _loc3_.width) / 2;
         _loc3_.y = _loc2_.y + _loc2_.height;
         _loc3_.addEventListener(MouseEvent.CLICK,this.mouseClickEvent);
         addChild(_loc3_);
      }
      
      private function mouseClickEvent(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

