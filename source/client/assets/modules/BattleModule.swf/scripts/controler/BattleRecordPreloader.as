package controler
{
   import application.model.BattleDataProxy;
   import battleConfig.BattleConfiger;
   import display.MC2BitmapBufferPool;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import game.data.battle.BattleLoadSourceAnalyzer;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.ui.uiloader.UIloader;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.battle.BattleConfigerXMLManager;
   import game.xmlParsers.copy.CopyManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import mmo.utils.dataLoader.loadTypes.MonsterXmlLoader;
   import sourceManager.BackGroudImgManager;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class BattleRecordPreloader extends Sprite
   {
      
      public static const SOURCE_LOAD_COMPLETE:String = "SOURCE_LOAD_COMPLETE";
      
      private var _uiloader:UIloader;
      
      private var _dataLoader:DataLoader;
      
      private var _dloader:String = "loading/DLib.swf";
      
      private var _mcToBitmapPool:MC2BitmapBufferPool;
      
      private var loader:Loader;
      
      private var recallid:uint;
      
      public function BattleRecordPreloader()
      {
         super();
         this._dataLoader = new DataLoader();
         this._dataLoader.addLoaders(MonsterXmlLoader,".k.xml");
      }
      
      public function startLoad() : void
      {
         this.loadDlib();
      }
      
      private function loadUIFrameWork() : void
      {
         this._uiloader = new UIloader(this.handleUIFrameWorkLoadComplete);
         this.addChild(this._uiloader);
         this._uiloader.start();
      }
      
      private function loadDlib() : void
      {
         this.loader = new Loader();
         Core.stg.addChild(this.loader);
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoadComplete);
         var _loc1_:String = Config.mainAssetsPath + this._dloader;
         this.loader.load(new URLRequest(_loc1_),new LoaderContext(false,ApplicationDomain.currentDomain));
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         this.loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,this.onLoadComplete);
         if(ApplicationDomain.currentDomain.hasDefinition("DLoader"))
         {
            this.loadUIFrameWork();
         }
         else
         {
            this.recallid = setInterval(this.check,10);
         }
      }
      
      private function check() : void
      {
         if(ApplicationDomain.currentDomain.hasDefinition("DLoader"))
         {
            clearInterval(this.recallid);
            this.loadUIFrameWork();
         }
      }
      
      private function loadBattleBaseSource() : void
      {
         var _loc1_:Array = [];
         _loc1_ = BattleLoadSourceAnalyzer.MUST;
         _loc1_.push("moduleUi/swfs/battle.swf");
         this._dataLoader.load(_loc1_,this.handleBattleBaseSourceComplete,this.onBattleBaseLoading);
         AppFacade.instance.sendNotification(NoticeConst.LOADING_START);
         this.removeChild(this._uiloader);
      }
      
      private function onBattleBaseLoading() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[Globalization.getString("battle.9"),this._dataLoader.proPercent]);
      }
      
      private function loadBattleConfigSource() : void
      {
         var _loc2_:Array = null;
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.socketData != null) && _loc1_.socketData != "")
         {
            _loc2_ = [];
            _loc2_ = _loc1_.getConfigsNeedLoadList();
            this._dataLoader.load(_loc2_,this.handleBattleConfigsComplete,this.onBattleSourceLoading);
         }
      }
      
      private function handleBattleConfigsComplete() : void
      {
         this.loadBattleNeedSource();
      }
      
      private function loadBattleNeedSource() : void
      {
         var _loc2_:Array = null;
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.socketData != null) && _loc1_.socketData != "")
         {
            _loc2_ = [];
            _loc2_ = _loc1_.getSourceNeedLoadList();
            this._dataLoader.load(_loc2_,this.handleBattleNeedSourceComplete,this.onBattleSourceLoading);
         }
      }
      
      private function onBattleSourceLoading() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[Globalization.getString("battle.10"),this._dataLoader.proPercent]);
      }
      
      private function startCacheAnimation() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:RegExp = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         this._mcToBitmapPool = new MC2BitmapBufferPool();
         if(_loc1_)
         {
            _loc2_ = _loc1_.getRoleModelList();
            _loc4_ = int(_loc2_.length);
            _loc5_ = /^[A-Za-z]/;
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               if(!_loc5_.test(_loc2_[_loc7_]))
               {
                  _loc6_ = HeroDataUtil.getHeroModelid(uint(_loc2_[_loc7_]));
               }
               else
               {
                  _loc6_ = _loc2_[_loc7_];
               }
               this._mcToBitmapPool.push(_loc6_);
               _loc7_++;
            }
         }
         if(_loc1_)
         {
            _loc3_ = _loc1_.getAnimationList();
            _loc8_ = int(_loc3_.length);
            _loc10_ = 0;
            while(_loc10_ < _loc8_)
            {
               _loc9_ = _loc3_[_loc10_];
               if(SourceManager.instance.hasDefine(_loc9_))
               {
                  this._mcToBitmapPool.pushAnimation(_loc9_);
               }
               _loc10_++;
            }
         }
         this._mcToBitmapPool.callBack = this.onCatcheEnd;
         this._mcToBitmapPool.percentCallBack = this.onCachePercent;
         this._mcToBitmapPool.start(SourceManager.instance.mainContainer);
      }
      
      private function onCachePercent(param1:int) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[Globalization.getString("battle.10"),param1]);
      }
      
      private function onCatcheEnd() : void
      {
         this.dispatchEvent(new Event(SOURCE_LOAD_COMPLETE));
         AppFacade.instance.sendNotification(NoticeConst.LOADING_END);
      }
      
      private function initXML() : void
      {
         AffixManager.initAffixInfo(XmlManager.affixConf);
         ItemManager.getInstance().initItemData(XmlManager.itemsConf);
         CopyManager.initCopy(XmlManager.copyConf);
         CopyManager.initArmy(XmlManager.initXmlToDictionary(XmlManager.armyConf,"@id"));
         CopyManager.initTeam(XmlManager.teamConf);
         CopyManager.initCopyTeam(XmlManager.copyTeamConf);
         SkillAndBuffXMLManager.iniSkill(XmlManager.skill);
         SkillAndBuffXMLManager.iniBuff(XmlManager.buffer);
         HeroDataUtil.initHeroDictionaryData(XmlManager.heroTemplete);
         HeroDataUtil.initMonsterDictionaryData(XmlManager.monstersTemplete,XmlManager.monstersData);
         HeroDataUtil.initHeroGiftLevelData(XmlManager.heroGiftLevel);
         HeroDataUtil.initCardHeroDictionaryData(XmlManager.cardHeroXML);
         BattleConfigerXMLManager.inibackGroundImageXML(XmlManager.battleBackGround);
         BattleConfigerXMLManager.iniBattleRoleConfigXML(XmlManager.roleModelConfig);
         if(SourceManager.instance.imgManager == null)
         {
            SourceManager.instance.imgManager = new BackGroudImgManager();
         }
      }
      
      private function ini() : void
      {
         UIManager.initUIData();
         BattleConfiger.getInstance().requireSource = this._dataLoader.getXML(UrlManager.getXmlUrl("battleRequireSource"));
         UISprite.initial(SourceManager.instance.magicLayer);
         SkillAndBuffXMLManager.iniBuff(this._dataLoader.getXML(UrlManager.getXmlUrl("buffer")));
         SkillAndBuffXMLManager.iniSkill(this._dataLoader.getXML(UrlManager.getXmlUrl("skill")));
         BattleConfigerXMLManager.inibackGroundImageXML(this._dataLoader.getXML(UrlManager.getXmlUrl("battleBackGround")));
         BattleConfigerXMLManager.iniBattleRoleConfigXML(this._dataLoader.getXML(UrlManager.getXmlUrl("roleModelConfig")));
         ItemManager.getInstance().initItemData(XmlManager.itemsConf);
         CopyManager.initTeam(XmlManager.teamConf);
         CopyManager.initArmy(XmlManager.initXmlToDictionary(XmlManager.armyConf,"@id"));
         HeroDataUtil.initHeroDictionaryData(XmlManager.heroTemplete);
         HeroDataUtil.initMonsterDictionaryData(XmlManager.monstersTemplete,XmlManager.monstersData);
      }
      
      private function handleUIFrameWorkLoadComplete() : void
      {
         this.loadBattleBaseSource();
      }
      
      private function handleBattleBaseSourceComplete() : void
      {
         this.initXML();
         this.loadBattleConfigSource();
      }
      
      private function handleBattleNeedSourceComplete() : void
      {
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         SourceManager.instance.imgManager.backGround = this._dataLoader.getImgData(_loc1_.backGroundURL);
         this.onCatcheEnd();
      }
   }
}

