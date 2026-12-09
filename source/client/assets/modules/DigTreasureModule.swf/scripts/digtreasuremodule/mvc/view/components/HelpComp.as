package digtreasuremodule.mvc.view.components
{
   import digtreasuremodule.mvc.view.utils.GL;
   import digtreasuremodule.mvc.view.utils.TextureName;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HelpComp extends PopUpWindow
   {
      
      public static const NAME:String = "digtreasuremodule.mvc.view.components.HelpComp";
      
      public function HelpComp(param1:Array)
      {
         super();
         isLive = false;
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE_INFO).bitmapData,-10);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.PANE_BG_LIGHT)) as UISkin;
         _loc2_.x = 6;
         _loc2_.y = 30;
         var _loc3_:Array = [Globalization.getString(GL.EVENT_INFO),Globalization.getString(GL.GAME_INFO)];
         var _loc4_:Vector.<Label> = new Vector.<Label>(2,true);
         var _loc5_:Vector.<UISkin> = new Vector.<UISkin>(2,true);
         var _loc6_:Vector.<Label> = new Vector.<Label>(2,true);
         var _loc7_:int = 0;
         while(_loc7_ < 2)
         {
            _loc4_[_loc7_] = addChild(new Label(_loc3_[_loc7_],TextFormatLib.format_0x00FF00_14px)) as Label;
            _loc5_[_loc7_] = addChild(UIManager.getUISkin(TextureName.LINE2)) as UISkin;
            _loc6_[_loc7_] = addChild(new Label(param1[_loc7_],TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc5_[_loc7_].x = 14;
            _loc4_[_loc7_].x = _loc6_[_loc7_].x = 20;
            if(_loc7_ == 0)
            {
               _loc4_[0].y = 46;
            }
            else
            {
               _loc4_[1].y = _loc6_[0].y + _loc6_[0].textHeight + 16;
            }
            _loc5_[_loc7_].y = _loc4_[_loc7_].y + _loc4_[_loc7_].textHeight + 6;
            _loc6_[_loc7_].y = _loc5_[_loc7_].y + 6;
            _loc4_[_loc7_].autoSize = TextFieldAutoSize.CENTER;
            _loc4_[_loc7_].width = _loc6_[_loc7_].width = 470;
            _loc6_[_loc7_].wordWrap = true;
            _loc5_[_loc7_].setSize(478,2);
            _loc7_++;
         }
         _loc2_.setSize(488,_loc6_[1].y + _loc6_[1].textHeight + 6);
         var _loc8_:Button = addChild(new Button(Globalization.getString(GL.CONFIRM),null,80,UIManager.getMultiUISkin(TextureName.BTN_NORMAL))) as Button;
         _loc8_.x = 210;
         _loc8_.y = _loc2_.y + _loc2_.height + 6;
         _loc8_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         setSize(500,_loc8_.y + _loc8_.height + 10);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         close();
      }
   }
}

