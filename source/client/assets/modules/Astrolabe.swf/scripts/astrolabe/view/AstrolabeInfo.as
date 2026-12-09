package astrolabe.view
{
   import astrolabe.view.utils.GL;
   import astrolabe.view.utils.TextureName;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class AstrolabeInfo extends PopUpWindow
   {
      
      private var _title:String;
      
      private var _content:String;
      
      public function AstrolabeInfo(param1:String, param2:String, param3:int = 280, param4:int = 240)
      {
         super(param3,param4);
         isLive = false;
         this._title = param1;
         this._content = param2;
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
         setTitleImageData(UIManager.getUISkin(this._title).bitmapData,-12);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.PANE_BG)) as UISkin;
         _loc2_.x = 8;
         _loc2_.y = 30;
         _loc2_.setSize(256,166);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc3_.leading = 2;
         var _loc4_:Label = addChild(new Label(this._content,_loc3_)) as Label;
         _loc4_.x = 20;
         _loc4_.y = 40;
         _loc4_.wordWrap = true;
         _loc4_.width = 234;
         var _loc5_:Button = addChild(new Button(Globalization.getString(GL.BTN_CONFIRM),null,64,UIManager.getMultiUISkin(TextureName.BTN))) as Button;
         _loc5_.x = 112;
         _loc5_.y = 200;
         _loc5_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

