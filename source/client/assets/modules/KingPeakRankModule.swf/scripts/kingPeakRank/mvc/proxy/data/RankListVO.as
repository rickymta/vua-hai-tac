package kingPeakRank.mvc.proxy.data
{
   public class RankListVO
   {
      
      private var _rank_list:Vector.<RankItemVO>;
      
      private var _total_page:int;
      
      public function RankListVO(param1:Object = null)
      {
         super();
         this._rank_list = new Vector.<RankItemVO>();
         param1 && this.updateData(param1);
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:int = 0;
         this._total_page = int(param1.totalPage);
         var _loc2_:Array = param1.totalRank || param1 as Array;
         this._rank_list.length = 0;
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               this._rank_list.push(new RankItemVO(_loc2_[_loc3_]));
               _loc3_++;
            }
         }
      }
      
      public function get total_page() : int
      {
         return this._total_page;
      }
      
      public function get rank_list() : Vector.<RankItemVO>
      {
         return this._rank_list;
      }
   }
}

