package captain.mvc.data
{
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   
   public class MasterAndVassalGroupData
   {
      
      private var _train_num_per_vassal:int;
      
      private var _vassalList:Vector.<VassalData>;
      
      private var _master:VassalData;
      
      private var _allVassalLeftTrainNum:int;
      
      public function MasterAndVassalGroupData()
      {
         super();
         this._vassalList = new Vector.<VassalData>();
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_VASSAL_CHANGEVASSAL,this.updateVassalData);
      }
      
      private function updateVassalData(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:VassalData = null;
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("del"))
         {
            for(_loc3_ in _loc2_.del.vassal)
            {
               _loc5_ = this.getVassaleByID(_loc2_.del.vassal[_loc3_]);
               (_loc5_) && this.removeVassal(_loc5_);
            }
            for(_loc4_ in _loc2_.del.master)
            {
               if(this._master.uid == _loc2_.del.master[_loc4_])
               {
                  this._master = null;
               }
            }
         }
         if(param1.data.hasOwnProperty("add"))
         {
            _loc2_.add.vassal && this.addVassal(_loc2_.add.vassal);
            _loc2_.add.master && (this.master = new VassalData(_loc2_.add.master));
         }
         AppFacade.instance.sendNotification(NoticeConst.FRESH_VASSALINFO,[1]);
      }
      
      public function parseProtoData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         this.clearAllVassle();
         this._allVassalLeftTrainNum = 0;
         this._train_num_per_vassal = param1["train_num_per_vassal"];
         for(_loc2_ in param1["vassal"])
         {
            this.addVassal(param1["vassal"][_loc2_]);
         }
         this.master = new VassalData(param1["master"]);
      }
      
      protected function getRemoteMethod() : String
      {
         return NetConst.CS_SLAVEGROUPDATA;
      }
      
      public function get train_num_per_vassal() : int
      {
         return this._train_num_per_vassal;
      }
      
      public function get vassalList() : Vector.<VassalData>
      {
         return this._vassalList;
      }
      
      public function addVassal(param1:Object) : void
      {
         var _loc2_:VassalData = new VassalData(param1);
         this.allVassalLeftTrainNum += this.train_num_per_vassal - _loc2_.train_num;
         this._vassalList.push(_loc2_);
      }
      
      public function removeVassal(param1:VassalData) : void
      {
         var _loc2_:int = this._vassalList.indexOf(param1);
         if(_loc2_ == -1)
         {
            throw new Error("该下属不存在");
         }
         this.allVassalLeftTrainNum -= this._train_num_per_vassal - param1.train_num;
         this._vassalList.splice(_loc2_,1);
      }
      
      public function getVassaleByID(param1:int) : VassalData
      {
         var _loc2_:int = int(this._vassalList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._vassalList[_loc3_].uid == param1)
            {
               return this._vassalList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get master() : VassalData
      {
         return this._master;
      }
      
      public function set master(param1:VassalData) : void
      {
         this._master = param1;
      }
      
      public function isMaster(param1:int) : Boolean
      {
         return Boolean(this._master && this._master.uid == param1);
      }
      
      public function isVassal(param1:int) : Boolean
      {
         return Boolean(this.getVassaleByID(param1) != null);
      }
      
      public function clearAllVassle() : void
      {
         var _loc1_:VassalData = null;
         while(this._vassalList.length)
         {
            _loc1_ = this._vassalList.pop();
         }
         this.master = null;
         this._allVassalLeftTrainNum = 0;
      }
      
      public function get allVassalLeftTrainNum() : int
      {
         return this._allVassalLeftTrainNum;
      }
      
      public function set allVassalLeftTrainNum(param1:int) : void
      {
         this._allVassalLeftTrainNum = param1;
         MainData.getInstance().exitTipsData.vassalCount = this._allVassalLeftTrainNum;
      }
   }
}

