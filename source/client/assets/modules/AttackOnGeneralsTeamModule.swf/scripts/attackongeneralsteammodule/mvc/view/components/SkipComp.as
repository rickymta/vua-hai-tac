package attackongeneralsteammodule.mvc.view.components
{
   import attackongeneralsteammodule.mvc.view.utils.GL;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class SkipComp extends PopUpWindow
   {
      
      public static const NAME:String = "attackongeneralsteammodule.mvc.view.components.SkipComp";
      
      public static const BTN_CONFIRM:String = "btnConfirmSkipComp";
      
      public static const BTN_CANCEL:String = "btnCancelSkipComp";
      
      private var _w:Number = 600;
      
      public function SkipComp(param1:String)
      {
         super(this._w,200,UIManager.getUISkin("text_bg_17"),false);
         this.isLive = false;
         var _loc2_:Label = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc2_.x = 0;
         _loc2_.y = 50;
         _loc2_.width = this._w;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.htmlText = param1;
         var _loc3_:Button = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         _loc3_.x = 210;
         var _loc4_:Button = addChild(new Button(GL.CANCEL,null,80)) as Button;
         _loc4_.x = 310;
         _loc3_.y = _loc4_.y = _loc2_.y + _loc2_.textHeight + 20;
         _loc3_.name = BTN_CONFIRM;
         _loc4_.name = BTN_CANCEL;
         setSize(this._w,_loc3_.y + _loc3_.height + 50);
      }
   }
}

