package bloodwar.mediator
{
   import bloodwar.proxy.BloodWarProxy;
   import bloodwar.view.BloodWarWindow;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.manager.GlobalDataManager;
   import game.manager.ParaEvent;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.battle.BattleConst;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.AlertWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class BloodWarMediator extends PirateMediator
   {
      
      public static var NAME:String = "BloodWarMediator";
      
      private var _ui:BloodWarWindow;
      
      private var frameIndex:int;
      
      public function BloodWarMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as BloodWarWindow;
         this._ui.leftToResize.addEventListener(MouseEvent.CLICK,this.onLeftToResize);
         this._ui.leftToSmall.addEventListener(MouseEvent.CLICK,this.onLeftToSmall);
         this._ui.usersPageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this._ui.formationBtn.addEventListener(MouseEvent.CLICK,this.onFormation);
         this._ui.stoneBtn.addEventListener(MouseEvent.CLICK,this.clickStoneBtn_Handler);
         this._ui.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartner);
         this._ui.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelp);
         this._ui.closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
         this._ui.addCount.addEventListener(MouseEvent.CLICK,this.onAddCount);
         this._ui.reChallegeBtn.addEventListener(MouseEvent.CLICK,this.onReChallege);
         this._ui.msgListText.addEventListener(TextEvent.LINK,this.onLink);
         this._ui.addEventListener("BLOODWAR_SELECT_EFFECT2_OVER",this.onEffectOver);
         this._ui.addEventListener("BloodTakeEffectOver",this.onBloodTakeEffectOver);
         this._ui.showHandler = this.showHandler;
         this._ui.onClose = this.closeHandler;
      }
      
      protected function onPageFirst(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_BLOOD_WAR_SERVER_RANK,1);
      }
      
      protected function onPageLast(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_BLOOD_WAR_SERVER_RANK,this._ui.usersPageNav.totalPage);
      }
      
      protected function onBloodTakeEffectOver(param1:Event) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         this.closeAllUi();
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("bloodwar.79"),_loc2_.currentStar),
            "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
         });
         setTimeout(this.doClose,1000);
      }
      
      protected function onEffectOver(param1:ParaEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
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
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.para.brid));
      }
      
      protected function onLink(param1:TextEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         if(_loc2_.fighting)
         {
            return;
         }
         this.closeAllUi();
         _loc2_.fighting = true;
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.text));
      }
      
      protected function onAddCount(param1:MouseEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         var _loc3_:Object = _loc2_.userDic[MainData.getInstance().userData.uid];
         if(!_loc3_.leader)
         {
            return;
         }
         sendNotification(NoticeConst.CS_BLOOD_BUY_FAIL_COUNT);
      }
      
      protected function onFormation(param1:MouseEvent) : void
      {
         openModule(ModuleName.BLOODY_BATTLE_PREPARE_DEPLOY_MODULE,true,null,true,false);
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
      
      protected function onClose(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         PopUpCenter.confirmWin(Globalization.getString("bloodwar.80"),function():void
         {
            doClose();
         },null,0,true);
      }
      
      protected function onHelp(param1:MouseEvent) : void
      {
         openModule(ModuleName.BLOOD_WAR_HELP);
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         sendNotification(NoticeConst.BLOOD_WAR_INIT,param1);
      }
      
      protected function onLeftToSmall(param1:MouseEvent) : void
      {
         this._ui.hiddenLeft();
      }
      
      protected function onLeftToResize(param1:MouseEvent) : void
      {
         this._ui.showLeft();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_BLOOD_WAR_INIT,NoticeConst.RE_BLOOD_WAR_SERVER_RANK,NoticeConst.SC_BLOOD_WAR_START,NoticeConst.BATTLE_PLAY_END,NoticeConst.SC_BLOOD_WAR_ATTRIBUTE,NoticeConst.CLOSE_BLOOD_WAR,NoticeConst.CS_BLOOD_BUY_FAIL_COUNT,NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS,NoticeConst.SC_BLOOD_WAR_SOMEONE_EXIT,NoticeConst.CS_BLOOD_WAR_START_A,NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT,NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_ALL_EFFECT,NoticeConst.RE_BLOOD_BUY_FAIL_COUNT,NoticeConst.RE_BLOOD_WAR_TAKE_STAR,NoticeConst.BattleBegin,NoticeConst.STAGE_RESIZE,NoticeConst.BLOODWAR_SELECT_EFFECT2_OVER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var proxy:BloodWarProxy = null;
         var lastLevel:int = 0;
         var p:Point = null;
         var exitTip:String = null;
         var alertWin:AlertWindow = null;
         var notification:INotification = param1;
         proxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(notification.getName())
         {
            case NoticeConst.BattleBegin:
               this.closeAllUi();
               break;
            case NoticeConst.RE_BLOOD_WAR_INIT:
               this.refreshUi();
               this.initRoles(proxy.users);
               if(!proxy.showContinueState)
               {
                  this.showSelectUi();
               }
               else
               {
                  openModule(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW,true,notification.getBody().attr);
               }
               this._ui.showArmies();
               break;
            case NoticeConst.RE_BLOOD_WAR_SERVER_RANK:
               this.refreshRanks();
               break;
            case NoticeConst.SC_BLOOD_WAR_START:
               this.refreshUi();
               break;
            case NoticeConst.SC_BLOOD_WAR_ATTRIBUTE:
               proxy.attrData = notification.getBody().attr;
               if(proxy.fighting)
               {
                  proxy.shouldShowAttr = true;
                  return;
               }
               this.handleAttr();
               break;
            case NoticeConst.BATTLE_PLAY_END:
               proxy.fighting = false;
               lastLevel = proxy.lastLevel();
               if(proxy.shouldShowAttr)
               {
                  proxy.shouldShowAttr = false;
                  this.handleAttr();
               }
               else if(proxy.shouldShowAttrOnly)
               {
                  proxy.shouldShowAttrOnly = false;
                  this.refreshUi();
                  this.closeAllUi();
                  this.showSelectUi();
               }
               else if(Boolean(proxy.allocaData) && Boolean(proxy.allocaData.success) && proxy.finish)
               {
                  openModule(ModuleName.BLOOD_WAR_SUCCESS_WINDOW,true,null,true,true);
               }
               else if(Boolean(proxy.allocaData) && Boolean(!proxy.allocaData.success) && proxy.remainCount == 0)
               {
                  if(!proxy.takeing)
                  {
                     openModule(ModuleName.BLOOD_WAR_FAIL_WINDOW,true,null,true,true);
                  }
               }
               else if(Boolean(proxy.allocaData) && Boolean(!proxy.allocaData.success) && proxy.remainCount == 0)
               {
                  if(!proxy.takeing)
                  {
                     openModule(ModuleName.BLOOD_WAR_FAIL_WINDOW,true,null,true,true);
                  }
               }
               else if(Boolean(proxy.allocaData) && Boolean(proxy.allocaData.attr) && Boolean(proxy.allocaData.attr.length))
               {
                  this._ui.showArmies();
                  openModule(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW,true,proxy.allocaData.attr);
               }
               else
               {
                  if(Boolean(proxy.allocaData) && Boolean(proxy.allocaData.success))
                  {
                     1 + 1;
                  }
                  else
                  {
                     1 + 1;
                  }
                  this._ui.showArmies();
                  openModule(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW);
               }
               break;
            case NoticeConst.CS_BLOOD_BUY_FAIL_COUNT:
               this.refreshUi();
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.BLOOD_WAR_FAIL_WINDOW))
               {
                  proxy.windowMustOpen = false;
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOOD_WAR_FAIL_WINDOW,ModuleParams.act_Close));
               }
               openModule(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW);
               break;
            case NoticeConst.CS_BLOOD_WAR_START_A:
               this._ui.showEffect(notification.getBody());
               break;
            case NoticeConst.CS_USER_ENTER_TOWN_UPDATE_MSGS:
               this.updataMsgList();
               break;
            case NoticeConst.SC_BLOOD_WAR_SOMEONE_EXIT:
               if(!proxy.takeing)
               {
                  this.closeAllUi();
                  exitTip = StringUtil.substitute(Globalization.getString("bloodwar.56"),notification.getBody()[0]);
                  alertWin = new AlertWindow(exitTip,function():void
                  {
                     sendNotification(NoticeConst.CLOSE_BLOOD_WAR);
                  },true);
                  PopUpCenter.addPopUp("bloodExit",alertWin,true,true);
               }
               break;
            case NoticeConst.CLOSE_BLOOD_WAR:
               this.doClose();
               break;
            case NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_EFFECT:
               this._ui.showAllocaEffect(notification.getBody().from,notification.getBody().index,notification.getBody().viewType);
               break;
            case NoticeConst.CS_BLOOD_WAR_ATTRIBUTE_ALL_EFFECT:
               break;
            case NoticeConst.RE_BLOOD_BUY_FAIL_COUNT:
               this.refreshUi();
               this.closeAllUi();
               this.showSelectUi();
               break;
            case NoticeConst.RE_BLOOD_WAR_TAKE_STAR:
               p = notification.getBody() as Point;
               this._ui.showTakeEffect(p);
               break;
            case NoticeConst.STAGE_RESIZE:
               this._ui.stageResize();
               break;
            case NoticeConst.BLOODWAR_SELECT_EFFECT2_OVER:
               this.onEffectOverT(notification.getBody());
         }
      }
      
      protected function onEffectOverT(param1:Object) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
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
            sendNotification(NoticeConst.CHAT_INPUT_SET_FOCUS);
            return;
         }
         _loc2_.fighting = true;
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,int(param1.brid));
      }
      
      private function handleAttr() : void
      {
         var flag:Boolean = false;
         var cur:* = undefined;
         var id:int = 0;
         var xml:XML = null;
         var proxy:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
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
         var _loc1_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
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
      
      private function doClose() : void
      {
         sendNotification("BATTLE_REQUEST_QUIT");
         BattleConst.isBattle = false;
         GameScene.closeScene(GameScene.BLOODY_WAR);
         var _loc1_:* = GlobalDataManager.instance.heroInfo;
         sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
      }
      
      private function refreshUi() : void
      {
         var xml:XML;
         var proxy:BloodWarProxy = null;
         var count1:int = 0;
         var xml2:XML = null;
         var xml1:XML = null;
         proxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         this._ui.bestResult.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.08b"),proxy.maxLevel,proxy.maxStar);
         this._ui.currentResult.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.08b"),proxy.finish ? proxy.lastLevel() : proxy.currentLevel - 1,proxy.currentStar);
         this._ui.remainStar.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.09b"),proxy.remainStar);
         this._ui.remainCount.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.10b"),proxy.remainCount);
         this._ui.attackAddon.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.22"),proxy.attackAddon / 100);
         this._ui.defenceAddon.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.23"),proxy.defrencekAddon / 100);
         this._ui.bloodAddon.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.24"),proxy.bloodAddon / 100);
         this._ui.energyAddon.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.25"),proxy.energyAddon);
         xml = XmlManager.blood_ponits.blood_ponits.(@id == proxy.currentLevel)[0];
         this._ui.showBg(int(xml.@levelBg));
         this._ui.continueArea.visible = proxy.showContinueState;
         if(proxy.showContinueState)
         {
            this._ui.continueLabel1.text = StringUtil.substitute(Globalization.getString("bloodwar.62"),proxy.maxLevel,proxy.currentLevel);
            this._ui.continueLabel2.text = StringUtil.substitute(Globalization.getString("bloodwar.63"),proxy.currentStar);
            count1 = 0;
            for each(xml1 in XmlManager.blood_ponits.blood_ponits)
            {
               if(int(xml1.@id) > proxy.currentLevel && String(xml1.@fastId) != "")
               {
                  count1++;
               }
               if(count1 == 2)
               {
                  xml2 = xml1;
                  break;
               }
            }
            if(xml2)
            {
               this._ui.continueLabel3.text = StringUtil.substitute(Globalization.getString("bloodwar.64"),int(xml2.@id),int(xml2.@fastId));
            }
            else
            {
               this._ui.continueLabel3.text = "";
            }
         }
      }
      
      private function refreshRanks() : void
      {
         var totalPage:int;
         var htid:int = 0;
         var imgUrl:String = null;
         var headerImg:Icon = null;
         var proxy:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         if(proxy.champnion)
         {
            htid = int(XmlManager.roleConf.role.(@id == proxy.champnion.utid)[0].@htid);
            imgUrl = String(XmlManager.heroTemplete.heroes.(@htid == htid)[0].@bigHeadImg);
            while(this._ui.firstIconParent.numChildren != 0)
            {
               this._ui.firstIconParent.removeChildAt(0);
            }
            headerImg = new Icon();
            headerImg.setData(UrlManager.getHeroUrl(imgUrl));
            this._ui.firstIconParent.addChild(headerImg);
            this._ui.firstName.text = proxy.champnion.uname;
            this._ui.leftLvTxt.text = StringUtil.substitute(Globalization.getString("bloodwar.03"),proxy.champnion.level);
            this._ui.leftLevelTxt.text = StringUtil.substitute(Globalization.getString("bloodwar.04"),proxy.champnion.max_lv);
            this._ui.leftStarTxt.text = StringUtil.substitute(Globalization.getString("bloodwar.05"),proxy.champnion.max_star);
         }
         this._ui.userList.clearAll();
         this._ui.userList.addItems(proxy.rankUsers);
         this._ui.currentPlace.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.29"),proxy.currentPlace);
         this._ui.usersPageNav.currentPage = proxy.currentPage;
         totalPage = int(proxy.userCount / proxy.pagePer);
         totalPage += proxy.userCount % proxy.pagePer == 0 ? 0 : 1;
         this._ui.usersPageNav.totalPage = totalPage;
      }
      
      private function updataMsgList() : void
      {
         var _loc3_:* = undefined;
         var _loc1_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         this._ui.msgListText.htmlText = "";
         var _loc2_:String = "";
         for each(_loc3_ in _loc1_.msgs)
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
      
      private function showSelectUi() : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW,ModuleParams.act_Close));
         openModule(ModuleName.BLOODY_SELECT_DIFFICULTY_WINDOW);
      }
      
      private function initRoles(param1:Array) : void
      {
         this._ui.initRoles(param1);
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

