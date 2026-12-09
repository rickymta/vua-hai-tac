package teamconquest.mediator
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import game.core.scene.GameScene;
   import game.data.*;
   import game.events.PageNavigatorEvent;
   import game.manager.GlobalDataManager;
   import game.manager.ParaEvent;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.utils.GeneralUtil;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import teamconquest.proxy.TeamConquestProxy;
   import teamconquest.view.TeamConquestWindow;
   import util.Globalization;
   import util.addZero;
   import util.openModule;
   import util.time.TimeManager;
   
   public class TeamConquestMediator extends PirateMediator
   {
      
      public static var NAME:String = "TeamConquestMediator";
      
      private var _ui:TeamConquestWindow;
      
      private var exitTimerId:uint;
      
      public function TeamConquestMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as TeamConquestWindow;
         this._ui.rankPageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this._ui.msgListText.addEventListener(TextEvent.LINK,this.onLink);
         this._ui.astrolabeBtn.addEventListener(MouseEvent.CLICK,this.onAstrolabeBtn);
         this._ui.strengthenBtn.addEventListener(MouseEvent.CLICK,this.onStrengthenBtn);
         this._ui.stoneBtn.addEventListener(MouseEvent.CLICK,this.onStoneBtn);
         this._ui.petBtn.addEventListener(MouseEvent.CLICK,this.onPetBtn);
         this._ui.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartnerBtn);
         this._ui.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpBtn);
         this._ui.closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
         this._ui.btnReresh.addEventListener(MouseEvent.CLICK,this.onBtnReresh);
         this._ui.btnMateOpponent.addEventListener(MouseEvent.CLICK,this.onBtnMateOpponent);
         this._ui.btnUpdateFightInfo.addEventListener(MouseEvent.CLICK,this.onBtnUpdateFightInfo);
         this._ui.btnChangePartner.addEventListener(MouseEvent.CLICK,this.onBtnChangePartner);
         this._ui.btnAddMateCount.addEventListener(MouseEvent.CLICK,this.onBtnAddMateCount);
         this._ui.btnAddViewCount.addEventListener(MouseEvent.CLICK,this.onBtnAddViewCount);
         this._ui.btnViewReward.addEventListener(MouseEvent.CLICK,this.onViewReward);
         this._ui.btnViewOpponent.addEventListener(MouseEvent.CLICK,this.onBtnViewOpponent);
         this._ui.btnPk.addEventListener(MouseEvent.CLICK,this.onBtnPk);
         this._ui.btnReMate.addEventListener(MouseEvent.CLICK,this.onBtnReMate);
         this._ui.showHandler = this.showHandler;
      }
      
      protected function onBtnChangePartner(param1:MouseEvent) : void
      {
         if(!this.checkUpdateCdTime())
         {
            return;
         }
         openModule(ModuleName.CROSS_SERVER_DEPLOYCOMP_MODULE);
      }
      
      protected function onViewReward(param1:MouseEvent) : void
      {
         openModule(ModuleName.TEAM_CHALLENGE_PRIZE_MODULE,true,1);
      }
      
      protected function onBtnReMate(param1:MouseEvent) : void
      {
         if(this.proxy.reMatchingCount == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamConquest.34"),
               "point":new Point((Core.stgW >> 1) - 60,(Core.stgH >> 1) - 80)
            });
            return;
         }
         sendNotification(NoticeConst.CS_TEAM_CONQUEST_MATCHING,true);
      }
      
      protected function onBtnPk(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_TEAM_CONQUEST_PK,true);
      }
      
      protected function onBtnViewOpponent(param1:MouseEvent) : void
      {
         if(this.proxy.viewCount == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamConquest.35"),
               "point":new Point((Core.stgW >> 1) - 60,(Core.stgH >> 1) - 80)
            });
            return;
         }
         sendNotification(NoticeConst.CS_CROSSTEAM_LOOKWINDOW);
      }
      
      protected function onBtnAddViewCount(param1:MouseEvent) : void
      {
         openModule(ModuleName.TEAM_CONQUEST_ADD_VIEW_COUNT_WINDOWN,true,{"type":0});
      }
      
      protected function onBtnAddMateCount(param1:MouseEvent) : void
      {
         openModule(ModuleName.TEAM_CONQUEST_ADD_VIEW_COUNT_WINDOWN,true,{"type":1});
      }
      
      protected function onBtnUpdateFightInfo(param1:MouseEvent) : void
      {
         if(!this.checkUpdateCdTime())
         {
            return;
         }
         sendNotification(NoticeConst.CS_TEAM_CONQUEST_UPDATA_FIGHT_INFO);
      }
      
      private function checkUpdateCdTime() : Boolean
      {
         var _loc2_:String = null;
         var _loc1_:Number = MainData.getInstance().teamChallengeData.teamConquestCdTime - TimeManager.getInstance().getTime();
         if(_loc1_ > 0)
         {
            _loc2_ = StringUtil.substitute(Globalization.getString("crossServerTeam.18"),int(_loc1_ / 1000));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         return true;
      }
      
      protected function onBtnMateOpponent(param1:MouseEvent) : void
      {
         if(!this.ifFightingTime)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamConquest.38"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.proxy.opponents != null && this.proxy.opponents.length > 0)
         {
            return;
         }
         if(this.proxy.count == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamConquest.36"),
               "point":new Point((Core.stgW >> 1) - 60,(Core.stgH >> 1) - 80)
            });
            return;
         }
         this._ui.btnMateOpponent.enabled = false;
         sendNotification(NoticeConst.CS_TEAM_CONQUEST_MATCHING,false);
      }
      
      protected function onBtnReresh(param1:MouseEvent) : void
      {
         var xml:XML;
         var v:Number = NaN;
         var str:String = null;
         var event:MouseEvent = param1;
         v = this.proxy.rankCd - TimeManager.getInstance().getTime();
         if(v > 0)
         {
            str = StringUtil.substitute(Globalization.getString("crossServerTeam.18"),int(v / 1000));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":str,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         xml = XmlManager.teamConquest.teamConquest.(@id == MainData.getInstance().teamChallengeData.id)[0];
         this.proxy.rankCd = TimeManager.getInstance().getTime() + int(xml.@refreshCd) * 1000;
         sendNotification(NoticeConst.CS_TEAM_CONQUEST_GET_RANK,1);
      }
      
      protected function onClose(param1:MouseEvent = null) : void
      {
         GameScene.closeScene(GameScene.TEAM_CONQUEST_WINDOW);
         sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
      }
      
      protected function onHelpBtn(param1:MouseEvent) : void
      {
         openModule(ModuleName.TEAM_CHALLENGE_RULE_WINDOW,true,null,false,true);
      }
      
      protected function onPartnerBtn(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      protected function onPetBtn(param1:MouseEvent) : void
      {
         GameScene.enterScene(GameScene.PETFARM);
      }
      
      protected function onStoneBtn(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_GEMINLAY);
      }
      
      protected function onStrengthenBtn(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_Strengthen);
      }
      
      protected function onAstrolabeBtn(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_ASTROLABE);
      }
      
      protected function onEffectOver(param1:ParaEvent) : void
      {
         var _loc2_:TeamConquestProxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         if(_loc2_.fighting)
         {
            return;
         }
         if(_loc2_.skipFight)
         {
            if(_loc2_.tempFightAlertText != null)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc2_.tempFightAlertText,
                  "point":new Point((Core.stgW >> 1) - 60,(Core.stgH >> 1) - 80)
               });
            }
            _loc2_.tempFightAlertText = null;
            sendNotification(NoticeConst.BATTLE_PLAY_END);
            return;
         }
         _loc2_.fighting = true;
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.para.brid);
      }
      
      protected function onLink(param1:TextEvent) : void
      {
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
      
      protected function onAddCount(param1:MouseEvent) : void
      {
         var _loc2_:TeamConquestProxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         var _loc3_:Object = _loc2_.userDic[MainData.getInstance().userData.uid];
         if(!_loc3_.leader)
         {
            return;
         }
         sendNotification(NoticeConst.CS_BLOOD_BUY_FAIL_COUNT);
      }
      
      protected function clickStoneBtn_Handler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_GEMINLAY);
      }
      
      protected function onPartner(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      protected function changePageHandler(param1:PageNavigatorEvent) : void
      {
         sendNotification(NoticeConst.CS_BLOOD_WAR_SERVER_RANK,param1.currentPage);
      }
      
      protected function onReChallege(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_BLOOD_WAR_RECHALLENGE);
      }
      
      protected function onHelp(param1:MouseEvent) : void
      {
         openModule(ModuleName.BLOOD_WAR_HELP);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         checkDataAvialable(this.onChecked);
      }
      
      private function onChecked() : void
      {
         var xml:XML = null;
         var times:Array = null;
         var start:Date = null;
         var end:Date = null;
         var diff:Number = NaN;
         sendNotification(NoticeConst.CS_TEAM_CONQUEST_INIT);
         this._ui.setTitleTimes(MainData.getInstance().teamChallengeData.getViewid());
         xml = XmlManager.teamConquest.teamConquest.(@id == MainData.getInstance().teamChallengeData.id)[0];
         times = xml.@scoreTime.toString().split("|");
         start = GeneralUtil.parseDate(times[0]);
         end = GeneralUtil.parseDate(times[1]);
         this._ui.activeTimeLabel.text = StringUtil.substitute(Globalization.getString("TeamConquest.22"),StringUtil.substitute(Globalization.getString("prize.5"),start.getFullYear().toString(),addZero((start.getMonth() + 1).toString(),2),addZero(start.getDate().toString(),2),addZero(start.getHours().toString(),2),addZero(start.getMinutes().toString(),2),addZero(start.getSeconds().toString(),2)),StringUtil.substitute(Globalization.getString("prize.5"),end.getFullYear().toString(),addZero((end.getMonth() + 1).toString(),2),addZero(end.getDate().toString(),2),addZero(end.getHours().toString(),2),addZero(end.getMinutes().toString(),2),addZero(end.getSeconds().toString(),2)));
         diff = end.getTime() - TimeManager.getInstance().getTime();
         diff > 0 && (this.exitTimerId = setTimeout(this.onClose,diff));
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().teamChallengeData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_TEAM_CONQUEST_INIT,NoticeConst.RE_TEAM_CONQUEST_GET_RANK,NoticeConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT,NoticeConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT,NoticeConst.RE_TEAM_CONQUEST_PK,NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL,NoticeConst.TEAM_CONQUEST_REFRESH_HUMANS,NoticeConst.TEAM_CONQUEST_REFRESH_RANK,NoticeConst.TEAM_CONQUEST_UPDATE_MSG,NoticeConst.TEAM_CONQUEST_REFRESH_ONLY_PLACE,NoticeConst.STAGE_RESIZE,NoticeConst.CROSSERVER_TEAM_REFRESH_FIGHTBTN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.RE_TEAM_CONQUEST_INIT:
               _loc3_ = [];
               for each(_loc2_ in this.proxy.users)
               {
                  if(_loc2_.uid != MainData.getInstance().userData.uid)
                  {
                     _loc3_.push(_loc2_);
                  }
               }
               this._ui.userList.clearAll();
               this._ui.userList.addItems(_loc3_);
               this._ui.initRoles(this.proxy.users,this.proxy.leftLeader);
               this._ui.btnMateOpponent.visible = this._ui.btnViewOpponent.visible = this._ui.centerDownArea.visible = this._ui.btnReMate.visible = this._ui.btnPk.visible = this.proxy.isUser;
               break;
            case NoticeConst.RE_TEAM_CONQUEST_GET_RANK:
               this._ui;
               break;
            case NoticeConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT:
            case NoticeConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT:
            case NoticeConst.RE_TEAM_CONQUEST_PK:
               break;
            case NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL:
               this._ui.reMateCountLabel.text = StringUtil.substitute(Globalization.getString("TeamConquest.10"),this.proxy.reMatchingCount);
               this._ui.viewOpponentLabel.text = StringUtil.substitute(Globalization.getString("TeamConquest.11"),this.proxy.viewCount);
               this._ui.btnReMate.setToolTip(StringUtil.substitute(Globalization.getString("TeamConquest.10"),this.proxy.reMatchingCount));
               this._ui.btnViewOpponent.setToolTip(StringUtil.substitute(Globalization.getString("TeamConquest.11"),this.proxy.viewCount));
               this._ui.teamName.htmlText = this.proxy.isUser ? StringUtil.substitute(Globalization.getString("TeamConquest.14"),this.proxy.teamName) : "";
               this._ui.score.htmlText = this.proxy.isUser ? StringUtil.substitute(Globalization.getString("TeamConquest.5"),this.proxy.score) : "";
               this._ui.pkCount.htmlText = this.proxy.isUser ? StringUtil.substitute(Globalization.getString("TeamConquest.7"),this.proxy.count) : "";
               break;
            case NoticeConst.TEAM_CONQUEST_REFRESH_HUMANS:
               this._ui.showArmies(this.proxy.opponents,this.proxy.rightLeader);
               if(Boolean(this.proxy.opponents) && Boolean(this.proxy.opponents.length))
               {
                  this._ui.btnReMate.visible = this._ui.btnViewOpponent.visible = this._ui.btnPk.visible = this.proxy.isUser;
                  this._ui.btnMateOpponent.visible = false;
               }
               else
               {
                  this._ui.btnReMate.visible = this._ui.btnViewOpponent.visible = this._ui.btnPk.visible = false;
                  this._ui.btnMateOpponent.visible = this.proxy.isUser;
                  if(this.proxy.isUser)
                  {
                     this._ui.btnMateOpponent.enabled = true;
                  }
               }
               break;
            case NoticeConst.TEAM_CONQUEST_REFRESH_RANK:
               this._ui.rankList.clearAll();
               this._ui.rankList.addItems(this.proxy.ranks ? this.proxy.ranks : []);
               this._ui.rankPageNav.currentPage = this.proxy.currentPage;
               this._ui.rankPageNav.totalPage = this.proxy.maxPage;
               this._ui.place.htmlText = this.proxy.isUser ? StringUtil.substitute(Globalization.getString("TeamConquest.6"),this.proxy.place) : "";
               break;
            case NoticeConst.TEAM_CONQUEST_UPDATE_MSG:
               this.updataMsgList();
               break;
            case NoticeConst.TEAM_CONQUEST_REFRESH_ONLY_PLACE:
               this._ui.place.htmlText = this.proxy.isUser ? StringUtil.substitute(Globalization.getString("TeamConquest.6"),this.proxy.place) : "";
               break;
            case NoticeConst.STAGE_RESIZE:
               this._ui.stageResize();
               break;
            case NoticeConst.CROSSERVER_TEAM_REFRESH_FIGHTBTN:
               if(this.proxy.isUser)
               {
                  this._ui.btnMateOpponent.enabled = true;
               }
         }
      }
      
      private function get proxy() : TeamConquestProxy
      {
         return facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
      }
      
      private function handleAttr() : void
      {
         var flag:Boolean = false;
         var cur:* = undefined;
         var id:int = 0;
         var xml:XML = null;
         var proxy:TeamConquestProxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         if(proxy.showContinueState)
         {
            flag = false;
            for each(cur in proxy.attrData)
            {
               id = int(cur[0]);
               xml = XmlManager.blood_properties.blood_properties.(@id == id)[0];
               if(proxy.remainStar >= int(xml.@needStars))
               {
                  flag = true;
                  break;
               }
            }
            if(flag)
            {
               facade.sendNotification(NoticeConst.BLOOD_WAR_ATTRIBUTE_REFRENSH,proxy.attrData);
            }
            else
            {
               proxy.showContinueState = false;
               proxy.windowMustOpen = false;
               openModule(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW);
            }
         }
         else
         {
            openModule(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW);
         }
         proxy.attrData = null;
         this.refreshUi();
      }
      
      protected function closeAllUi() : void
      {
         var _loc1_:TeamConquestProxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         _loc1_.windowMustOpen = false;
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW,ModuleParams.act_Close));
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW,ModuleParams.act_Close));
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW,ModuleParams.act_Close));
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOOD_WAR_EXIT_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOOD_WAR_EXIT_WINDOW,ModuleParams.act_Close));
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOOD_WAR_FAIL_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOOD_WAR_FAIL_WINDOW,ModuleParams.act_Close));
         }
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOOD_WAR_SUCCESS_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOOD_WAR_SUCCESS_WINDOW,ModuleParams.act_Close));
         }
      }
      
      protected function closeHandler() : void
      {
         this.closeAllUi();
         sendNotification(NoticeConst.HIDE_CHAT_PANEL);
      }
      
      private function refreshUi() : void
      {
         var proxy:TeamConquestProxy = null;
         var xml:XML = null;
         proxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         xml = XmlManager.blood_ponits.blood_ponits.(@id == proxy.currentLevel)[0];
         this._ui.showBg(int(xml.@levelBg));
      }
      
      private function refreshRanks() : void
      {
         var _loc1_:TeamConquestProxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         this._ui.rankPageNav.currentPage = _loc1_.currentPage;
         var _loc2_:int = int(_loc1_.userCount / _loc1_.pagePer);
         _loc2_ += _loc1_.userCount % _loc1_.pagePer == 0 ? 0 : 1;
         this._ui.rankPageNav.totalPage = _loc2_;
      }
      
      private function updataMsgList() : void
      {
         var _loc3_:* = undefined;
         var _loc1_:TeamConquestProxy = this.facade.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         this._ui.msgListText.htmlText = "";
         var _loc2_:String = "";
         for each(_loc3_ in _loc1_.msgs)
         {
            _loc2_ += "<p>" + this.createOneMsg(_loc3_) + "</p>\n";
         }
         this._ui.msgListText.htmlText = _loc2_;
         this._ui.msgListText.height = this._ui.msgListText.textHeight + 5;
         this._ui.msgListTextCoor.graphics.clear();
         this._ui.msgListTextCoor.graphics.beginFill(16711680,0);
         this._ui.msgListTextCoor.graphics.drawRect(0,0,this._ui.msgListText.width,this._ui.msgListText.height);
         this._ui.msgListTextCoor.graphics.endFill();
         this._ui.msgListSc.nowUpdateUI();
         this._ui.msgListSc.scrollTo(1);
      }
      
      private function createOneMsg(param1:Object) : String
      {
         var _loc2_:String = "";
         var _loc3_:Number = param1.time * 1000;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         var _loc5_:Date = new Date();
         _loc5_.setTime(_loc4_);
         _loc5_.setHours(0);
         _loc5_.setMinutes(0);
         _loc5_.setSeconds(0);
         _loc5_.setMilliseconds(0);
         var _loc6_:Date = new Date();
         _loc6_.setTime(_loc3_);
         var _loc7_:Number = _loc4_ - _loc3_;
         if(_loc7_ < 3 * 60 * 60 * 1000)
         {
            _loc2_ = Globalization.getString("TeamConquest.30");
         }
         else if(_loc3_ > _loc5_.getTime())
         {
            _loc2_ = Globalization.getString("TeamConquest.31");
         }
         else if(_loc3_ > _loc5_.getTime() - 24 * 60 * 60 * 1000)
         {
            _loc2_ = Globalization.getString("TeamConquest.32");
         }
         else if(_loc3_ > _loc5_.getTime() - 2 * 24 * 60 * 60 * 1000)
         {
            _loc2_ = Globalization.getString("TeamConquest.33");
         }
         else
         {
            _loc2_ = Globalization.getString("TeamConquest.34");
         }
         switch(param1.type)
         {
            case 1:
               return StringUtil.substitute(Globalization.getString("TeamConquest.23"),_loc2_,param1.team_name,param1.issuccess ? Globalization.getString("TeamConquest.24") : Globalization.getString("TeamConquest.25"),param1.score,param1.brid);
            case 2:
               return StringUtil.substitute(Globalization.getString("TeamConquest.26"),_loc2_,param1.username);
            case 3:
               return StringUtil.substitute(Globalization.getString("TeamConquest.27"),_loc2_);
            case 4:
               return StringUtil.substitute(Globalization.getString("TeamConquest.28"),_loc2_,param1.username,param1.count);
            case 5:
               return StringUtil.substitute(Globalization.getString("TeamConquest.29"),_loc2_,param1.username,param1.count);
            case 6:
               return StringUtil.substitute(Globalization.getString("crossserverTeamLook.4"),_loc2_,param1.username,1);
            case 7:
               return StringUtil.substitute(Globalization.getString("crossserverTeamLook.5"),_loc2_,param1.username,1);
            case 8:
               return StringUtil.substitute(Globalization.getString("crossserverTeamLook.6"),_loc2_,param1.username,1);
            default:
               return "";
         }
      }
      
      private function showSelectUi() : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW,ModuleParams.act_Close));
         openModule(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW);
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
         this.exitTimerId != 0 && clearTimeout(this.exitTimerId);
         this.exitTimerId = 0;
      }
      
      private function get ifFightingTime() : Boolean
      {
         var xml:XML = null;
         var arr:Array = null;
         var now:Number = NaN;
         var nowDate:Date = null;
         var today:String = null;
         var start:Date = null;
         var end:Date = null;
         xml = XmlManager.teamConquest.teamConquest.(@id == MainData.getInstance().teamChallengeData.id)[0];
         arr = xml.@matchingTime.toString().split("|");
         now = Number(TimeManager.getInstance().getTime());
         nowDate = new Date();
         nowDate.setTime(now);
         today = nowDate.getFullYear() + addZero(String(nowDate.getMonth() + 1),2) + addZero(String(nowDate.getDate()),2);
         start = GeneralUtil.parseDate(today + arr[0]);
         end = GeneralUtil.parseDate(today + arr[1]);
         return now >= start.getTime() && now <= end.getTime();
      }
   }
}

