package partnerTrialRank.mvc.proxy
{
   import game.data.MainData;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import partnerTrialRank.mvc.proxy.data.TrialRankVO;
   import partnerTrialRank.mvc.proxy.data.TrialShopVO;
   
   public class DataProxy extends Proxy
   {
      
      public static const NAME:String = "partnerTrialRank.mvc.proxy.DataProxy";
      
      private var _rankList:Vector.<TrialRankVO>;
      
      private var _selfRank:TrialRankVO;
      
      private var _shopValue:uint;
      
      public function DataProxy()
      {
         super(NAME);
         this._rankList = new Vector.<TrialRankVO>();
      }
      
      public function updatePartnerTrialRank(param1:Object) : void
      {
         var _loc4_:int = 0;
         this._rankList.length = 0;
         this._selfRank = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:Array = param1.other;
         if(_loc2_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               this._rankList.push(new TrialRankVO(_loc2_[_loc4_],_loc4_ + 1));
               _loc4_++;
            }
         }
         this._rankList.sort(this.sortRankFun);
         var _loc3_:Object = param1.self;
         if(_loc3_)
         {
            this._selfRank = new TrialRankVO(_loc3_,_loc3_.rank);
            this._selfRank.uid = MainData.getInstance().userData.uid;
            this._selfRank.utid = MainData.getInstance().userData.utid;
         }
      }
      
      private function sortRankFun(param1:TrialRankVO, param2:TrialRankVO) : int
      {
         return param1.rank <= param2.rank ? -1 : 1;
      }
      
      public function get rankList() : Vector.<TrialRankVO>
      {
         return this._rankList;
      }
      
      public function get selfRank() : TrialRankVO
      {
         return this._selfRank;
      }
      
      public function updatePartnerTrialShop(param1:Object) : void
      {
      }
      
      public function getShopItemList() : Vector.<TrialShopVO>
      {
         return new Vector.<TrialShopVO>();
      }
      
      public function get shopValue() : uint
      {
         return this._shopValue;
      }
   }
}

