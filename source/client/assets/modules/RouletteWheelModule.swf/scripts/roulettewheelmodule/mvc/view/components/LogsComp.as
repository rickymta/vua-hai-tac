package roulettewheelmodule.mvc.view.components
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import roulettewheelmodule.mvc.view.utils.GL;
   
   public class LogsComp extends PopUpWindow
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.view.components.LogsComp";
      
      private var _w:Number = 270;
      
      private var _h:Number = 316;
      
      public function LogsComp(param1:String)
      {
         super();
         setSize(this._w,this._h);
         setTitleImageData(UIManager.getUISkin("RouletteWheelModuleTitleLog").bitmapData,-12);
         var _loc2_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc2_.x = 6;
         _loc2_.y = 30;
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFED89_12px);
         _loc3_.wordWrap = true;
         _loc3_.width = 230;
         _loc3_.htmlText = param1;
         var _loc4_:ScrollPane = addChild(new ScrollPane(238,210)) as ScrollPane;
         _loc4_.addToPane(_loc3_);
         _loc4_.x = 20;
         _loc4_.y = 45;
         _loc2_.setSize(260,244);
         var _loc5_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc5_.x = 90;
         _loc5_.y = _loc2_.y + _loc2_.height;
         _loc5_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
      
      override public function get width() : Number
      {
         return this._w;
      }
      
      override public function get height() : Number
      {
         return this._h;
      }
   }
}

