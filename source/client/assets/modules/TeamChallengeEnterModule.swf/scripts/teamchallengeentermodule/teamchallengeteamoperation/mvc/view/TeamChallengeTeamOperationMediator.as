package teamchallengeentermodule.teamchallengeteamoperation.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.modules.MenuInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.DataProxy;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.ServiceProxy;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.model.vo.TeamVO;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.BuyChallengeTimesComp;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.DropPreviewComp;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.HelpInfoComp;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.MemberComp;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.TeamChallengeTeamOperationComp;
   import teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.TeamComp;
   import teamchallengeentermodule.utils.GL;
   import util.TextStyle;
   import util.openModule;
   
   public class TeamChallengeTeamOperationMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "teamchallengeentermodule.teamchallengeteamoperation.mvc.view.TeamChallengeTeamOperationMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function TeamChallengeTeamOperationMediator(param1:TeamChallengeTeamOperationComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         this.comp.showHander = this._show;
      }
      
      override public function onRemove() : void
      {
         if(this.comp.buyChallengeTimes)
         {
            this.comp.buyChallengeTimes.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         }
         if(this.comp.pageNav)
         {
            this.comp.pageNav.removeEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
         }
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(TextEvent.LINK,this._linkHandler);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.TEAM_CHALLENGE_TEAM_UPDATA,NoticeConst.TEAM_CHALLENGE_CHALLENGE_TIMES_UPDATA];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.copyInfo(this._dataProxy.dataVO.copyVO);
               this.comp.initTeamList(this._dataProxy.dataVO.singlePageShowMax);
               this.comp.pageNav.totalPage = this._dataProxy.dataVO.totalPages;
               this.comp.pageNav.currentPage = 1;
               this.comp.teamList(this._dataProxy.currentPageTeams(this.comp.pageNav.currentPage),this._dataProxy.dataVO.singlePageShowMax,false);
               this.comp.initMemberInfo(this._dataProxy.dataVO.copyVO.maxPlayerNum,this._dataProxy.restrictionTypes());
               this.comp.memberInfo(this._dataProxy.dataVO.myTeam,this._dataProxy.dataVO.copyVO.maxPlayerNum,false);
               this.comp.setRemainderTimes(this._dataProxy.dataVO.challengeRemainderTimes + "/" + this._dataProxy.dataVO.challengeTimesLimit,this._dataProxy.dataVO.exerciseRemainderTimes + "/" + this._dataProxy.dataVO.exerciseTimes);
               this.comp.initBuyChallengeTimes(this._dataProxy.dataVO.buyChallengeTimesGold);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.buyChallengeTimes.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
               this.comp.addEventListener(TextEvent.LINK,this._linkHandler);
               break;
            case NoticeConst.TEAM_CHALLENGE_TEAM_UPDATA:
               this.comp.pageNav.totalPage = this._dataProxy.dataVO.totalPages;
               if(this.comp.pageNav.currentPage > this.comp.pageNav.totalPage)
               {
                  this.comp.pageNav.currentPage = this.comp.pageNav.totalPage;
               }
               this.comp.teamList(this._dataProxy.currentPageTeams(this.comp.pageNav.currentPage),this._dataProxy.dataVO.singlePageShowMax,this._dataProxy.dataVO.leader);
               this.comp.memberInfo(this._dataProxy.dataVO.myTeam,this._dataProxy.dataVO.copyVO.maxPlayerNum,this._dataProxy.dataVO.leader);
               break;
            case NoticeConst.TEAM_CHALLENGE_CHALLENGE_TIMES_UPDATA:
               this.comp.setRemainderTimes(this._dataProxy.dataVO.challengeRemainderTimes + "/" + this._dataProxy.dataVO.challengeTimesLimit,this._dataProxy.dataVO.exerciseRemainderTimes + "/" + this._dataProxy.dataVO.exerciseTimes);
         }
      }
      
      private function _show(param1:Object) : void
      {
         var data:Object = param1;
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this._dataProxy.dataVO.copyVO = data[0];
         this._dataProxy.dataVO.purchasedChallengeTimes = data[1];
         this._dataProxy.dataVO.canBuyChallengeTimes = data[2];
         this._dataProxy.dataVO.challengeRemainderTimes = data[3];
         this._dataProxy.dataVO.exerciseRemainderTimes = data[4];
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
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
                        case TeamChallengeTeamOperationComp.BTN_BACK:
                           openModule(ModuleName.TEAM_CHALLENGE_CHOOSE_COPY_MODULE,true);
                           break;
                        case TeamChallengeTeamOperationComp.BTN_CREAT:
                           if(this._dataProxy.dataVO.challengeRemainderTimes + this._dataProxy.dataVO.exerciseRemainderTimes < 1)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_TIMES,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._serviceProxy.create(this.comp.restrictionTypeComboBox.selectedData.value);
                           }
                           break;
                        case TeamChallengeTeamOperationComp.BTN_DISMISS:
                           this._serviceProxy.dismiss();
                           break;
                        case MemberComp.BTN_DEL:
                           this._serviceProxy.kickout((_loc2_.parent as MemberComp).data.id);
                           break;
                        case TeamChallengeTeamOperationComp.BTN_START:
                           this._serviceProxy.startSelf();
                           break;
                        case TeamComp.BTN_JOIN:
                           _loc3_ = (_loc2_.parent as TeamComp).data;
                           if(_loc3_.members.length == this._dataProxy.dataVO.copyVO.maxPlayerNum)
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
                           else if(this._dataProxy.dataVO.challengeRemainderTimes + this._dataProxy.dataVO.exerciseRemainderTimes < 1)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_TIMES,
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
                        case TeamChallengeTeamOperationComp.BTN_QUIT:
                           this._serviceProxy.quit();
                           break;
                        case TeamChallengeTeamOperationComp.BTN_SHOUT:
                           this._dataProxy.invite();
                           break;
                        case TeamChallengeTeamOperationComp.BTN_BUY_CHALLENGE_TIMES:
                           this.comp.openBuyChallengeTimes(this._dataProxy.dataVO.canBuyChallengeTimes);
                           break;
                        case TeamChallengeTeamOperationComp.BTN_HELP:
                           PopUpCenter.addPopUp(HelpInfoComp.NAME,new HelpInfoComp(),true,true);
                           break;
                        case TeamChallengeTeamOperationComp.BTN_DROP_PREVIEW:
                           PopUpCenter.addPopUp(DropPreviewComp.NAME,new DropPreviewComp(this._dataProxy.dataVO.copyVO.dropGoods),true,true);
                           break;
                        case BuyChallengeTimesComp.BTN_CONFIRM:
                           if(this._dataProxy.dataVO.canBuyChallengeTimes < 1)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_CAN_BUY_CHALLENGE_TIMES_NO_TIMES,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(this._dataProxy.dataVO.challengeRemainderTimes >= this._dataProxy.dataVO.challengeTimesLimit)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_CAN_BUY_CHALLENGE_TIMES_LIMIT,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(int((_loc2_.parent as BuyChallengeTimesComp).input.text) + this._dataProxy.dataVO.challengeRemainderTimes > this._dataProxy.dataVO.challengeTimesLimit)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":StringUtil.substitute(GL.TIP_ONLY_CAN_BUY_CHALLENGE_TIMES,this._dataProxy.dataVO.challengeTimesLimit - this._dataProxy.dataVO.challengeRemainderTimes),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(MainData.getInstance().userData.gold_num < (_loc2_.parent as BuyChallengeTimesComp).goldSpend)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.NO_ENOUGH_GOLD,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._serviceProxy.buyChallengeNum(int((_loc2_.parent as BuyChallengeTimesComp).input.text));
                           }
                           (_loc2_.parent as BuyChallengeTimesComp).close();
                           break;
                        case BuyChallengeTimesComp.BTN_CANCEL:
                           (_loc2_.parent as BuyChallengeTimesComp).close();
                           break;
                        case BuyChallengeTimesComp.BTN_MAX:
                           (_loc2_.parent as BuyChallengeTimesComp).setData();
                     }
                  }
            }
         }
      }
      
      private function _pageChange(param1:PageNavigatorEvent) : void
      {
         this.comp.teamList(this._dataProxy.currentPageTeams(param1.currentPage),this._dataProxy.dataVO.singlePageShowMax,this._dataProxy.dataVO.leader);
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
      
      public function get comp() : TeamChallengeTeamOperationComp
      {
         return viewComponent as TeamChallengeTeamOperationComp;
      }
   }
}

