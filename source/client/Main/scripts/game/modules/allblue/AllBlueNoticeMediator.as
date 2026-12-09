package game.modules.allblue
{
   import game.modules.allblue.constConfig.AllBlueFishConst;
   import game.modules.allblue.dataVO.SubordinateFishData;
   import game.modules.allblue.ui.AllBlueNoticeWindow;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class AllBlueNoticeMediator extends Mediator
   {
      
      public static const NAME:String = "game.modules.allblue.AllBlueNoticeMediator";
      
      private var _noticeWin:AllBlueNoticeWindow;
      
      public function AllBlueNoticeMediator(param1:Object = null)
      {
         super(NAME);
      }
      
      private function showAllBlueNoticeWindow() : void
      {
         var _loc1_:AllBlueNoticeProxy = facade.retrieveProxy(AllBlueNoticeProxy.NAME) as AllBlueNoticeProxy;
         if(_loc1_)
         {
            _loc1_.isShowing = true;
            if(PopUpCenter.containsWin(AllBlueNoticeWindow.NAME))
            {
               PopUpCenter.removePopUp(AllBlueNoticeWindow.NAME);
            }
            this._noticeWin = new AllBlueNoticeWindow();
            this._noticeWin.closeHander = this.handleWindowClose;
            this._noticeWin.showHander = this.showHandler;
            PopUpCenter.addPopUp(AllBlueNoticeWindow.NAME,this._noticeWin,true,false);
         }
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:AllBlueNoticeProxy = facade.retrieveProxy(AllBlueNoticeProxy.NAME) as AllBlueNoticeProxy;
         _loc2_.getSubordianteFishList();
      }
      
      private function handleWindowClose() : void
      {
         var _loc1_:AllBlueNoticeProxy = facade.retrieveProxy(AllBlueNoticeProxy.NAME) as AllBlueNoticeProxy;
         if(_loc1_)
         {
            _loc1_.isShowing = false;
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:AllBlueNoticeProxy = null;
         var _loc3_:Vector.<SubordinateFishData> = null;
         var _loc4_:int = 0;
         switch(param1.getName())
         {
            case AllBlueFishConst.SHOW_NOTICE_FISH:
               _loc2_ = facade.retrieveProxy(AllBlueNoticeProxy.NAME) as AllBlueNoticeProxy;
               _loc3_ = _loc2_.subordinateFishDataArr;
               this._noticeWin && this._noticeWin.setSobornidateData(_loc3_);
               break;
            case NoticeConst.NOTICE_IMG_CLICK:
               _loc4_ = int(param1.getBody());
               if(_loc4_ == NoticeInfoLib.ALLBLUE_FISH)
               {
                  this.showAllBlueNoticeWindow();
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.NOTICE_IMG_CLICK,AllBlueFishConst.SHOW_NOTICE_FISH];
      }
   }
}

