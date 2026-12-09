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
      
      private function initXML() : void
      {
         mouseEnabled = false;
         Core.stg = stage;
         addChild(new MainView());
         AppFacade.instance.startUp(this);
         HeroDataUtil.initHeroPreciousePropertyData(XmlManager.preciouseLevelPropertyList);
         HeroDataUtil.initHeroPreciouseExpList(XmlManager.preciouseExp);
         BabelTimeSocket.getInstance().useEncrypt = true;
         ItemManager.getInstance().initItemData(XmlManager.itemsConf);
         RoomManager.instance.initRoomData(XmlManager.room);
         StoreManager.initStoreInfo(XmlManager.goodsConf,XmlManager.sellersConf);
         AffixManager.initAffixInfo(XmlManager.affixConf);
         ItemComposeManager.initGemComposeData(XmlManager.gemCompose);
         StrengthenManager.initData(XmlManager.strengthen);
         TeamConfigManager.init(XmlManager.teamConfigXML);
         CopyManager.initCopy(XmlManager.copyConf);
         CopyManager.initArmy(XmlManager.initXmlToDictionary(XmlManager.armyConf,"@id"));
         CopyManager.initTeam(XmlManager.teamConf);
         CopyManager.initCopyTeam(XmlManager.copyTeamConf);
         CopyManager.initEliteCopy(XmlManager.eliteCopyConf);
         CopyManager.initHeroCopy(XmlManager.heroCopyConf);
         CopyChainManager.init(XmlManager.copyChainConf);
         CopyChooserManager.init(XmlManager.copyChooserConf);
         TalkEventManager.init(XmlManager.talkEventConf);
         TalksDataManager.init(XmlManager.talksDataConf);
         WorldResManager.init(XmlManager.worldResXMLConf);
         WorldResConfigManager.init(XmlManager.worldResConfig);
         SkillAndBuffXMLManager.iniSkill(XmlManager.skill);
         SkillAndBuffXMLManager.iniBuff(XmlManager.buffer);
         TreasureManager.init(XmlManager.treasure);
         TreasureConfigManager.init(XmlManager.treasureConfig);
         TreasureLevelManager.init(XmlManager.treasureLevel);
         ActivityManager.initData(XmlManager.activityXML);
         AchievementManager.initAchievementParentTypeXML(XmlManager.achievementParentType);
         AchievementManager.initAchievementSubTypeXML(XmlManager.achievementSubType);
         AchievementManager.initAchievementXML(XmlManager.achieve);
         ValuableBookManager.initXMLData(XmlManager.valuableBook);
         HeroDataUtil.initHeroDictionaryData(XmlManager.heroTemplete);
         HeroDataUtil.initMonsterDictionaryData(XmlManager.monstersTemplete,XmlManager.monstersData);
         HeroDataUtil.initCardHeroDictionaryData(XmlManager.cardHeroXML);
         HeroDataUtil.initAttackTeamFight(XmlManager.boatBattle_hero);
         HeroDataUtil.initHeroGiftLevelData(XmlManager.heroGiftLevel);
         BattleConfigerXMLManager.inibackGroundImageXML(XmlManager.battleBackGround);
         BattleConfigerXMLManager.iniBattleRoleConfigXML(XmlManager.roleModelConfig);
         TitleManager.getInstance().initXML(XmlManager.titleXML);
         PrestigeHerosManager.initXML(XmlManager.prestigeHerosConf);
         PrizeActivityManager.getInstance().initXML(XmlManager.open_prize);
         HolidayActivityManager.getInstance().initData(XmlManager.jierihuodongXML);
         CardActivityActManager.getInstance().initData(XmlManager.card_ActivityXML);
         Menu.setBase(MainView(Core.mainView).topView);
         DragManager.dragBase = stage;
         DragManager.setStopDragEvent(MouseEvent.MOUSE_UP);
         IconInfoMC.setBase(MainView(Core.mainView).topView);
         HeroInfoMC.setBase(MainView(Core.mainView).topView);
         TitleInfoMc.setParentContainer(MainView(Core.mainView).topView);
         CustomToolTipManager.instance.mainContainer = MainView(Core.mainView).topView;
         CharityManager.getInstance().setData(XmlManager.valuereturn);
         TaskActivityManager.getInstance().initXML();
         Core.dataLib.addLoaders(MonsterXmlLoader,".k.xml");
         this.useUncaughtError && this.setUncaughtErrorEvents();
         Config.battelDebug && this.setConsole();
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

