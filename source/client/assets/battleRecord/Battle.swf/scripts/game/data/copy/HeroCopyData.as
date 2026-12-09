package game.data.copy
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class HeroCopyData extends BindableData
   {
      
      public var currentCopyID:int;
      
      private const BASE_RELIFE_GOLD:int = 10;
      
      private const RELIFE_GOLD_STEP:int = 5;
      
      private var _copyInfoMap:Object = {};
      
      public function HeroCopyData()
      {
         super();
      }
      
      public function get buyCoinTimes() : int
      {
         return $protoData.buy_coin_times;
      }
      
      public function set buyCoinTimes(param1:int) : void
      {
         $protoData.buy_coin_times = param1;
      }
      
      public function getBuyCoinGold() : int
      {
         return this.BASE_RELIFE_GOLD + this.RELIFE_GOLD_STEP * this.buyCoinTimes;
      }
      
      public function addCopy(param1:int, param2:Object = null) : void
      {
         if(!param2)
         {
            $protoData[param1] = null;
            return;
         }
         $protoData[param1] = param2.copyInfo;
         if(!param2)
         {
            this._copyInfoMap[param1] = null;
         }
         else if(this._copyInfoMap[param1])
         {
            HeroCopyInfo(this._copyInfoMap[param1]).setProperData(param2);
         }
         else
         {
            this._copyInfoMap[param1] = new HeroCopyInfo(param2);
         }
      }
      
      public function refreshCopyModelData(param1:HeroCopyInfo) : void
      {
         if(!this._copyInfoMap)
         {
            return;
         }
         this._copyInfoMap[param1.copyID] = param1;
      }
      
      public function getCopyInfoByCopyID(param1:int) : HeroCopyInfo
      {
         if(!this._copyInfoMap[param1])
         {
            return null;
         }
         return this._copyInfoMap[param1];
      }
      
      public function copyIsPassed(param1:int) : Boolean
      {
         if(this._copyInfoMap[param1])
         {
            return this._copyInfoMap[param1].isPassed;
         }
         return false;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_HEROCOPY_GETHEROCOPYINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         this.$protoData = param1;
         for(_loc2_ in param1)
         {
            this.addCopy(int(_loc2_),{"copyInfo":param1[_loc2_]});
         }
      }
   }
}

