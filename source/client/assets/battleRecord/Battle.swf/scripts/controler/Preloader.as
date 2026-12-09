package controler
{
   import application.model.BattleDataProxy;
   import battleConfig.BattleConfiger;
   import display.MC2BitmapBufferPool;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.data.battle.BattleLoadSourceAnalyzer;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.battle.BattleConst;
   import game.modules.battle.proxy.BattleRecordPlayProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.ui.uiloader.UIloader;
   import game.xmlParsers.battle.BattleConfigerXMLManager;
   import game.xmlParsers.copy.CopyManager;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import sourceManager.BackGroudImgManager;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   import util.Globalization;
   
   public final class Preloader extends Sprite
   {
      
      public static const SOURCE_LOAD_COMPLETE:String = "SOURCE_LOAD_COMPLETE";
      
      public static const SOURCE_LOAD_ERROR:String = "SOURCE_LOAD_ERROR";
      
      private var _batllePath:String = "battle/";
      
      private var _xmlPath:String = "xmls/";
      
      private var _soundPath:String = "sounds/";
      
      private var _loadFileNamesList:Array = [UrlManager.getXmlUrl("buffer"),UrlManager.getSWFModel("TownModule.swf"),UrlManager.getXmlUrl("skill"),this._soundPath + "battleSound.swf",this._batllePath + "heffect_8.swf",this._batllePath + "battleShowEff.swf",this._batllePath + "meffect_41.swf",this._batllePath + "battleBackGround.xml",this._xmlPath + "monsters_tmpl.xml",this._xmlPath + "monsters.xml",this._batllePath + "roleModelConfig.xml",this._batllePath + "battle_baoqi.swf",this._batllePath + "bullet_6.swf",this._batllePath + "battle_baoqi.swf",this._batllePath + "heffect_15.swf",this._batllePath + "beffect_21.swf"];
      
      private var _loader:DataLoader;
      
      private var _uiLoader:UIloader;
      
      private var _mcToBitmapPool:MC2BitmapBufferPool;
      
      private var _loadAnimation:MovieClip;
      
      private var _releaseLoader:LoadFileFromXmlOnSameFilePath;
      
      private var _requireSource:LoadFileFromXmlOnSameFilePath;
      
      private var _maskSkin:UISprite;
      
      private var _maskAnimation:MovieClip;
      
      public function Preloader()
      {
         super();
      }
      
      private function omComplete() : void
      {
         if(SourceManager.instance.debug)
         {
            this.startLoadUI();
         }
         else if(SourceManager.onLineDebug)
         {
            this.loadDebugModeSource();
         }
         else
         {
            this.loaderComplete();
         }
      }
      
      private function startLoadUI() : void
      {
         this._uiLoader = new UIloader(this.onUIFrameWorkLoadComplete);
         this._uiLoader.start();
         SourceManager.instance.mainContainer.addChild(this._uiLoader);
      }
      
      private function onUIFrameWorkLoadComplete() : void
      {
         DisplayHelper.removeFromStage(this._uiLoader);
         this.loadDebugMustSource();
      }
      
      private function loadDebugMustSource() : void
      {
         if(this._loader == null)
         {
            this._loader = new DataLoader();
         }
         this._loadFileNamesList = [];
         this._loadFileNamesList = BattleLoadSourceAnalyzer.MUST;
         this._loadFileNamesList.push(this._batllePath + "battleRequireSource.xml");
         this._loadFileNamesList.push(this._batllePath + "roleModelConfig.xml");
         this._loader.load(this._loadFileNamesList,this.handleDebugMustSourceLoadComplete,null,null,0,null,9999);
      }
      
      private function handleDebugMustSourceLoadComplete() : void
      {
         this.loadDebugModeSource();
      }
      
      private function loadDebugModeSource() : void
      {
         if(this._loader == null)
         {
            this._loader = new DataLoader();
         }
         this._loader.load(BattleLoadSourceAnalyzer.CHOOSE,this.loaderComplete);
      }
      
      private function loaderComplete() : void
      {
         var _loc1_:XML = null;
         this._loader && (BattleConfiger.getInstance().requireSource = this._loader.getXML(this._batllePath + "battleRequireSource.xml"));
         if(SourceManager.instance.debug)
         {
            UIManager.initUIData();
            UISprite.initial(SourceManager.instance.magicLayer);
            SkillAndBuffXMLManager.iniBuff(this._loader.getXML(UrlManager.getXmlUrl("buffer")));
            SkillAndBuffXMLManager.iniSkill(this._loader.getXML(UrlManager.getXmlUrl("skill")));
            BattleConfigerXMLManager.inibackGroundImageXML(this._loader.getXML(UrlManager.getXmlUrl("battleBackGround")));
            BattleConfigerXMLManager.iniBattleRoleConfigXML(this._loader.getXML(UrlManager.getXmlUrl("roleModelConfig")));
            XmlManager.heroTemplete = this._loader.getXML(UrlManager.getXmlUrl("heroes"));
            XmlManager.monstersTemplete = this._loader.getXML(this._xmlPath + "monsters_tmpl.xml");
            XmlManager.monstersData = this._loader.getXML(this._xmlPath + "monsters.xml");
            XmlManager.teamConf = this._loader.getXML(this._xmlPath + "team.xml");
            XmlManager.armyConf = this._loader.getXML(this._xmlPath + "army.xml");
            _loc1_ = this._loader.getXML(UrlManager.getXmlUrl("itemconfig"));
            XmlManager.itemsConf = _loc1_;
            ItemManager.getInstance().initItemData(XmlManager.itemsConf);
            CopyManager.initTeam(XmlManager.teamConf);
            CopyManager.initArmy(XmlManager.initXmlToDictionary(XmlManager.armyConf,"@id"));
            HeroDataUtil.initHeroDictionaryData(XmlManager.heroTemplete);
            HeroDataUtil.initMonsterDictionaryData(XmlManager.monstersTemplete,XmlManager.monstersData);
            this.loadRequireSource();
         }
         else if(SourceManager.onLineDebug)
         {
            this.loadBackGroundImg();
         }
         else
         {
            this.onBackGroundImgageLoadComplete();
         }
      }
      
      private function loadRequireSource() : void
      {
         this._requireSource = new LoadFileFromXmlOnSameFilePath();
         this._requireSource.load(BattleConfiger.getInstance().requireSource,"id","fileName",this._batllePath,this.onRequireSourceLoadComplete);
      }
      
      private function onRequireSourceLoadComplete() : void
      {
         this.loadBackGroundImg();
      }
      
      private function loadBackGroundImg() : void
      {
         SourceManager.instance.imgManager = new BackGroudImgManager();
         SourceManager.instance.imgManager.loadAllImg(this.onBackGroundImgageLoadComplete);
      }
      
      private function onBackGroundImgageLoadComplete() : void
      {
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.socketData != null) && _loc1_.socketData != "")
         {
            if(SourceManager.record)
            {
               this.loadRecordBattleSource();
            }
            else
            {
               SourceManager.instance.imgManager = new BackGroudImgManager();
               this.onReleaseSourceLoadComplete();
            }
         }
         else
         {
            this._releaseLoader = new LoadFileFromXmlOnSameFilePath();
            this._releaseLoader.load(BattleConfigerXMLManager.roleMoedel,"id","fileName",this._batllePath,this.onReleaseSourceLoadComplete,this.onReleaseSourceLoadComplete);
         }
      }
      
      private function loadRecordBattleSource() : void
      {
         var _loc2_:Array = null;
         if(this._loader == null)
         {
            this._loader = new DataLoader();
         }
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc1_) && Boolean(_loc1_.socketData != null) && _loc1_.socketData != "")
         {
            _loc2_ = [];
            _loc2_ = _loc1_.getSourceNeedLoadList();
            this._loader.load(_loc2_,this.onRecordBattleSourceComplete);
         }
      }
      
      private function onRecordBattleSourceComplete() : void
      {
         SourceManager.instance.imgManager = new BackGroudImgManager();
         this.onReleaseSourceLoadComplete();
      }
      
      private function onLoadNeedSourceError() : void
      {
         this.onReleaseSourceLoadComplete();
      }
      
      private function onReleaseSourceLoadComplete() : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:RegExp = null;
         var _loc12_:String = null;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc17_:int = 0;
         var _loc1_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         var _loc2_:BattleRecordPlayProxy = AppFacade.instance.retrieveProxy(BattleRecordPlayProxy.NAME) as BattleRecordPlayProxy;
         if(Boolean(_loc2_) && _loc2_.battckBackGroudImageData != null)
         {
            SourceManager.instance.imgManager.backGround = _loc2_.battckBackGroudImageData;
         }
         if(Boolean(_loc1_) && Boolean(_loc2_))
         {
            _loc3_ = _loc2_.modelConfigXMLList;
            if(Boolean(_loc3_) && _loc3_.length > 0)
            {
               _loc4_ = int(_loc3_.length);
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  _loc6_ = _loc2_.indexXMLWithURL(_loc3_[_loc5_]);
                  if(_loc6_ != null && _loc6_ != "")
                  {
                     BattleConfiger.getInstance().pushAnimationJumpFrameConfig(_loc6_);
                  }
                  _loc5_++;
               }
            }
         }
         if(this._releaseLoader)
         {
            _loc7_ = this._releaseLoader.xmlLoadList;
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               if(this._releaseLoader.loader.getXML(_loc7_[_loc8_]) != null)
               {
                  BattleConfiger.getInstance().pushAnimationJumpFrameConfig(this._releaseLoader.loader.getXML(_loc7_[_loc8_]));
               }
               _loc8_++;
            }
         }
         if(Boolean(_loc1_) && Boolean(_loc1_.socketData != null) && _loc1_.socketData != "")
         {
            this._mcToBitmapPool = new MC2BitmapBufferPool();
            _loc9_ = _loc1_.getRoleModelList();
            _loc10_ = int(_loc9_.length);
            _loc11_ = /^[A-Za-z]/;
            _loc13_ = 0;
            while(_loc13_ < _loc10_)
            {
               if(!_loc11_.test(_loc9_[_loc13_]))
               {
                  _loc12_ = HeroDataUtil.getHeroModelid(uint(_loc9_[_loc13_]));
               }
               else
               {
                  _loc12_ = _loc9_[_loc13_];
               }
               this._mcToBitmapPool.push(_loc12_);
               _loc13_++;
            }
            _loc14_ = _loc1_.getAnimationList();
            _loc15_ = int(_loc14_.length);
            _loc17_ = 0;
            while(_loc17_ < _loc15_)
            {
               _loc16_ = _loc14_[_loc17_];
               if(SourceManager.instance.hasDefine(_loc16_))
               {
                  this._mcToBitmapPool.pushAnimation(_loc16_);
               }
               _loc17_++;
            }
            this._mcToBitmapPool.callBack = this.onCatcheEnd;
            this._mcToBitmapPool.percentCallBack = this.onCachePercent;
            this.onCatcheEnd();
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_END);
            if(this._loadAnimation)
            {
               DisplayHelper.removeFromStage(this._loadAnimation);
               this._loadAnimation.stop();
               this._loadAnimation = null;
            }
            DisplayHelper.removeFromStage(this._maskSkin);
            DisplayHelper.removeFromStage(BattleConst.mask);
            this.dispatchEvent(new Event(SOURCE_LOAD_COMPLETE));
         }
      }
      
      private function onCachePercent(param1:int) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[param1,Globalization.getString("battle.63")]);
      }
      
      private function onCatcheEnd() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_END);
         if(this._loadAnimation)
         {
            DisplayHelper.removeFromStage(this._loadAnimation);
            this._loadAnimation.stop();
            this._loadAnimation = null;
         }
         DisplayHelper.removeFromStage(BattleConst.mask);
         this.dispatchEvent(new Event(SOURCE_LOAD_COMPLETE));
      }
      
      private function playShowEff() : void
      {
         var _loc1_:int = Math.random() * 2 + 1;
         var _loc2_:String = "battleShowEff_" + _loc1_;
         if(!this._maskSkin)
         {
            this._maskSkin = new UISprite();
            this._maskSkin.graphics.beginFill(0,1);
            this._maskSkin.graphics.drawRect(0,0,Core.stgW,Core.stgH);
            this._maskSkin.graphics.endFill();
            SourceManager.instance.mainContainer.addChild(this._maskSkin);
         }
         if(!this._maskAnimation)
         {
            this._maskAnimation = SourceManager.instance.getMovieClipAnimation(_loc2_,true);
            this._maskAnimation.stop();
            SourceManager.instance.mainContainer.addChild(this._maskAnimation);
         }
         this._maskSkin.mask = this._maskAnimation;
         this._maskAnimation.addFrameScript(this._maskAnimation.totalFrames - 1,this.onShowEffEnd);
         this._maskAnimation.gotoAndPlay(1);
      }
      
      private function onShowEffEnd() : void
      {
         this._maskAnimation.stop();
         this._maskAnimation.addFrameScript(this._maskAnimation.totalFrames - 1,null);
         DisplayHelper.removeFromStage(this._maskAnimation);
         DisplayHelper.removeFromStage(this._maskSkin);
         this.dispatchEvent(new Event(SOURCE_LOAD_COMPLETE));
      }
      
      public function startLoad() : void
      {
         if(BattleConst.mask == null)
         {
            BattleConst.mask = new UISprite();
            BattleConst.mask.graphics.beginFill(0,1);
            BattleConst.mask.graphics.drawRect(0,0,Core.stgW,Core.stgH);
            BattleConst.mask.graphics.endFill();
         }
         if(!BattleConst.mask.parent)
         {
            SourceManager.instance.mainContainer.addChild(BattleConst.mask);
         }
         if(SourceManager.instance.debug)
         {
            this.startLoadUI();
         }
         else if(SourceManager.onLineDebug)
         {
            this._loadFileNamesList = [];
            this._loadFileNamesList = BattleLoadSourceAnalyzer.MUST;
            this._loadFileNamesList.push(this._batllePath + "battleRequireSource.xml");
            this._loader = new DataLoader();
            this._loader.load(this._loadFileNamesList,this.omComplete);
         }
         else
         {
            this.loaderComplete();
         }
      }
      
      public function dispose() : void
      {
         if(this._mcToBitmapPool)
         {
            this._mcToBitmapPool.dispose();
            this._mcToBitmapPool = null;
         }
         if(this._loader)
         {
            this._loader.disposeAllData();
            this._loader = null;
         }
         if(this._releaseLoader)
         {
            this._releaseLoader.dispose();
         }
         if(this._requireSource)
         {
            this._requireSource.dispose();
         }
      }
      
      public function get loadAnimation() : MovieClip
      {
         return this._loadAnimation;
      }
      
      public function set loadAnimation(param1:MovieClip) : void
      {
         this._loadAnimation = param1;
      }
   }
}

