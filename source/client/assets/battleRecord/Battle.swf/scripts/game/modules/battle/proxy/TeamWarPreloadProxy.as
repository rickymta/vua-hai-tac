package game.modules.battle.proxy
{
   import flash.utils.ByteArray;
   import game.clientTrace;
   import game.core.scene.GameScene;
   import game.data.battle.TeamWarBattleLoadSourceAnalyzer;
   import game.data.battle.TeamWarModuleParams;
   import game.manager.UrlManager;
   import game.modules.battle.BattleConst;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.utils.DataLoader;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Base64Coder;
   import util.DisplayHelper;
   import util.Globalization;
   
   public final class TeamWarPreloadProxy extends Proxy
   {
      
      public static const NAME:String = "TeamWarPreloadProxy";
      
      private var _dataLoader:DataLoader;
      
      private var _needLoadList:Array;
      
      private var _teamWarPara:TeamWarModuleParams;
      
      private var _preLoadBattleIDList:Array;
      
      private var _needLoadSourceNames:Array;
      
      private var _currentLoadID:String;
      
      private var _battleStringList:Array;
      
      private const TAG_WAR_DATA:String = "arena";
      
      private const TAG_WAR_INDEX:String = "index";
      
      private const TAG_WAR_RESULT:String = "result";
      
      private const TAG_WAR_TEAM_A:String = "team1";
      
      private const TAG_WAR_TEAM_B:String = "team2";
      
      private const TAG_WAR_LEVEL:String = "level";
      
      private const TAG_WAR_NAME:String = "name";
      
      private const TAG_WAR_TEAM_COUNT:String = "memberCount";
      
      private const TAG_TYPE:String = "type";
      
      private var loadFileNamesList:Array = [UrlManager.getHeroModelSWF("animationTW.swf"),UrlManager.getHeroModelSWF("A001_small.swf"),UrlManager.getHeroModelSWF("A007_small.swf"),UrlManager.getHeroModelSWF("teamWarBuff.swf"),UrlManager.getHeroModelSWF("heffect_3_small.swf"),UrlManager.getTeamWarSourcePath("teamWarWinAnimation.swf"),UrlManager.getBattleBackGroundImgUrl("teamWar.jpg")];
      
      private var totalBattleNum:uint;
      
      public function TeamWarPreloadProxy()
      {
         super(NAME);
         this._preLoadBattleIDList = new Array();
         this._battleStringList = new Array();
         if(this._dataLoader == null)
         {
            this._dataLoader = Core.dataLib;
         }
      }
      
      public function preload(param1:TeamWarModuleParams, param2:Boolean = false) : void
      {
         DisplayHelper.removeFromStage(BattleConst.mask);
         if(BattleConst.mask == null)
         {
            BattleConst.mask = new UISprite();
            BattleConst.mask.mouseEnabled = false;
            BattleConst.mask.mouseChildren = false;
         }
         BattleConst.mask.graphics.beginFill(0);
         BattleConst.mask.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         BattleConst.mask.graphics.endFill();
         Core.loadingView.addChild(BattleConst.mask);
         this._battleStringList = new Array();
         this._teamWarPara = param1;
         this._needLoadSourceNames = new Array();
         this.getPreloadBattleIDList();
         if(this._preLoadBattleIDList.length > 0)
         {
            this.requestNextBattleString();
         }
         else
         {
            this.onLoadComplete();
         }
      }
      
      public function pushBattleString(param1:String, param2:String) : void
      {
         if(this._currentLoadID == param1)
         {
            this._battleStringList.push(param2);
         }
         if(this._preLoadBattleIDList.length == 0)
         {
            this.loadConfigFiles();
         }
         else
         {
            this.requestNextBattleString();
         }
      }
      
      private function onLoadComplete() : void
      {
         var _loc1_:TeamWarModuleParams = new TeamWarModuleParams();
         GameScene.enterScene(GameScene.TEAMWAR,this._teamWarPara);
      }
      
      private function onLoading() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[this._dataLoader.proPercent,Globalization.getString("battle.55")]);
      }
      
      private function onLoadError() : void
      {
         DisplayHelper.removeFromStage(BattleConst.mask);
         AppFacade.instance.sendNotification(NoticeConst.TEAM_WAR_PRELOAD_SOURCE_LOADER_ERROR);
      }
      
      private function loadConfigFiles() : void
      {
         var _loc5_:Object = null;
         var _loc6_:Array = null;
         if(this._dataLoader == null)
         {
            this._dataLoader = Core.dataLib;
         }
         var _loc1_:Array = [];
         var _loc2_:TeamWarBattleLoadSourceAnalyzer = new TeamWarBattleLoadSourceAnalyzer();
         var _loc3_:int = int(this._battleStringList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this.battleStringToObject(this._battleStringList[_loc4_]);
            _loc6_ = _loc2_.getConfigList(_loc5_);
            _loc1_ = _loc1_.concat(_loc6_);
            _loc4_++;
         }
         this._dataLoader.load(_loc1_,this.onLoadConfigComplete,this.onLoading,null,0,this.onLoadError,50);
      }
      
      private function onLoadConfigComplete() : void
      {
         this.getLoadSourceNames();
         this.startLoadSource();
      }
      
      private function startLoadSource() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_START);
         this.checkSourceNames();
         var _loc1_:int = int(this._needLoadSourceNames.length);
         this._dataLoader.load(this._needLoadSourceNames,this.onLoadComplete,this.onLoading,null,0,this.onLoadError,50);
      }
      
      private function checkSourceNames() : void
      {
         var _loc1_:Array = [];
         var _loc2_:int = int(this._needLoadSourceNames.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._needLoadSourceNames[_loc3_] != null && this._needLoadSourceNames[_loc3_] != "")
            {
               _loc1_.push(this._needLoadSourceNames[_loc3_]);
            }
            _loc3_++;
         }
         this._needLoadSourceNames = _loc1_;
      }
      
      private function requestNextBattleString() : void
      {
         var _loc1_:BattleRecordPlayProxy = null;
         var _loc2_:Object = null;
         if(this._preLoadBattleIDList.length > 0)
         {
            _loc1_ = facade.retrieveProxy(BattleRecordPlayProxy.NAME) as BattleRecordPlayProxy;
            _loc2_ = this._preLoadBattleIDList.pop();
            this._currentLoadID = String(_loc2_.brid);
            _loc1_.requestTeamWarString(this._currentLoadID);
            return;
         }
         throw new Error("::bug id : 2012-4-12 23:34:29");
      }
      
      private function getPreloadBattleIDList() : void
      {
         var _battleData:Object = null;
         var result:Array = null;
         var stage1List:Array = null;
         var stage2List:Array = null;
         var stage3List:Array = null;
         var length:int = 0;
         var byte:ByteArray = new ByteArray();
         try
         {
            byte = util.Base64Coder.decodeToByteArray(this._teamWarPara.battleString);
            byte.position = 0;
            byte.uncompress();
            byte.position = 0;
            _battleData = byte.readObject();
         }
         catch(e:*)
         {
            throw new Error("战斗串解析失败::bug id : 2012-3-20 10:52:50");
         }
         if(_battleData)
         {
            result = _battleData[this.TAG_WAR_DATA] as Array;
            if(Boolean(result) && result.length == 3)
            {
               stage1List = result[0] as Array;
               stage2List = result[1] as Array;
               stage3List = result[2] as Array;
               length = 0;
               this.totalBattleNum = 0;
               if(Boolean(stage1List) && stage1List.length > 0)
               {
                  length = Math.ceil(stage1List.length / 2);
                  this.totalBattleNum += stage1List.length;
                  this._preLoadBattleIDList = this._preLoadBattleIDList.concat(stage1List.slice(0,length));
               }
               if(Boolean(stage2List) && stage2List.length > 0)
               {
                  length = Math.ceil(stage2List.length / 2);
                  this.totalBattleNum += stage2List.length;
                  this._preLoadBattleIDList = this._preLoadBattleIDList.concat(stage2List.slice(0,length));
               }
               if(Boolean(stage3List) && stage3List.length > 0)
               {
                  length = Math.ceil(stage3List.length / 2);
                  this.totalBattleNum += stage3List.length;
                  this._preLoadBattleIDList = this._preLoadBattleIDList.concat(stage3List.slice(0,length));
               }
               if(this._preLoadBattleIDList.length > 10)
               {
                  this._preLoadBattleIDList = this._preLoadBattleIDList.splice(0,10);
               }
               if(this.totalBattleNum == 0)
               {
                  clientTrace("组队战0场次战斗");
               }
            }
         }
      }
      
      private function getLoadSourceNames() : void
      {
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:TeamWarBattleLoadSourceAnalyzer = new TeamWarBattleLoadSourceAnalyzer();
         var _loc2_:int = int(this._battleStringList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.battleStringToObject(this._battleStringList[_loc3_]);
            _loc1_.reset();
            _loc1_.data = _loc4_;
            if(this._needLoadSourceNames.length == 0)
            {
               this._needLoadSourceNames = _loc1_.needLoadList;
            }
            else
            {
               _loc5_ = _loc1_.needLoadList;
               _loc6_ = int(_loc5_.length);
               _loc7_ = 0;
               while(_loc7_ < _loc6_)
               {
                  if(_loc5_[_loc3_] != undefined && _loc5_[_loc3_] != null && _loc5_[_loc3_] != "" && this._needLoadSourceNames.indexOf(_loc5_[_loc3_]) < 0)
                  {
                     this._needLoadSourceNames.push(_loc5_[_loc3_]);
                  }
                  _loc7_++;
               }
            }
            _loc3_++;
         }
         this._needLoadSourceNames = this._needLoadSourceNames.concat(this.loadFileNamesList);
      }
      
      private function addToSourceNamesList(param1:String) : void
      {
         if(this._needLoadSourceNames.indexOf(param1) < 0)
         {
            this._needLoadSourceNames.push(param1);
         }
      }
      
      private function battleStringToObject(param1:String) : Object
      {
         var byte:ByteArray = null;
         var obj:Object = null;
         var string:String = param1;
         try
         {
            byte = util.Base64Coder.decodeToByteArray(string);
            byte.position = 0;
            byte.uncompress();
            byte.position = 0;
            obj = byte.readObject();
         }
         catch(e:*)
         {
            throw new Error("战斗串解析失败::bug id : 2012-3-20 10:52:50");
         }
         return obj;
      }
      
      override public function onRemove() : void
      {
      }
      
      public function get dataLoader() : DataLoader
      {
         return this._dataLoader;
      }
   }
}

