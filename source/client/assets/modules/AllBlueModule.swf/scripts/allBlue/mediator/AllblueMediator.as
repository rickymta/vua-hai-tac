package allBlue.mediator
{
   import allBlue.util.AllBlueUtil;
   import allBlue.view.AllblueWindow;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.allblue.AllBlueBreedFishProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AllblueMediator extends PirateMediator
   {
      
      public static const NAME:String = "allBlue.mediator.AllblueMediator";
      
      private var _allblueWin:AllblueWindow;
      
      private var _showData:Object;
      
      public function AllblueMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._allblueWin = param1 as AllblueWindow;
         this._allblueWin.addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
      }
      
      private function showHandler(param1:ModuleEvent) : void
      {
         this._showData = param1.data;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc3_:AllBlueBreedFishProxy = null;
         var _loc1_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step41));
         var _loc2_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step59));
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step41))
         {
            this._allblueWin.showMaterialWin(_loc1_,_loc2_);
            sendNotification(NoticeConst.CS_ENTER_ALLBLUE);
         }
         else
         {
            this._allblueWin.showFishBg(_loc1_);
            sendNotification(NoticeConst.CS_GET_FISH_ORDER_INFO);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
         {
            if(!facade.hasProxy(AllBlueBreedFishProxy.NAME))
            {
               facade.registerProxy(new AllBlueBreedFishProxy());
            }
            _loc3_ = facade.retrieveProxy(AllBlueBreedFishProxy.NAME) as AllBlueBreedFishProxy;
            _loc3_ && _loc3_.stopAllTimer();
         }
         if(this._showData == AllBlueUtil.SHOW_ALLBLUE_LEVELUP && _loc1_ && _loc2_)
         {
            this._allblueWin.showAllblueLevelUpWin();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().openSwitchData,MainData.getInstance().closeGoldNoticeData];
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator(MaterialMediator.NAME);
         facade.removeMediator(MyFishMediator.NAME);
         facade.removeMediator(FriendFishMediator.NAME);
         facade.removeMediator(FriendWinMediator.NAME);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_FRIEND_FISH:
               this._allblueWin.updateAllBlueUI(false);
               if(this._allblueWin.friendListWin.listTab.selectedIndex == 0)
               {
                  sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
                     "curPage":this._allblueWin.friendListWin.pageBtn.currentPage,
                     "num":6
                  });
               }
               else
               {
                  sendNotification(NoticeConst.CS_GET_SUBORDINATE_LIST);
               }
               break;
            case NoticeConst.SC_GET_STEAL_FISH:
            case NoticeConst.SC_ENTER_FRIEND_WILL:
               this._allblueWin.friendListWin.updateFriendWin();
               break;
            case NoticeConst.STAGE_RESIZE:
               this._allblueWin.stageResize();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENTER_FRIEND_FISH,NoticeConst.STAGE_RESIZE,NoticeConst.SC_GET_STEAL_FISH,NoticeConst.SC_ENTER_FRIEND_WILL];
      }
   }
}

