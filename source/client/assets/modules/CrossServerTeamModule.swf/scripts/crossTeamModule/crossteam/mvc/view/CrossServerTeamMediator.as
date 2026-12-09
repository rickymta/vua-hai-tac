package crossTeamModule.crossteam.mvc.view
{
   import crossTeamModule.TeamName.mvc.CreateTeamWindow;
   import crossTeamModule.crossteam.mvc.model.DataProxy;
   import crossTeamModule.crossteam.mvc.model.ServiceProxy;
   import crossTeamModule.crossteam.mvc.view.components.CrossServerTeamComp;
   import crossTeamModule.crossteam.mvc.view.components.MemberComp;
   import crossTeamModule.crossteam.mvc.view.components.TeamComp;
   import crossTeamModule.utils.GL;
   import crossTeamModule.vo.TeamVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.modules.MenuInfo;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.TextStyle;
   import util.openModule;
   
   public class CrossServerTeamMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "CrossServerTeamMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var nameWindow:CreateTeamWindow;
      
      public function CrossServerTeamMediator(param1:CrossServerTeamComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
         this.comp.closeHander = this._close;
      }
      
      override public function onRemove() : void
      {
         if(this.comp.buyTimes)
         {
            this.comp.buyTimes.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         }
         if(this.comp.pageNav)
         {
            this.comp.pageNav.removeEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
         }
         this.comp.removeEventListener(TextEvent.LINK,this._linkHandler);
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.TEAM_UPDATA,NoticeConst.CREATE_CROSS_TEAM_NAME,NoticeConst.CROSSTEAM_SENDLEAVE,NoticeConst.HAVE_TEAM_CLOSEWINDOW];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.initTeamList(this._dataProxy.dataVO.singlePageShowMax);
               this.comp.updateTeamList(this._dataProxy.currentPageTeams(this.comp.pageNav.currentPage),this._dataProxy.dataVO.singlePageShowMax,false);
               this.comp.initMemberInfo(this._dataProxy.dataVO.maxPlayerNum,this._dataProxy.restrictionTypes());
               this.comp.updateMemberInfo(this._dataProxy.dataVO.myTeam,this._dataProxy.dataVO.maxPlayerNum,false);
               this.comp.pageNav.totalPage = this._dataProxy.dataVO.totalPages;
               this.comp.pageNav.currentPage = 1;
               this.comp.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
               this.comp.addEventListener(TextEvent.LINK,this._linkHandler);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.TEAM_UPDATA:
               this.comp.pageNav.totalPage = this._dataProxy.dataVO.totalPages;
               if(this.comp.pageNav.currentPage > this.comp.pageNav.totalPage)
               {
                  this.comp.pageNav.currentPage = this.comp.pageNav.totalPage;
               }
               this.comp.updateTeamList(this._dataProxy.currentPageTeams(this.comp.pageNav.currentPage),this._dataProxy.dataVO.singlePageShowMax,this._dataProxy.dataVO.leader);
               this.comp.updateMemberInfo(this._dataProxy.dataVO.myTeam,this._dataProxy.dataVO.maxPlayerNum,this._dataProxy.dataVO.leader);
               break;
            case NoticeConst.CREATE_CROSS_TEAM_NAME:
               _loc2_ = String(this._noteBody);
               this._serviceProxy.create(1,_loc2_);
               break;
            case NoticeConst.CROSSTEAM_SENDLEAVE:
               this._serviceProxy.createLeave();
               MainData.getInstance().teamChallengeData.isJoin = false;
               break;
            case NoticeConst.HAVE_TEAM_CLOSEWINDOW:
               this.comp.isLeave = false;
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:TeamVO = null;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  if(this._dataProxy.dataVO.linkViewUser)
                  {
                     MenuInfo.show(Core.stg.mouseX,Core.stg.mouseY,this._dataProxy.dataVO.linkViewUser[0],[1,2,3,4],this._dataProxy.dataVO.linkViewUser[1]);
                     this._dataProxy.dataVO.linkViewUser = null;
                  }
                  else
                  {
                     switch(_loc2_.name)
                     {
                        case CrossServerTeamComp.BTN_CREAT:
                           this.nameWindow = new CreateTeamWindow();
                           PopUpCenter.addPopUp(CreateTeamWindow.NAME,this.nameWindow,true,true);
                           break;
                        case CrossServerTeamComp.BTN_DISMISS:
                           this._serviceProxy.dismiss();
                           break;
                        case MemberComp.BTN_DEL:
                           this._serviceProxy.kickout((_loc2_.parent as MemberComp).data.id);
                           break;
                        case CrossServerTeamComp.BTN_START:
                           if(this._dataProxy.startCheck())
                           {
                              this._serviceProxy.startCS();
                              this.comp.isLeave = false;
                           }
                           else
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":this._dataProxy.dataVO.teamPlayerNumLimitTip,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           break;
                        case TeamComp.BTN_JOIN:
                           _loc3_ = (_loc2_.parent as TeamComp).data;
                           if(_loc3_.members.length == this._dataProxy.dataVO.maxPlayerNum)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_JOIN_MAX,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(_loc3_.typeID == 3 && MainData.getInstance().userData.guild_id != _loc3_.guildID)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_JOIN_NO_SAME_GUILD,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(_loc3_.typeID == 2 && MainData.getInstance().userData.group_id != _loc3_.groupID)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_JOIN_NO_SAME_GROUP,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(this._dataProxy.dataVO.myTeam)
                           {
                              if(this._dataProxy.dataVO.leader)
                              {
                                 this._serviceProxy.dismiss();
                              }
                              else
                              {
                                 this._serviceProxy.quit();
                              }
                              this._dataProxy.dataVO.wantJoinTeamID = _loc3_.id;
                           }
                           else
                           {
                              this._serviceProxy.join(_loc3_.id);
                           }
                           break;
                        case CrossServerTeamComp.BTN_QUIT:
                           this._serviceProxy.quit();
                           break;
                        case CrossServerTeamComp.BTN_SHOUT:
                           this._dataProxy.invite();
                           break;
                        case CrossServerTeamComp.BTN_EXCHANGE:
                           openModule(ModuleName.SHOP_EXCHANGE_MODULE,true,ExchangeConfig.BLOOD_STAR_SHOP,true,true);
                           break;
                        case CrossServerTeamComp.BTN_BUY_TIMES:
                           this.comp.openBuyTimes(this._dataProxy.dataVO.receiveTimesCanBuy,this._dataProxy.dataVO.receiveTimesBought);
                     }
                  }
            }
         }
      }
      
      private function _pageChange(param1:PageNavigatorEvent) : void
      {
         this.comp.updateTeamList(this._dataProxy.currentPageTeams(param1.currentPage),this._dataProxy.dataVO.singlePageShowMax,this._dataProxy.dataVO.leader);
      }
      
      private function _linkHandler(param1:TextEvent) : void
      {
         var _loc2_:Array = param1.text.split(TextStyle.CHAR_UNDERLINE);
         switch(_loc2_[0])
         {
            case MemberComp.EVENT_VIEW_USER_INFO:
               this._dataProxy.dataVO.linkViewUser = [_loc2_[1],_loc2_[2]];
         }
      }
      
      private function _close() : void
      {
         this._serviceProxy.leave();
      }
      
      public function get comp() : CrossServerTeamComp
      {
         return viewComponent as CrossServerTeamComp;
      }
   }
}

