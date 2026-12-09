package bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view
{
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.model.DataProxy;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.model.ServiceProxy;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.BloodyBattlePrepareTeamComp;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.BuyTimesComp;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.MemberComp;
   import bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.components.TeamComp;
   import bloodybattlepreparemodule.utils.GL;
   import bloodybattlepreparemodule.vo.TeamVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import game.modules.MenuInfo;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   import util.openModule;
   
   public class BloodyBattlePrepareTeamMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "bloodybattlepreparemodule.bloodybattleprepareteam.mvc.view.BloodyBattlePrepareTeamMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function BloodyBattlePrepareTeamMediator(param1:BloodyBattlePrepareTeamComp)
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
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.TEAM_UPDATA,NoticeConst.BLOODY_BATTLE_HAD_STARS_UPDATE,NoticeConst.BLOODY_BATTLE_BUY_RECEIVE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.initInfo(this._dataProxy.dataVO.info,this._dataProxy.dataVO.teamPlayerNumLimitTxt,this._dataProxy.dataVO.clearanceAndStars,StringUtil.substitute(GL.NOW_STARS,this._dataProxy.dataVO.nowStars),this._dataProxy.dataVO.receiveRemainderTimes + "/" + this._dataProxy.dataVO.receiveMaxTimes,this._dataProxy.dataVO.receiveAddTimes,this._dataProxy.dataVO.receiveTimesBuyMax);
               this.comp.initTeamList(this._dataProxy.dataVO.singlePageShowMax);
               this.comp.updateTeamList(this._dataProxy.currentPageTeams(this.comp.pageNav.currentPage),this._dataProxy.dataVO.singlePageShowMax,false);
               this.comp.initMemberInfo(this._dataProxy.dataVO.maxPlayerNum,this._dataProxy.restrictionTypes());
               this.comp.updateMemberInfo(this._dataProxy.dataVO.myTeam,this._dataProxy.dataVO.maxPlayerNum,false);
               this.comp.pageNav.totalPage = this._dataProxy.dataVO.totalPages;
               this.comp.pageNav.currentPage = 1;
               this.comp.initBuyTimes(this._dataProxy.dataVO.receiveTimesBuyGold);
               this.comp.buyTimes.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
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
            case NoticeConst.BLOODY_BATTLE_HAD_STARS_UPDATE:
               this._dataProxy.dataVO.nowStars = int(this._noteBody);
               this.comp.updateNowStars(StringUtil.substitute(GL.NOW_STARS,this._dataProxy.dataVO.nowStars));
               break;
            case NoticeConst.BLOODY_BATTLE_BUY_RECEIVE:
               this.comp.updateReceiveTimes(this._dataProxy.dataVO.receiveRemainderTimes + "/" + this._dataProxy.dataVO.receiveMaxTimes);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:DisplayObject = null;
         var teamVO:TeamVO = null;
         var vipLevel:int = 0;
         var xml:XML = null;
         var event:MouseEvent = param1;
         if(event.target is DisplayObject)
         {
            btn = event.target as DisplayObject;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  if(this._dataProxy.dataVO.linkViewUser)
                  {
                     MenuInfo.show(Core.stg.mouseX,Core.stg.mouseY,this._dataProxy.dataVO.linkViewUser[0],[1,2,3,4],this._dataProxy.dataVO.linkViewUser[1]);
                     this._dataProxy.dataVO.linkViewUser = null;
                  }
                  else
                  {
                     switch(btn.name)
                     {
                        case BloodyBattlePrepareTeamComp.BTN_CREAT:
                           this._serviceProxy.create(this.comp.restrictionTypeComboBox.selectedData.value);
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_DISMISS:
                           this._serviceProxy.dismiss();
                           break;
                        case MemberComp.BTN_DEL:
                           this._serviceProxy.kickout((btn.parent as MemberComp).data.id);
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_START:
                           if(this._dataProxy.startCheck())
                           {
                              this._serviceProxy.startCS();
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
                           teamVO = (btn.parent as TeamComp).data;
                           if(teamVO.members.length == this._dataProxy.dataVO.maxPlayerNum)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_JOIN_MAX,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(teamVO.typeID == 3 && MainData.getInstance().userData.guild_id != teamVO.guildID)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_JOIN_NO_SAME_GUILD,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(teamVO.typeID == 2 && MainData.getInstance().userData.group_id != teamVO.groupID)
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
                              this._dataProxy.dataVO.wantJoinTeamID = teamVO.id;
                           }
                           else
                           {
                              this._serviceProxy.join(teamVO.id);
                           }
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_QUIT:
                           this._serviceProxy.quit();
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_SHOUT:
                           this._dataProxy.invite();
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_EXCHANGE:
                           openModule(ModuleName.SHOP_EXCHANGE_MODULE,true,ExchangeConfig.BLOOD_STAR_SHOP,true,true);
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_BUY_TIMES:
                           this.comp.openBuyTimes(this._dataProxy.dataVO.receiveTimesCanBuy,this._dataProxy.dataVO.receiveTimesBought);
                           break;
                        case BloodyBattlePrepareTeamComp.BTN_ALL_GET:
                           vipLevel = int(MainData.getInstance().userData.vip);
                           xml = XmlManager.vipConfing.children()[vipLevel];
                           if(int(xml.@fast_blood) != 0)
                           {
                              if(this._dataProxy.dataVO.receiveRemainderTimes > 0)
                              {
                                 PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("battleFight.10"),this._dataProxy.dataVO.clearanceAndStars),function():void
                                 {
                                    _serviceProxy.getAllPrize();
                                 },null,0,true);
                                 break;
                              }
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":Globalization.getString("battleFight.6"),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                              return;
                           }
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString("battleFight.7"),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                           return;
                        case BuyTimesComp.BTN_CONFIRM:
                           if(this._dataProxy.dataVO.receiveTimesCanBuy < 1)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_CAN_BUY_TIMES_NO_TIMES,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(this._dataProxy.dataVO.receiveRemainderTimes >= this._dataProxy.dataVO.receiveMaxTimes)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_CAN_BUY_TIMES_LIMIT,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(int((btn.parent as BuyTimesComp).input.text) + this._dataProxy.dataVO.receiveRemainderTimes > this._dataProxy.dataVO.receiveMaxTimes)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":StringUtil.substitute(GL.TIP_ONLY_CAN_BUY_TIMES,this._dataProxy.dataVO.receiveMaxTimes - this._dataProxy.dataVO.receiveRemainderTimes),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(MainData.getInstance().userData.gold_num < (btn.parent as BuyTimesComp).goldSpend)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.NO_ENOUGH_GOLD,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this._serviceProxy.buyReceive(int((btn.parent as BuyTimesComp).input.text));
                           }
                           (btn.parent as BuyTimesComp).close();
                           break;
                        case BuyTimesComp.BTN_CANCEL:
                           (btn.parent as BuyTimesComp).close();
                           break;
                        case BuyTimesComp.BTN_MAX:
                           (btn.parent as BuyTimesComp).setData();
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
      
      public function get comp() : BloodyBattlePrepareTeamComp
      {
         return viewComponent as BloodyBattlePrepareTeamComp;
      }
   }
}

