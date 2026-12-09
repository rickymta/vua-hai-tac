package MVC.model
{
   import game.data.battle.TeamWarBattleLoadSourceAnalyzer;
   import game.modules.battle.proxy.BattleRecordPlayProxy;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import manager.SourceManagerOfTW;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.DataLoader;
   import modelOfTW.TeamWarResultModel;
   import modelOfTW.TeamWarTalk;
   import netADT.WarBattleDataADT;
   import netADT.WarSenceBattleListADT;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class TeamWarDataProxy extends Proxy
   {
      
      public static const NAME:String = "TeamWarDataProxy";
      
      private const TAG_MAX_WIN:String = "maxWin";
      
      private const TAG_WAR_DATA:String = "arena";
      
      private const TAG_WAR_INDEX:String = "index";
      
      private const TAG_WAR_RESULT:String = "result";
      
      private const TAG_WAR_TEAM_A:String = "team1";
      
      private const TAG_WAR_TEAM_B:String = "team2";
      
      private const TAG_WAR_LEVEL:String = "level";
      
      private const TAG_WAR_NAME:String = "name";
      
      private const TAG_WAR_TEAM_COUNT:String = "memberCount";
      
      private const TAG_TYPE:String = "type";
      
      private var _dataMap:Object;
      
      private var _battleList:WarSenceBattleListADT;
      
      private var _battleExtraData:TeamWarResultModel;
      
      private var _battleNetADTList:Object;
      
      private var _sourceListAnalyzer:TeamWarBattleLoadSourceAnalyzer;
      
      private var _talk:TeamWarTalk;
      
      private var _dataLoader:DataLoader;
      
      private var _maxWinTime:uint = 3;
      
      private var _maxWinMap:Object;
      
      private var _disposed:Boolean;
      
      public function TeamWarDataProxy()
      {
         super(NAME);
      }
      
      public function getBattleAllConfigLoadList(param1:String) : Array
      {
         var _loc2_:Array = [];
         if(param1 != null && param1 != "")
         {
            return this._sourceListAnalyzer.getConfigList(WarBattleDataADT.BatteStringToObject(param1));
         }
         throw new Error("坑爹呢?空字符串没法解析...BattleRecordPlayProxy->getBattleAllNeedLoadList::bug id : 2012-3-20 10:47:54");
      }
      
      private function getNeedLoadList(param1:Object) : Array
      {
         this._sourceListAnalyzer.reset();
         this._sourceListAnalyzer.data = param1;
         return this._sourceListAnalyzer.needLoadList;
      }
      
      private function loadNeedList(param1:uint, param2:Array, param3:uint) : void
      {
         var id:uint = param1;
         var list:Array = param2;
         var battleSenceid:uint = param3;
         this._dataLoader.load(list,function onComplete():void
         {
            var _loc1_:WarBattleDataADT = null;
            if(!_disposed)
            {
               _loc1_ = new WarBattleDataADT();
               _loc1_.setData(_dataMap[id],battleSenceid,id);
               _loc1_.isTeam1IsAttacker = _battleList.isTeam1IsAttakerSide(id);
               _battleNetADTList[id] = _loc1_;
               sendNotification(NOTIFACATION_NAMES.RESULT_LOAD_SOURCE_TW,id);
            }
         },null,null,0,function onError():void
         {
            if(!_disposed)
            {
               PopUpCenter.alertWin("加载资源失败,点击确认跳过战斗",null,function onClickOk():void
               {
                  this.sendNotification(NOTIFACATION_NAMES.JUMP_TEAM_WAR_ANIMATION);
               },true);
            }
         },10);
      }
      
      public function requestBattleData(param1:uint, param2:uint) : void
      {
         var _loc4_:Array = null;
         var _loc3_:BattleRecordPlayProxy = facade.retrieveProxy(BattleRecordPlayProxy.NAME) as BattleRecordPlayProxy;
         if(_loc3_)
         {
            if(Boolean(_loc3_.dic) && Boolean(_loc3_.dic[param1] != null) && _loc3_.dic[param1] != "")
            {
               this._dataMap[param1] = _loc3_.dic[param1];
               _loc4_ = this.getNeedLoadList(WarBattleDataADT.BatteStringToObject(_loc3_.dic[param1]));
               this.loadNeedList(param1,_loc4_,param2);
               return;
            }
         }
         BabelTimeSocket.getInstance().sendMessage(CS_CONST.GET_BATTLEDATA,new SocketCallback(CallBackNamesOfTW.TW_BATTLE_CALL_BACK,[param1,param2]),param1);
      }
      
      private function handleBattleData(param1:SocketDataEvent) : void
      {
         var loadList:Array;
         var callBackVa:Array = null;
         var event:SocketDataEvent = param1;
         callBackVa = event.callbackParames as Array;
         if(Boolean(callBackVa) && callBackVa.length >= 2)
         {
            this._dataMap[callBackVa[0]] = event.data;
         }
         loadList = this.getBattleAllConfigLoadList(event.data.toString());
         this._dataLoader.load(loadList,function onConfigLoadComplete():void
         {
            var _loc1_:Array = getNeedLoadList(WarBattleDataADT.BatteStringToObject(event.data.toString()));
            loadNeedList(callBackVa[0],_loc1_,callBackVa[1]);
         },null,null,0,this.onError,50);
      }
      
      public function requestBattleListData(param1:uint) : void
      {
         var _loc2_:String = SourceManagerOfTW.instance.battledata.battleString;
         var _loc3_:SocketDataEvent = new SocketDataEvent("fake");
         _loc3_.data = _loc2_;
         _loc3_.error = "ok";
         this.handleBattleListData(_loc3_);
      }
      
      public function indexBattleByid(param1:uint) : WarBattleDataADT
      {
         if(this._battleNetADTList[param1])
         {
            return this._battleNetADTList[param1] as WarBattleDataADT;
         }
         throw new Error("indexBattleByid Error @ TeamWarDataProxy :: line 50, id:" + param1);
      }
      
      public function hasBattleDataByid(param1:uint) : Boolean
      {
         if(this._battleNetADTList[param1])
         {
            return true;
         }
         return false;
      }
      
      private function handleBattleListData(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         this._battleList = new WarSenceBattleListADT();
         this._battleList.setData(param1.data as String);
         this._battleExtraData = new TeamWarResultModel();
         this._maxWinMap = this._battleList.praseObj[this.TAG_MAX_WIN];
         var _loc2_:Object = this._battleList.getIndexData();
         for(_loc3_ in this._maxWinMap)
         {
            if(_loc2_[uint(_loc3_)] != null)
            {
               _loc4_ = _loc2_[uint(_loc3_)] as Array;
               if((Boolean(_loc4_)) && _loc4_.length < this._maxWinMap[uint(_loc3_)])
               {
                  this._maxWinMap[uint(_loc3_)] = _loc4_.length;
               }
            }
         }
         if(Boolean(SourceManagerOfTW.instance.battledata) && Boolean(SourceManagerOfTW.instance.battledata.gainItem))
         {
            this._battleExtraData.setData(SourceManagerOfTW.instance.battledata.gainItem);
         }
         this.sendNotification(NOTIFACATION_NAMES.RESULT_WAR_BATTLE_LIST);
      }
      
      public function isMaxWinTimes(param1:uint, param2:uint = 0) : Boolean
      {
         if(this._maxWinMap)
         {
            if(this._maxWinMap[param1])
            {
               return param2 >= this._maxWinMap[param1];
            }
         }
         return false;
      }
      
      private function onError() : void
      {
         if(!this._disposed && Boolean(Config.clientDebug))
         {
            PopUpCenter.alertWin("加载资源失败,点击确认跳过战斗",null,function onClickOk():void
            {
               this.sendNotification(NOTIFACATION_NAMES.JUMP_TEAM_WAR_ANIMATION);
            },true);
         }
      }
      
      public function get battleList() : WarSenceBattleListADT
      {
         return this._battleList;
      }
      
      public function battleURL() : String
      {
         return null;
      }
      
      public function get battleExtraData() : TeamWarResultModel
      {
         return this._battleExtraData;
      }
      
      public function get talk() : TeamWarTalk
      {
         return this._talk;
      }
      
      public function get maxWinTime() : uint
      {
         return this._maxWinTime;
      }
      
      override public function onRegister() : void
      {
         this._disposed = false;
         this._dataMap = {};
         this._battleNetADTList = {};
         BabelTimeSocket.getInstance().regCallback(CallBackNamesOfTW.TW_BATTLE_CALL_BACK,this.handleBattleData);
         this._sourceListAnalyzer = new TeamWarBattleLoadSourceAnalyzer();
         this._dataLoader = new DataLoader();
         this._talk = new TeamWarTalk();
      }
      
      override public function onRemove() : void
      {
         this._disposed = true;
         BabelTimeSocket.getInstance().removeCallback(CallBackNamesOfTW.TW_BATTLE_CALL_BACK,this.handleBattleData);
         if(this._battleList)
         {
            this._battleList = null;
         }
         if(this._dataLoader)
         {
            this._dataLoader.disposeAllData();
            this._dataLoader = null;
         }
      }
   }
}

