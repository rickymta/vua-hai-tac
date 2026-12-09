package game.modules.mainUI.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class MergeServerRedressWin extends PopUpWindow
   {
      
      private var _content:String;
      
      public function MergeServerRedressWin(param1:String, param2:int = 300, param3:int = 240)
      {
         super(param2,param3);
         isLive = false;
         this._content = param1;
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         title = Globalization.getString("ui.54");
         var _loc2_:UISkin = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         _loc2_.x = 8;
         _loc2_.y = 30;
         var _loc3_:Label = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc3_.x = 28;
         _loc3_.y = 50;
         _loc3_.wordWrap = true;
         _loc3_.htmlText = this._content;
         _loc3_.width = 250;
         var _loc4_:Button = addChild(new Button(Globalization.getString("Gl.161"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         _loc4_.x = 112;
         _loc4_.y = _loc3_.y + _loc3_.textHeight + 40;
         _loc4_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         _loc2_.setSize(284,_loc4_.y - 40);
         setSize(this.width,_loc4_.y + 40);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

