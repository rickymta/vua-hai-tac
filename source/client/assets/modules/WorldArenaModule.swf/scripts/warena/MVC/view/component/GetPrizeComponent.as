package warena.MVC.view.component
{
   import flash.events.Event;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   import warena.MVC.model.ArenaMainDataProxy;
   
   public class GetPrizeComponent extends UISprite
   {
      
      public static const END_SESSION:String = "NOTICE_END_SESSION";
      
      public var timecount:TimeCount;
      
      private var title:Label;
      
      private var titleValue:Label;
      
      public function GetPrizeComponent()
      {
         super();
         this.timecount = new TimeCount();
      }
      
      public function setLeftTime(param1:Number) : void
      {
         this.addUI();
         var _loc2_:Number = param1;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ > 0)
         {
            this.timecount.start(_loc2_,this.handleSecond,this.handleComplete);
         }
         else
         {
            this.handleComplete();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.timecount.dispose();
         this.timecount = null;
      }
      
      private function handleSecond() : void
      {
         if(this.titleValue)
         {
            this.titleValue.text = this.timecount.hourTimeString;
         }
      }
      
      private function handleComplete() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc4_)
         {
            _loc1_ = _loc4_.arenaModel.rewarLeftTime;
            _loc2_ = _loc1_ / (1000 * 60);
            _loc3_ = (_loc1_ - 1000 * 60 * _loc2_) / 1000;
         }
         this.titleValue.visible = false;
         this.title.text = "";
         this.dispatchEvent(new Event(END_SESSION));
      }
      
      private function addUI() : void
      {
         if(this.title == null)
         {
            this.title = new Label(Globalization.getString("arena.47") + ":",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
            this.addChild(this.title);
         }
         this.title.text = Globalization.getString("arena.47") + ":";
         this.title.x = 0;
         if(this.titleValue == null)
         {
            this.titleValue = new Label("",TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
            this.addChild(this.titleValue);
         }
         this.titleValue.x = this.title.x - 5;
         this.titleValue.y = this.title.y + 15;
         this.titleValue.visible = true;
      }
      
      private function removeUI() : void
      {
      }
   }
}

