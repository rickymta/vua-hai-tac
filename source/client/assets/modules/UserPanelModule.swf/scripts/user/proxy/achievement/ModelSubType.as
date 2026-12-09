package user.proxy.achievement
{
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.achievement.AchievementSubType;
   
   public class ModelSubType
   {
      
      private var _finishAchieves:Vector.<ModelAchievementFinish>;
      
      private var _startingAchieves:Vector.<ModelAchievementFinish>;
      
      private var _id:int;
      
      public function ModelSubType(param1:int = -1)
      {
         super();
         this._id = param1;
         this._finishAchieves = new Vector.<ModelAchievementFinish>();
         this._startingAchieves = new Vector.<ModelAchievementFinish>();
      }
      
      public function get finishAchieves() : Vector.<ModelAchievementFinish>
      {
         return this._finishAchieves;
      }
      
      public function set finishAchieves(param1:Vector.<ModelAchievementFinish>) : void
      {
         this._finishAchieves = param1;
      }
      
      public function get startingAchieves() : Vector.<ModelAchievementFinish>
      {
         return this._startingAchieves;
      }
      
      public function set startingAchieves(param1:Vector.<ModelAchievementFinish>) : void
      {
         this._startingAchieves = param1;
      }
      
      public function get noStartAchieveIds() : Array
      {
         var _loc4_:int = 0;
         var _loc1_:Array = new Array();
         _loc1_.splice(0,_loc1_.length);
         var _loc2_:AchievementSubType = AchievementManager.getAchievementSubTypeById(this.id);
         var _loc3_:uint = uint(_loc2_.achievementIds.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = int(_loc2_.achievementIds[_loc5_]);
            if(!this.isAchieveStart(_loc4_))
            {
               _loc1_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function getTotalScore() : int
      {
         var _loc1_:int = 0;
         var _loc2_:ModelAchievementFinish = null;
         for each(_loc2_ in this._finishAchieves)
         {
            if(_loc2_.isGet)
            {
               _loc1_ += AchievementManager.getAchievement(_loc2_.id).score;
            }
         }
         return _loc1_;
      }
      
      private function isAchieveStart(param1:int) : Boolean
      {
         var _loc2_:uint = this._finishAchieves.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._finishAchieves[_loc3_].id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         _loc2_ = this._startingAchieves.length;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._startingAchieves[_loc3_].id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
   }
}

