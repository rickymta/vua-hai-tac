package modelOfTW
{
   public class TeamInWarIndex
   {
      
      private var _indexData:Object;
      
      private var _battleHistory:Object;
      
      public function TeamInWarIndex(param1:Object)
      {
         super();
         this._indexData = param1;
         this._battleHistory = {};
      }
      
      public function addTeamBattleEnd(param1:uint, param2:uint) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         if(this._indexData)
         {
            _loc3_ = this._indexData[param1] as Array;
            if(_loc3_)
            {
               _loc4_ = _loc3_.indexOf(param2);
               if(_loc4_ >= 0)
               {
                  _loc3_.splice(_loc4_,1);
               }
            }
         }
         this._battleHistory[param2] = true;
      }
      
      public function isBattlePlayed(param1:uint) : Boolean
      {
         if(this._battleHistory[param1] == true)
         {
            return true;
         }
         return false;
      }
      
      public function isTeamHasBattle(param1:uint) : Boolean
      {
         var _loc2_:Array = null;
         if(this._indexData)
         {
            _loc2_ = this._indexData[param1] as Array;
            if(_loc2_ == null)
            {
               return false;
            }
            return _loc2_.length > 0;
         }
         return false;
      }
      
      public function getTeamBattleList(param1:uint) : Array
      {
         return this._indexData[param1] as Array;
      }
      
      public function dispose() : void
      {
         this._indexData = null;
      }
   }
}

