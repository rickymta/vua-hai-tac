package game.modules.arena
{
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ArenaNoticeMediator extends Mediator
   {
      
      public static const NAME:String = "ArenaNoticeMediator";
      
      private var hasIN:Boolean;
      
      public function ArenaNoticeMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.NOTICE_IMG_CLICK,NoticeConst.TOWN_IN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ArenaNoticeProxy = null;
         var _loc3_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.TOWN_IN:
               if(!this.hasIN)
               {
                  this.hasIN = true;
                  _loc2_ = AppFacade.instance.retrieveProxy(ArenaNoticeProxy.NAME) as ArenaNoticeProxy;
                  if(_loc2_)
                  {
                     _loc2_.requestArenaState();
                  }
               }
               break;
            case NoticeConst.NOTICE_IMG_CLICK:
               _loc3_ = int(param1.getBody());
               if(_loc3_ == NoticeInfoLib.BATTLEAREA)
               {
                  this.showArenaNoticeWindow();
               }
         }
      }
      
      private function showArenaNoticeWindow() : void
      {
         var _loc2_:Vector.<ArenaNoticeData> = null;
         var _loc3_:ArenaNoticeWindow = null;
         var _loc1_:ArenaNoticeProxy = AppFacade.instance.retrieveProxy(ArenaNoticeProxy.NAME) as ArenaNoticeProxy;
         if(_loc1_)
         {
            _loc1_.showing = true;
            _loc2_ = _loc1_.history.concat();
            _loc1_.resetData();
            if(PopUpCenter.containsWin(ArenaNoticeWindow.NAME))
            {
               PopUpCenter.removePopUp(ArenaNoticeWindow.NAME);
            }
            _loc3_ = new ArenaNoticeWindow();
            _loc3_.closeHander = this.handleWindowClose;
            PopUpCenter.addPopUp(ArenaNoticeWindow.NAME,_loc3_,true,false,_loc2_);
         }
      }
      
      private function fake() : void
      {
         var _loc1_:ArenaNoticeProxy = AppFacade.instance.retrieveProxy(ArenaNoticeProxy.NAME) as ArenaNoticeProxy;
         if(_loc1_)
         {
            _loc1_.fakeOneData();
         }
      }
      
      private function handleWindowClose() : void
      {
         var _loc1_:ArenaNoticeProxy = AppFacade.instance.retrieveProxy(ArenaNoticeProxy.NAME) as ArenaNoticeProxy;
         if(_loc1_)
         {
            _loc1_.showing = false;
            if(_loc1_.history.length > 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.NOTICE_INFOTIP,NoticeInfoLib.BATTLEAREA);
            }
         }
      }
   }
}

