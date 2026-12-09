package modelOfTW
{
   public class TeamWinScoreTopList
   {
      
      private var list:Vector.<TeamWinScoreModel>;
      
      public function TeamWinScoreTopList()
      {
         super();
         this.list = new Vector.<TeamWinScoreModel>();
      }
      
      public function pushWinner(param1:uint, param2:int, param3:String) : void
      {
         var _loc5_:uint = 0;
         var _loc4_:TeamWinScoreModel = this.indexByid(param1);
         if(_loc4_ != null)
         {
            _loc5_ = _loc4_.winTimes + 1;
            _loc4_.winTimes = _loc5_;
         }
         else
         {
            _loc4_ = new TeamWinScoreModel();
            _loc4_.teamid = param1;
            _loc4_.winTimes = 1;
            _loc4_.teamSide = param2;
            this.list.push(_loc4_);
         }
         _loc4_.teamName = param3;
         this.list.sort(this.sortFunction);
      }
      
      public function getByIndex(param1:uint) : TeamWinScoreModel
      {
         if(param1 <= this.length - 1)
         {
            return this.list[param1];
         }
         return null;
      }
      
      public function hasWinner(param1:uint) : Boolean
      {
         var _loc2_:uint = this.list.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.list[_loc3_].teamid == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function indexByid(param1:uint) : TeamWinScoreModel
      {
         var _loc2_:uint = this.list.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.list[_loc3_].teamid == param1)
            {
               return this.list[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function dispose() : void
      {
         this.list.length = 0;
      }
      
      private function sortFunction(param1:TeamWinScoreModel, param2:TeamWinScoreModel) : int
      {
         if(param1.winTimes > param2.winTimes)
         {
            return -1;
         }
         if(param1.winTimes == param2.winTimes)
         {
            return 0;
         }
         return 1;
      }
      
      public function get length() : uint
      {
         return this.list.length;
      }
   }
}

