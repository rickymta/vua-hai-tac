package game.data.copy
{
   import game.data.BindableData;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import game.ns.hpq_ns;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyChainManager;
   import game.xmlParsers.copy.CopyManager;
   import mx.events.PropertyChangeEvent;
   
   use namespace hpq_ns;
   
   public class CopyData extends BindableData
   {
      
      private var socket:BabelTimeSocket;
      
      public const canEnterCopyIDs:Array = [];
      
      private const _canEnterCorpIDs:Array = [];
      
      private var _currentCopyID:int;
      
      private var _copyInfo:CopyInfo;
      
      private var _copyInfoMap:Object = {};
      
      private var _1067188081currentRpEnemies:Object;
      
      private var _taskOpenList:Array;
      
      public function CopyData()
      {
         super();
         this.socket = BabelTimeSocket.getInstance();
         this.socket.hasCallback(NetConst.SC_COPY_RPENEMY) || this.socket.regCallback(NetConst.SC_COPY_RPENEMY,this.onRpenemy);
      }
      
      public function get currentCopyID() : int
      {
         return this._currentCopyID;
      }
      
      public function set currentCopyID(param1:int) : void
      {
         this._currentCopyID = param1;
      }
      
      private function onRpenemy(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         this.currentRpEnemies = _loc2_;
      }
      
      public function getCanEnterCopyIDs() : Array
      {
         return this.canEnterCopyIDs;
      }
      
      public function getCanEnterCopyChoosers() : Array
      {
         var _loc5_:Copy = null;
         var _loc6_:int = 0;
         var _loc1_:Array = this.getCanEnterCopyIDs();
         var _loc2_:Array = [];
         var _loc3_:int = int(_loc1_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = CopyManager.getCopy(_loc1_[_loc4_]);
            _loc6_ = _loc5_.chooserID;
            if(_loc6_ > 0 && _loc2_.indexOf(_loc6_) == -1)
            {
               _loc2_.push(_loc6_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getLatestCopyChooserID() : int
      {
         var _loc1_:Array = this.getCanEnterCopyChoosers();
         _loc1_.sort(16);
         return _loc1_[_loc1_.length - 1];
      }
      
      public function getCurrentCopyInfo() : CopyInfo
      {
         return this._copyInfoMap[this._currentCopyID];
      }
      
      public function addCopy(param1:int, param2:Object = null) : void
      {
         this.canEnterCopyIDs.push(param1);
         $protoData[param1] = param2.copyInfo;
         if(!param2)
         {
            this._copyInfoMap[param1] = null;
         }
         else if(this._copyInfoMap[param1])
         {
            CopyInfo(this._copyInfoMap[param1]).setProperData(param2);
         }
         else
         {
            this._copyInfoMap[param1] = new CopyInfo(param2);
         }
      }
      
      public function hasNextCopy() : Boolean
      {
         var _loc3_:* = undefined;
         if(!CopyChainManager.hasNext(this._currentCopyID))
         {
            return false;
         }
         var _loc1_:Array = CopyChainManager.getNextCopiesByID(this._currentCopyID);
         var _loc2_:Array = this.getCanEnterCopyIDs();
         for each(_loc3_ in _loc1_)
         {
            if(_loc2_.indexOf(int(_loc3_)) != -1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function hasPrevCopy() : Boolean
      {
         return CopyChainManager.hasPrev(this._currentCopyID);
      }
      
      public function getNextCopies() : Array
      {
         return CopyChainManager.getNextCopiesByID(this._currentCopyID);
      }
      
      public function getPrevCopies() : Array
      {
         return CopyChainManager.getPrevCopiesByID(this._currentCopyID);
      }
      
      override public function get bindalbeProperties() : Array
      {
         return ["currentRpEnemies"];
      }
      
      public function currentCopyIsPassed() : Boolean
      {
         return this.getCurrentCopyInfo().passed;
      }
      
      hpq_ns function pushACopyInTaskOpenList(param1:int) : void
      {
         this._taskOpenList = this._taskOpenList || [];
         if(this._taskOpenList.indexOf(param1) == -1)
         {
            this._taskOpenList.push(param1);
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_COPY_GETALLCOPIESID;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc3_:* = undefined;
         this.canEnterCopyIDs.length = 0;
         var _loc2_:Array = param1 as Array;
         for each(_loc3_ in _loc2_)
         {
            this.canEnterCopyIDs.push(_loc3_);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get currentRpEnemies() : Object
      {
         return this._1067188081currentRpEnemies;
      }
      
      public function set currentRpEnemies(param1:Object) : void
      {
         var _loc2_:Object = this._1067188081currentRpEnemies;
         if(_loc2_ !== param1)
         {
            this._1067188081currentRpEnemies = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currentRpEnemies",_loc2_,param1));
            }
         }
      }
   }
}

