package manlymodule.mvc.view.components
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import manlymodule.mvc.view.utils.GL;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class HelpComp extends PopUpWindow
   {
      
      public static const NAME:String = "manlymodule.mvc.view.components.HelpComp";
      
      private var _w:Number = 510;
      
      public function HelpComp(param1:String)
      {
         super(this._w,1);
         setTitleImageData(UIManager.getUISkin("helpTitle").bitmapData);
         this.isLive = false;
         var _loc2_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc2_.x = 6;
         _loc2_.y = 30;
         var _loc3_:Label = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 18;
         _loc3_.y = 46;
         _loc3_.width = this._w - 28;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.wordWrap = true;
         _loc3_.text = param1;
         _loc2_.setSize(this._w - 12,_loc3_.textHeight + 40);
         var _loc4_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc4_.x = this._w - 80 >> 1;
         _loc4_.y = _loc2_.y + _loc2_.height + 5;
         _loc4_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(this._w,_loc4_.y + _loc4_.height + 10);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

