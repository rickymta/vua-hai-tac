package townteamfight.mediator
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.data.PirateMediator;
   import game.manager.GlobalDataManager;
   import game.manager.XmlManager;
   import game.modules.town.proxys.TownMapProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import townteamfight.proxy.TownTeamFightProxy;
   import townteamfight.view.CardTurnComp;
   import townteamfight.view.DropPreviewComp;
   import townteamfight.view.HelpInfoComp;
   import townteamfight.view.PassPromptComp;
   import townteamfight.view.TownTeamFightWindow;
   import util.Globalization;
   import util.openModule;
   
   public class TownTeamFightMediator extends PirateMediator
   {
      
      public static var NAME:String = "TownTeamFightMediator";
      
      private var _ui:TownTeamFightWindow;
      
      private var chatBtnFlag:Boolean;
      
      private var showChatBtnFlashId:uint;
      
      public function TownTeamFightMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._ui = param2 as TownTeamFightWindow;
         this._ui.closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
         this._ui.chatBtn.addEventListener(MouseEvent.CLICK,this.onChatBtn);
         this._ui.rewardBtn.addEventListener(MouseEvent.CLICK,this.onRewardBtn);
         this._ui.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpBtn);
         this._ui.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartner);
         this._ui.formationBtn.addEventListener(MouseEvent.CLICK,this.onFormation);
         this._ui.stoneBtn.addEventListener(MouseEvent.CLICK,this.clickStoneBtn_Handler);
         this._ui.msgListText.addEventListener(TextEvent.LINK,this.onLink);
         this.showNames();
         this._ui.showHandler = this.showHandler;
         this._ui.onClose = this.closeHandler;
      }
      
      protected function clickStoneBtn_Handler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_GEMINLAY);
      }
      
      protected function showNames() : void
      {
         var mapid:int = 0;
         var xml1:XML = null;
         var xml2:XML = null;
         var xml3:XML = null;
         var proxy:TownMapProxy = null;
         mapid = int(GlobalDataManager.instance.heroInfo.mapid);
         xml1 = XmlManager.abyss_room.abyss_room.(@townId == mapid)[0];
         if(!xml1)
         {
            throw new Error("错误的城镇ID:" + mapid);
         }
         xml2 = XmlManager.abyss_copyHash[xml1.@copyId];
         if(!xml2)
         {
            throw new Error("错误的副本ID:" + xml1.@copyId);
         }
         xml3 = XmlManager.abyss_roomHash[GlobalDataManager.instance.heroInfo.townTeamRoomId];
         this._ui.copyName.htmlText = StringUtil.substitute(Globalization.getString("townteamfight.27"),xml2.@name,xml3.@roomName);
         this._ui.winLable2.htmlText = StringUtil.substitute(Globalization.getString("townteamfight.28"),xml3.@winInfo);
         proxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         if(proxy.townTeamMyData)
         {
            this._ui.label3.text = proxy.townTeamMyData.fightNum;
            this._ui.label1.htmlText = StringUtil.substitute("<font size=\'12\' color=\'#FFFFFF\'>{0}<font size=\'12\' color=\'{2}\'>" + Globalization.getString("townteamfight.32") + "</font></font>",proxy.townTeamMyData.energy,Math.max(50,Math.min(100,proxy.townTeamMyData.energy)),proxy.townTeamMyData.energy > 80 ? "#00ff00" : "#ff0000");
         }
      }
      
      protected function onHelpBtn(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(HelpInfoComp.NAME,new HelpInfoComp(),true,true);
      }
      
      protected function onRewardBtn(param1:MouseEvent) : void
      {
         var _loc2_:TownTeamFightProxy = facade.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy;
         PopUpCenter.addPopUp(DropPreviewComp.NAME,new DropPreviewComp(_loc2_.dropGoods),true,true);
      }
      
      protected function onPartner(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      protected function onFormation(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_Formation))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      protected function onChatBtn(param1:MouseEvent) : void
      {
         var _loc6_:* = undefined;
         this.beginChatBtnFlash(false);
         var _loc2_:int = ModuleManager.instance.chkModuleIsOpen(ModuleName.TOWN_TEAM_FIGHT_CHAT) ? int(ModuleParams.act_Close) : int(ModuleParams.act_Open);
         var _loc3_:ModuleParams = new ModuleParams(ModuleName.TOWN_TEAM_FIGHT_CHAT,_loc2_);
         var _loc4_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         var _loc5_:Array = [];
         for each(_loc6_ in _loc4_.townTeamUsersHash)
         {
            _loc5_.push(_loc6_);
         }
         _loc5_.sortOn("index",Array.NUMERIC);
         _loc3_.data = _loc5_;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         PopUpCenter.confirmWin(Globalization.getString("townteamfight.10"),function():void
         {
            sendNotification(NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE);
         },null,0,true);
      }
      
      private function closeHandler() : void
      {
         this._ui.showGoEffect(false);
         this.beginChatBtnFlash(false);
         sendNotification(NoticeConst.SHOW_USERINFOBOX);
         sendNotification(NoticeConst.SHOW_CHAT_PANEL);
      }
      
      private function openModules(param1:Boolean) : void
      {
         var _loc2_:int = param1 ? int(ModuleParams.act_Open) : int(ModuleParams.act_Close);
         var _loc3_:ModuleParams = new ModuleParams(ModuleName.module_TaskTrack,_loc2_);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
         var _loc4_:ModuleParams = new ModuleParams(ModuleName.module_BottomButtonModule,_loc2_);
         _loc4_.isCenter = true;
         _loc4_.isModel = false;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         var _loc5_:ModuleParams = new ModuleParams(ModuleName.module_TopButtonModule,_loc2_);
         _loc5_.isCenter = true;
         _loc5_.isModel = false;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
         var _loc6_:ModuleParams = new ModuleParams(ModuleName.module_TopReforceBarModule,_loc2_);
         _loc6_.isCenter = true;
         _loc6_.isModel = false;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc6_);
         var _loc7_:ModuleParams = new ModuleParams(ModuleName.module_TopSpecialButtonModule,_loc2_);
         _loc7_.isCenter = true;
         _loc7_.isModel = false;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc7_);
         var _loc8_:ModuleParams = new ModuleParams(ModuleName.module_UserTenurePanel,_loc2_);
         _loc8_.isCenter = true;
         _loc8_.isModel = false;
         sendNotification(NoticeConst.HANDLE_MODULE,_loc8_);
         var _loc9_:ModuleParams = new ModuleParams(ModuleName.module_UserStateModule,_loc2_);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc9_);
      }
      
      protected function showHandler(param1:* = null) : void
      {
         sendNotification(NoticeConst.HIDE_USERINFOBOX);
         sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         ModuleData.isInAbysscopy = true;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var proxy:TownMapProxy = null;
         var arr:Array = null;
         var user:* = undefined;
         var mapid:int = 0;
         var xml:XML = null;
         var copyId:int = 0;
         proxy = facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         arr = [];
         for each(user in proxy.townTeamUsersHash)
         {
            arr.push(user);
         }
         mapid = int(GlobalDataManager.instance.heroInfo.mapid);
         xml = XmlManager.abyss_room.abyss_room.(@townId == mapid)[0];
         copyId = int(xml.@copyId);
         if(arr.length == 0)
         {
            sendNotification(NoticeConst.CS_TOWN_TEAM_FIGHT_INIT,{"id":GlobalDataManager.instance.heroInfo.mapid});
         }
         sendNotification(NoticeConst.CS_TOWNFIGHT_KEYINFO,{"id":copyId});
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function onRemove() : void
      {
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:Array = null;
         var _loc5_:XML = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:TownTeamFightProxy = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:* = undefined;
         var _loc2_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS:
            case NoticeConst.SC_TOWN_TEAM_FIGHT_INIT:
               this.showNames();
               _loc4_ = _loc2_.townTeamUsers;
               this._ui.userList.clearAll();
               this._ui.userList.addItems(_loc4_);
               if(param1.getName() == NoticeConst.SC_TOWN_TEAM_FIGHT_INIT)
               {
                  this.updataMsgList();
               }
               break;
            case NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS:
               this.updataMsgList();
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_ADD_MSG:
               this._ui.msgList.addItems(param1.getBody() as Array);
               break;
            case NoticeConst.RE_TOWN_TEAM_FIGHT_KICK:
               _loc6_ = [].concat(this._ui.userList.dataSource);
               _loc7_ = int(_loc6_.length);
               _loc11_ = 0;
               while(_loc11_ < _loc7_)
               {
                  _loc12_ = _loc6_[_loc11_];
                  if(_loc12_.uid == param1.getBody())
                  {
                     _loc6_.splice(_loc11_,1);
                     break;
                  }
                  _loc11_++;
               }
               this._ui.userList.clearAll();
               this._ui.userList.addItems(_loc6_);
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_END_STEP1:
               _loc8_ = int(param1.getBody());
               _loc5_ = XmlManager.abyss_copyHash[GlobalDataManager.instance.heroInfo.mapid];
               _loc9_ = facade.retrieveProxy(TownTeamFightProxy.NAME) as TownTeamFightProxy;
               _loc10_ = _loc9_.scoreLetter(_loc8_);
               _loc3_ = new PassPromptComp(_loc10_,_loc8_.toString(),String(_loc9_.rewardBelly),String(_loc9_.rewardExperience),_loc9_.rewardGoods);
               this._ui.addUi(_loc3_);
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Chat,ModuleParams.act_Close));
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_PASS_PROMPT_CLOSE:
               _loc3_ = new CardTurnComp();
               this._ui.addUi(_loc3_);
               break;
            case NoticeConst.RE_TOWN_TEAM_ENTER_ROOM:
               this.showNames();
               this._ui.showGoEffect(false);
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_SHOW_TELEPORT:
               this._ui.showGoEffect(true);
               break;
            case NoticeConst.SC_TOWN_TEAM_SENDMSG:
               if(_loc2_.townTeamNewChats.length > 0 && !ModuleManager.instance.chkModuleIsOpen(ModuleName.TOWN_TEAM_FIGHT_CHAT))
               {
                  this.beginChatBtnFlash(true);
               }
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE:
               this._ui.removeUi();
               break;
            case NoticeConst.STAGE_RESIZE:
               this._ui.stageResize();
            case NoticeConst.SC_TOWNFIGHT_CARDINFO:
            case NoticeConst.SC_TOWNFIGHT_DIRECTLYPASSCOPY:
               break;
            case NoticeConst.SC_TOWNFIGHT_KEYINFO:
               this._ui.updateKeyUI();
         }
      }
      
      private function updataMsgList() : void
      {
         var _loc3_:* = undefined;
         var _loc1_:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         this._ui.msgListText.htmlText = "";
         var _loc2_:String = "";
         for each(_loc3_ in _loc1_.townTeamMsgs)
         {
            _loc2_ += "<p>" + _loc3_.text + "</p>\n";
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
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TOWN_TEAM_FIGHT_INIT,NoticeConst.RE_TOWN_TEAM_FIGHT_KICK,NoticeConst.CS_USER_ENTER_TOWN_UPDATE_USERS,NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS,NoticeConst.TOWN_TEAM_FIGHT_END_STEP1,NoticeConst.TOWN_TEAM_FIGHT_PASS_PROMPT_CLOSE,NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE,NoticeConst.STAGE_RESIZE,NoticeConst.RE_TOWN_TEAM_ENTER_ROOM,NoticeConst.TOWN_TEAM_FIGHT_SHOW_TELEPORT,NoticeConst.SC_TOWN_TEAM_SENDMSG,NoticeConst.SC_TOWNFIGHT_CARDINFO,NoticeConst.SC_TOWNFIGHT_DIRECTLYPASSCOPY,NoticeConst.SC_TOWNFIGHT_KEYINFO];
      }
      
      private function opTreat() : void
      {
      }
      
      private function beginChatBtnFlash(param1:Boolean) : void
      {
         this.showChatBtnFlashId && clearInterval(this.showChatBtnFlashId);
         this.showChatBtnFlashId = 0;
         if(!param1)
         {
            return;
         }
         this.showChatBtnFlashId = setInterval(this.showChatBtnFlash,500);
      }
      
      private function showChatBtnFlash() : void
      {
         this.chatBtnFlag = !this.chatBtnFlag;
         this._ui.chatBtn.goState(this.chatBtnFlag ? 0 : 1);
      }
      
      protected function onLink(param1:TextEvent) : void
      {
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.text));
      }
   }
}

