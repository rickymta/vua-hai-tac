package user.proxy.achievement
{
   import game.xmlParsers.achievement.AchievementManager;
   import game.xmlParsers.achievement.AchievementParentType;
   
   public class ModelParentType
   {
      
      private var _name:String;
      
      private var _id:int;
      
      private var _scoreTotal:int;
      
      public var modelSubTypeMap:Object;
      
      public function ModelParentType(param1:String, param2:int = -1)
      {
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         super();
         this._name = param1;
         this._id = param2;
         this.modelSubTypeMap = new Object();
         var _loc3_:AchievementParentType = AchievementManager.getAchievementParentTypeById(param2);
         var _loc4_:Array = _loc3_.subIds;
         if(_loc4_)
         {
            _loc5_ = _loc4_.length;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               this.modelSubTypeMap[_loc4_[_loc6_].toString()] = new ModelSubType(_loc4_[_loc6_]);
               _loc6_++;
            }
         }
      }
      
      public function get scoreTotal() : int
      {
         return this._scoreTotal;
      }
      
      public function set scoreTotal(param1:int) : void
      {
         this._scoreTotal = param1;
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

