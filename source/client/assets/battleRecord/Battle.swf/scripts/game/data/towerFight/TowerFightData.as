package game.data.towerFight
{
   import game.data.BindableData;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import util.time.TimeManager;
   
   public class TowerFightData extends BindableData
   {
      
      private var _sourceData:Object;
      
      private var _myOder:uint;
      
      private var _topSourceDataList:Vector.<Object>;
      
      private var _hasIni:Boolean;
      
      private var npcSourceDataMap:Object;
      
      private var replayListHistory:Object;
      
      public function TowerFightData()
      {
         super();
         this.npcSourceDataMap = new Object();
         this.replayListHistory = new Object();
      }
      
      public function hasHistory(param1:uint) : Boolean
      {
         return this.replayListHistory[param1] != null;
      }
      
      public function addHistory(param1:uint, param2:Object) : void
      {
         this.replayListHistory[param1] = param2;
      }
      
      public function getHistory(param1:uint) : Object
      {
         return this.replayListHistory[param1];
      }
      
      public function addSmallLevelNPCData(param1:Object, param2:uint) : void
      {
         this.npcSourceDataMap[param2] = param1;
      }
      
      public function getSmallLevelNPCData(param1:uint) : Object
      {
         return this.npcSourceDataMap[param1];
      }
      
      public function isOutTime(param1:Object) : Boolean
      {
         if(TimeManager.getInstance().getDate() - param1.npc_time >= 86400000)
         {
            return true;
         }
         return false;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         this._hasIni = true;
         if(param1.top != null && param1.self != null)
         {
            this._topSourceDataList = new Vector.<Object>();
            _loc2_ = param1.top;
            if(_loc2_)
            {
               _loc3_ = _loc2_.length;
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  this._topSourceDataList.push(_loc2_[_loc4_]);
                  _loc4_++;
               }
            }
            this._myOder = uint(param1.self);
            return;
         }
         if(Config.clientDebug)
         {
            PopUpCenter.alertWin("推进城 排行榜数据错误",null,null,true);
         }
         throw new Error("推进城 排行榜数据错误");
      }
      
      public function get topSourceDataList() : Vector.<Object>
      {
         return this._topSourceDataList;
      }
      
      public function get myOder() : uint
      {
         return this._myOder;
      }
      
      public function get hasIni() : Boolean
      {
         return this._hasIni;
      }
      
      public function refreshData(param1:Object) : void
      {
         if(!this._hasIni)
         {
            this._hasIni = true;
         }
         this._sourceData = param1;
         this.parseProtoData(param1);
      }
      
      public function get sourceData() : Object
      {
         return this._sourceData;
      }
   }
}

