package experienceplate.mediator
{
   import experienceplate.proxy.ExperiencePlateProxy;
   import experienceplate.view.ExperiencePlateTakeWindow;
   import flash.events.Event;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.WindowEvent;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ExperiencePlateTakeMediator extends PirateMediator
   {
      
      public static const NAME:String = "ExperiencePlateTakeMediator";
      
      private var _ui:ExperiencePlateTakeWindow;
      
      private var index:int;
      
      public function ExperiencePlateTakeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._ui = param2 as ExperiencePlateTakeWindow;
         this._ui.showHander = this.showHander;
         this._ui.onClose = this.onClose;
      }
      
      private function onClose() : void
      {
         var txt:String;
         var okfun:Function = null;
         okfun = function():void
         {
            sendNotification(NoticeConst.EXPERIENCE_PLATE_DO_TAKE,0);
         };
         if(this.proxy.rouletteIndex < 0)
         {
            this._ui.dispatchEvent(new Event(WindowEvent.Window_Close));
            return;
         }
         txt = Globalization.getString("experienceplate.28");
         PopUpCenter.confirmWin(txt,okfun,null,0,true);
      }
      
      protected function get proxy() : ExperiencePlateProxy
      {
         return facade.retrieveProxy(ExperiencePlateProxy.NAME) as ExperiencePlateProxy;
      }
      
      private function showHander(param1:* = null) : void
      {
         this.index = -1;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < 4)
         {
            _loc2_.push({
               "base":param1.exp,
               "index":_loc3_
            });
            _loc3_++;
         }
         this._ui.list.clearAll();
         this._ui.list.addItems(_loc2_);
         this._ui.exp.text = param1.exp;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.RE_EXPERIENCE_PLATE_BATCH:
               this._ui.close();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_EXPERIENCE_PLATE_BATCH];
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

