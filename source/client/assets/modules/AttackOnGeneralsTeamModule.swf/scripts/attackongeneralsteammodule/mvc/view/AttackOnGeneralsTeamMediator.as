package attackongeneralsteammodule.mvc.view
{
   import attackongeneralsteammodule.mvc.model.DataProxy;
   import attackongeneralsteammodule.mvc.model.ServiceProxy;
   import attackongeneralsteammodule.mvc.model.vo.TeamVO;
   import attackongeneralsteammodule.mvc.view.components.AttackOnGeneralsTeamComp;
   import attackongeneralsteammodule.mvc.view.components.BuyTimesComp;
   import attackongeneralsteammodule.mvc.view.components.MemberComp;
   import attackongeneralsteammodule.mvc.view.components.SceneBTNComp;
   import attackongeneralsteammodule.mvc.view.components.SkipComp;
   import attackongeneralsteammodule.mvc.view.components.TeamComp;
   import attackongeneralsteammodule.mvc.view.utils.GL;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.events.PageNavigatorEvent;
   import game.modules.MenuInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   import util.openModule;
   
   public class AttackOnGeneralsTeamMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "attackongeneralsteammodule.mvc.view.AttackOnGeneralsTeamMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function AttackOnGeneralsTeamMediator(param1:AttackOnGeneralsTeamComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().tavernData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY);
            facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY);
         });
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
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SWITCH_SCENCE_INIT,NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY,NoticeConst.TEAM_UPDATA,NoticeConst.BLOODY_BATTLE_HAD_STARS_UPDATE,NoticeConst.BLOODY_BATTLE_BUY_RECEIVE,NoticeConst.SC_ATTACKEXCHANGEPRIZE,NoticeConst.BLOODY_BATTLE_SKIP,NoticeConst.SC_BOATBATTLE_RANK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SkipComp = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY:
               this.comp.initInfo(String(this._dataProxy.dataVO.maxLevel),String(this._dataProxy.dataVO.maxScore),String(this._dataProxy.dataVO.nowScore),String(this._dataProxy.dataVO.totalScore),this._dataProxy.dataVO.receiveRemainderTimes + "/" + this._dataProxy.dataVO.receiveMaxTimes,this._dataProxy.dataVO.receiveTimesBuyMax,this._dataProxy.dataVO.help);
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
            case NoticeConst.SC_ATTACKEXCHANGEPRIZE:
               this._dataProxy.dataVO.nowScore -= int(this._noteBody);
               this.comp.updateNowScore(String(this._dataProxy.dataVO.nowScore));
               break;
            case NoticeConst.BLOODY_BATTLE_BUY_RECEIVE:
               this.comp.updateReceiveTimes(this._dataProxy.dataVO.receiveRemainderTimes + "/" + this._dataProxy.dataVO.receiveMaxTimes);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(GL.TIP_BUY_OK,this._noteBody),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               break;
            case NoticeConst.SWITCH_SCENCE_INIT:
               this.comp.switchLayer(true);
               break;
            case NoticeConst.BLOODY_BATTLE_SKIP:
               _loc2_ = new SkipComp(this._dataProxy.dataVO.skip);
               PopUpCenter.addPopUp(SkipComp.NAME,_loc2_,true,true);
               _loc2_.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.SC_BOATBATTLE_RANK:
               this.comp.rankPane.setData(this._noteBody);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:DisplayObject = null;
         var teamVO:TeamVO = null;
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
                        case AttackOnGeneralsTeamComp.BTN_CREAT:
                           if(this._dataProxy.dataVO.receiveRemainderTimes)
                           {
                              this._serviceProxy.create(this.comp.restrictionTypeComboBox.selectedData.value);
                           }
                           else
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":Globalization.getString("AttackOnGenerals.43"),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           break;
                        case AttackOnGeneralsTeamComp.BTN_DISMISS:
                           this._serviceProxy.dismiss();
                           break;
                        case MemberComp.BTN_DEL:
                           this._serviceProxy.kickout((btn.parent as MemberComp).data.id);
                           break;
                        case AttackOnGeneralsTeamComp.BTN_START:
                           if(this._dataProxy.startCheck())
                           {
                              this._serviceProxy.skipLevelData();
                           }
                           else
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":this._dataProxy.dataVO.teamPlayerNumLimitTip,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           break;
                        case SkipComp.BTN_CONFIRM:
                           (btn.parent as SkipComp).close();
                           this._serviceProxy.skipLevel();
                           break;
                        case SkipComp.BTN_CANCEL:
                           (btn.parent as SkipComp).close();
                           this._serviceProxy.startCS();
                           break;
                        case TeamComp.BTN_JOIN:
                           if(this._dataProxy.dataVO.receiveRemainderTimes)
                           {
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
                           }
                           else
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":Globalization.getString("AttackOnGenerals.44"),
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           break;
                        case AttackOnGeneralsTeamComp.BTN_QUIT:
                           this._serviceProxy.quit();
                           break;
                        case AttackOnGeneralsTeamComp.BTN_SHOUT:
                           this._dataProxy.invite();
                           break;
                        case SceneBTNComp.BTN_EXCHANGE:
                           openModule(ModuleName.MODULE_ATTACKGETPRIZEWIN,true,null,true,true);
                           break;
                        case SceneBTNComp.BTN_EDIT_HERO:
                           openModule(ModuleName.MODULE_ATTACKTEAMFORMATIONWINDOW,true,1,true,true);
                           break;
                        case SceneBTNComp.BTN_RECRUIT:
                           this.comp.switchLayer(false);
                           break;
                        case SceneBTNComp.BTN_QUIT:
                           GameScene.closeScene(GameScene.ATTACK_ON_GENERALS_TEAM_MODULE);
                           break;
                        case AttackOnGeneralsTeamComp.BTN_BUY_TIMES:
                           this.comp.openBuyTimes(this._dataProxy.dataVO.receiveTimesCanBuy,this._dataProxy.dataVO.receiveTimesBought);
                           break;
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
                              this._confirmSwitchPOP(function():void
                              {
                                 _serviceProxy.buyReceive((btn.parent as BuyTimesComp).goldSpend,int((btn.parent as BuyTimesComp).input.text));
                              },this.comp,BuyTimesComp.NAME,StringUtil.substitute(Globalization.getString("AttackOnGenerals.18"),(btn.parent as BuyTimesComp).goldSpend,int((btn.parent as BuyTimesComp).input.text)),CloseNoticeFuncNode.NODE_ATTACK_ON_GENERALS_RECEIVE);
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
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0, param6:Function = null) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         var noCallback:Function = param6;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
         {
            callback();
         }
         else
         {
            pop = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(pop))
            {
               pop.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,noCallback,0,true);
            if(node)
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!pop.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!pop.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      public function get comp() : AttackOnGeneralsTeamComp
      {
         return viewComponent as AttackOnGeneralsTeamComp;
      }
   }
}

