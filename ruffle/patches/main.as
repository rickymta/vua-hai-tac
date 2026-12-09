package
{
   import com.greensock.plugins.FramePlugin;
   import com.greensock.plugins.GlowFilterPlugin;
   import com.greensock.plugins.TweenPlugin;
   import flash.display.Sprite;
   import flash.display.StageAlign;
   import flash.display.StageScaleMode;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.UncaughtErrorEvent;
   import flash.external.ExternalInterface;
   import flash.system.Security;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import flash.utils.describeType;
   import flash.utils.getTimer;
   import game.Environment;
   import game.compose.ItemComposeManager;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.drag.DragManager;
   import game.items.ItemManager;
   import game.manager.XmlManager;
   import game.module.main.MainView;
   import game.modules.charity.manager.CharityManager;
   import game.modules.prize.view.PrizeActivityManager;
   import game.modules.store.configDatas.StoreManager;
   import game.modules.taskactivity.TaskActivityManager;
   import game.mvc.AppFacade;
   import game.net.BabelTimeSocket;
   import game.rooms.RoomManager;
   import game.ui.uiloader.UIloader;
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.battle.BattleConfigerXMLManager;
   import game.xmlParsers.cardActivity.CardActivityActManager;
   import game.xmlParsers.copy.CopyChainManager;
   import game.xmlParsers.copy.CopyChooserManager;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.TeamConfigManager;
   import game.xmlParsers.holiday.HolidayActivityManager;
   import game.xmlParsers.pretigeHero.PrestigeHerosManager;
   import game.xmlParsers.strengthen.StrengthenManager;
   import game.xmlParsers.talksEvent.TalkEventManager;
   import game.xmlParsers.talksEvent.TalksDataManager;
   import game.xmlParsers.treasure.TreasureConfigManager;
   import game.xmlParsers.treasure.TreasureLevelManager;
   import game.xmlParsers.treasure.TreasureManager;
   import game.xmlParsers.user.TitleManager;
   import game.xmlParsers.valuableBook.ValuableBookManager;
   import game.xmlParsers.worldRes.WorldResConfigManager;
   import game.xmlParsers.worldRes.WorldResManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.infoMC.HeroInfoMC;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.infoMC.TitleInfoMc;
   import mmo.ui.control.menu.Menu;
   import mmo.utils.DataLoader;
   import mmo.utils.dataLoader.loadTypes.MonsterXmlLoader;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class main extends Sprite
   {
      
      private var _uiLoader:UIloader;
      
      protected var skipLoading:Boolean = true;
      
      protected var debugAssetBaseUrl:String = null;
      
      protected var tipsXML:XML;
      
      public function main()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.init);
      }
      
      protected function init(param1:Event) : void
      {
         var event:Event = param1;
         stage.scaleMode = StageScaleMode.NO_SCALE;
         stage.align = StageAlign.TOP_LEFT;
         stage.frameRate = 30;
         stage.showDefaultContextMenu = false;
         tabEnabled = false;
         tabChildren = false;
         ExternalInterface.available && ExternalInterface.call("doResize");
         this.importDefinitions();
         this.setTextFormatLib();
         this.skipLoading && this.configAssetsPath();
         try
         {
            Security.allowDomain("*");
            ExternalInterface.available && ExternalInterface.addCallback("CallAsFun",this.jsCallAsFun);
         }
         catch(error:SecurityError)
         {
         }
      }
      
      private function jsCallAsFun() : String
      {
         if(MainData.getInstance().exitTipsData != null)
         {
            return MainData.getInstance().exitTipsData.addStr();
         }
         return "";
      }
      
      private function configAssetsPath() : void
      {
         Config.mainAssetsPath = this.getMainAssetsPath();
         var _loc1_:Object = Environment.loadingParams;
         if(_loc1_.hasOwnProperty("serverID"))
         {
            Config.serverID = _loc1_.serverID;
         }
         if(_loc1_.hasOwnProperty("assetPath"))
         {
            Config.mainAssetsPath = _loc1_.assetPath;
         }
         if(!_loc1_.hasOwnProperty("forumURL"))
         {
            Environment.loadingParams.forumURL = "http://bbs.hzw.zuiyouxi.com/bbs/forumdisplay.php?fid=3";
         }
         Config.gm = Boolean(_loc1_.GM != 0);
         DataLoader.BASEURL = Config.mainAssetsPath;
         if(this.debugAssetBaseUrl != null)
         {
            DataLoader.BASEURL = this.debugAssetBaseUrl;
         }
         this._uiLoader = new UIloader(this.loaderComplete);
         addChild(this._uiLoader);
         this._uiLoader.start(this.tipsXML);
      }
      
      private function initSocket() : void
      {
         var _loc1_:Object = Environment.loadingParams;
         var _loc2_:String = this.initHost();
         if(!_loc2_)
         {
            _loc2_ = _loc1_.host;
         }
         var _loc3_:int = this.initPort();
         if(_loc3_ == -1)
         {
            _loc3_ = int(_loc1_.port);
         }
         var _loc4_:int = this.initAMFType();
         if(_loc4_ == -1)
         {
            _loc4_ = int(_loc1_.AMF);
         }
         BabelTimeSocket.getInstance().addEventListener(Event.CONNECT,this.socketConnectedHandler);
         BabelTimeSocket.getInstance().addEventListener("timeCheckedError",this.onTimeCheckedError);
         BabelTimeSocket.getInstance().addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         BabelTimeSocket.getInstance().addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onSecurityError);
         BabelTimeSocket.getInstance().amfType = _loc4_;
         BabelTimeSocket.getInstance().connect(_loc2_,_loc3_);
         this._uiLoader.setLoadingContext(ResourceManager.getInstance().getString("Globalization","loadingTips.5"),100);
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         this._uiLoader.setLoadingContext(StringUtil.substitute(Globalization.getString("loadingTips.6"),Environment.loadingParams.forumURL),100);
      }
      
      private function onTimeCheckedError(param1:Event) : void
      {
         this._uiLoader.setLoadingContext(StringUtil.substitute(Globalization.getString("loadingTips.6"),Environment.loadingParams.forumURL),100);
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         this._uiLoader.setLoadingContext(StringUtil.substitute(Globalization.getString("loadingTips.6"),Environment.loadingParams.forumURL),100);
      }
      
      private function socketConnectedHandler(param1:Event) : void
      {
         this.mainStart();
      }
      
      protected function importDefinitions() : void
      {
         TweenPlugin.activate([FramePlugin,GlowFilterPlugin]);
      }
      
      protected function getMainAssetsPath() : String
      {
         return null;
      }
      
      protected function isConnetSever() : Boolean
      {
         return true;
      }
      
      private function loaderComplete() : void
      {
         if(this.isConnetSever())
         {
            this.initXML();
         }
         else
         {
            this.socketConnectedHandler(null);
         }
      }
      
      protected function initHost() : String
      {
         return null;
      }
      
      protected function initPort() : int
      {
         return -1;
      }
      
      protected function initAMFType() : int
      {
         return -1;
      }
      
      protected function mainStart() : void
      {
         this._uiLoader.setLoadingContext(ResourceManager.getInstance().getString("Globalization","loadingTips.9"),100);
      }
      
      // Ruffle patch: the original ran every step below in one frame (about 3 minutes
      // under Ruffle, "Page unresponsive"). They now run in the same order, at most
      // INIT_BUDGET_MS of work per frame, then the socket is opened as before.
      private static const INIT_BUDGET_MS:int = 60;

      private var initSteps:Array;

      private var initStepIndex:int = 0;

      private function initXML() : void
      {
         mouseEnabled = false;
         Core.stg = stage;
         addChild(new MainView());
         AppFacade.instance.startUp(this);
         this.initSteps = [
            function():void { HeroDataUtil.initHeroPreciousePropertyData(XmlManager.preciouseLevelPropertyList); },
            function():void { HeroDataUtil.initHeroPreciouseExpList(XmlManager.preciouseExp); },
            function():void { BabelTimeSocket.getInstance().useEncrypt = true; },
            function():void { ItemManager.getInstance().initItemData(XmlManager.itemsConf); },
            function():void { RoomManager.instance.initRoomData(XmlManager.room); },
            function():void { StoreManager.initStoreInfo(XmlManager.goodsConf,XmlManager.sellersConf); },
            function():void { AffixManager.initAffixInfo(XmlManager.affixConf); },
            function():void { ItemComposeManager.initGemComposeData(XmlManager.gemCompose); },
            function():void { StrengthenManager.initData(XmlManager.strengthen); },
            function():void { TeamConfigManager.init(XmlManager.teamConfigXML); },
            function():void { CopyManager.initCopy(XmlManager.copyConf); },
            function():void { CopyManager.initArmy(XmlManager.initXmlToDictionary(XmlManager.armyConf,"@id")); },
            function():void { CopyManager.initTeam(XmlManager.teamConf); },
            function():void { CopyManager.initCopyTeam(XmlManager.copyTeamConf); },
            function():void { CopyManager.initEliteCopy(XmlManager.eliteCopyConf); },
            function():void { CopyManager.initHeroCopy(XmlManager.heroCopyConf); },
            function():void { CopyChainManager.init(XmlManager.copyChainConf); },
            function():void { CopyChooserManager.init(XmlManager.copyChooserConf); },
            function():void { TalkEventManager.init(XmlManager.talkEventConf); },
            function():void { TalksDataManager.init(XmlManager.talksDataConf); },
            function():void { WorldResManager.init(XmlManager.worldResXMLConf); },
            function():void { WorldResConfigManager.init(XmlManager.worldResConfig); },
            function():void { SkillAndBuffXMLManager.iniSkill(XmlManager.skill); },
            function():void { SkillAndBuffXMLManager.iniBuff(XmlManager.buffer); },
            function():void { TreasureManager.init(XmlManager.treasure); },
            function():void { TreasureConfigManager.init(XmlManager.treasureConfig); },
            function():void { TreasureLevelManager.init(XmlManager.treasureLevel); },
            function():void { ActivityManager.initData(XmlManager.activityXML); },
            function():void { AchievementManager.initAchievementParentTypeXML(XmlManager.achievementParentType); },
            function():void { AchievementManager.initAchievementSubTypeXML(XmlManager.achievementSubType); },
            function():void { AchievementManager.initAchievementXML(XmlManager.achieve); },
            function():void { ValuableBookManager.initXMLData(XmlManager.valuableBook); },
            function():void { HeroDataUtil.initHeroDictionaryData(XmlManager.heroTemplete); },
            function():void { HeroDataUtil.initMonsterDictionaryData(XmlManager.monstersTemplete,XmlManager.monstersData); },
            function():void { HeroDataUtil.initCardHeroDictionaryData(XmlManager.cardHeroXML); },
            function():void { HeroDataUtil.initAttackTeamFight(XmlManager.boatBattle_hero); },
            function():void { HeroDataUtil.initHeroGiftLevelData(XmlManager.heroGiftLevel); },
            function():void { BattleConfigerXMLManager.inibackGroundImageXML(XmlManager.battleBackGround); },
            function():void { BattleConfigerXMLManager.iniBattleRoleConfigXML(XmlManager.roleModelConfig); },
            function():void { TitleManager.getInstance().initXML(XmlManager.titleXML); },
            function():void { PrestigeHerosManager.initXML(XmlManager.prestigeHerosConf); },
            function():void { PrizeActivityManager.getInstance().initXML(XmlManager.open_prize); },
            function():void { HolidayActivityManager.getInstance().initData(XmlManager.jierihuodongXML); },
            function():void { CardActivityActManager.getInstance().initData(XmlManager.card_ActivityXML); },
            function():void { Menu.setBase(MainView(Core.mainView).topView); },
            function():void { DragManager.dragBase = stage; },
            function():void { DragManager.setStopDragEvent(MouseEvent.MOUSE_UP); },
            function():void { IconInfoMC.setBase(MainView(Core.mainView).topView); },
            function():void { HeroInfoMC.setBase(MainView(Core.mainView).topView); },
            function():void { TitleInfoMc.setParentContainer(MainView(Core.mainView).topView); },
            function():void { CustomToolTipManager.instance.mainContainer = MainView(Core.mainView).topView; },
            function():void { CharityManager.getInstance().setData(XmlManager.valuereturn); },
            function():void { TaskActivityManager.getInstance().initXML(); },
            function():void { Core.dataLib.addLoaders(MonsterXmlLoader,".k.xml"); },
            function():void { useUncaughtError && setUncaughtErrorEvents(); },
            function():void { Config.battelDebug && setConsole(); }
         ];
         this.initStepIndex = 0;
         addEventListener(Event.ENTER_FRAME,this.runInitSteps);
      }

      private function runInitSteps(param1:Event) : void
      {
         var _loc2_:int = getTimer();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(this.initStepIndex < this.initSteps.length && getTimer() - _loc2_ < INIT_BUDGET_MS)
         {
            _loc3_ = getTimer();
            this.initSteps[this.initStepIndex]();
            if(getTimer() - _loc3_ > 300)
            {
               trace("[vht] init step " + this.initStepIndex + " " + (getTimer() - _loc3_) + " ms");
            }
            this.initStepIndex++;
         }
         if(this.initStepIndex < this.initSteps.length)
         {
            _loc4_ = this.initStepIndex * 100 / this.initSteps.length;
            this._uiLoader.setLoadingContext(ResourceManager.getInstance().getString("Globalization","loadingTips.10") + " " + _loc4_ + "%",_loc4_);
            return;
         }
         removeEventListener(Event.ENTER_FRAME,this.runInitSteps);
         this.initSteps = null;
         this.initSocket();
      }

      public function setLoadingParams(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Date = null;
         Environment.loadingParams = param1;
         if(Environment.loadingParams.hasOwnProperty("offset"))
         {
            TimeManager.offset = Environment.loadingParams.offset;
         }
         if(Environment.loadingParams.openDateTime)
         {
            _loc2_ = String(Environment.loadingParams.openDateTime).split("-");
            --_loc2_[1];
            _loc3_ = new Date(Number(_loc2_[0]),Number(_loc2_[1]),Number(_loc2_[2]),Number(_loc2_[3]),Number(_loc2_[4]),Number(_loc2_[5]));
            Environment.openSeverTime = _loc3_.getTime();
         }
      }
      
      private function setUncaughtErrorEvents() : void
      {
         loaderInfo.uncaughtErrorEvents.addEventListener(UncaughtErrorEvent.UNCAUGHT_ERROR,this.onUncaughtError);
      }
      
      private function onUncaughtError(param1:UncaughtErrorEvent) : void
      {
         param1.preventDefault();
      }
      
      private function errorFormat(param1:Error) : String
      {
         var _loc2_:String = "";
         _loc2_ += "name: " + param1.name + "\n";
         _loc2_ += "errorID: " + param1.errorID + "\n";
         _loc2_ += "message: " + param1.message + "\n";
         return _loc2_ + ("stack: " + param1.getStackTrace());
      }
      
      private function setConsole() : void
      {
         Core.topView.addChild(Console.getInstance());
         stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         switch(param1.keyCode)
         {
            case Keyboard.BACKQUOTE:
               if(param1.ctrlKey)
               {
                  Console.getInstance().switchConsole();
               }
         }
      }
      
      protected function get useUncaughtError() : Boolean
      {
         return false;
      }
      
      public function setTipsXML(param1:XML) : void
      {
         this.tipsXML = param1;
         this.configAssetsPath();
      }
      
      private function setTextFormatLib() : void
      {
         var _loc3_:XML = null;
         var _loc4_:TextFormat = null;
         var _loc1_:String = Environment.loadingParams.globalization;
         if(!_loc1_ || _loc1_ == "zh_CN" || _loc1_ == "")
         {
            return;
         }
         var _loc2_:XMLList = describeType(TextFormatLib).variable;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = TextFormatLib[_loc3_.@name] as TextFormat;
            if(!_loc4_)
            {
               continue;
            }
            switch(_loc1_)
            {
               case "vi":
                  _loc4_.size = 11;
                  _loc4_.font = "New time roman";
            }
         }
      }
   }
}

