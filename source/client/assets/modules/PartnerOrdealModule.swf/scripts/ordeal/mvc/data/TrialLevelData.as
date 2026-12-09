package ordeal.mvc.data
{
   public class TrialLevelData
   {
      
      public var berfore_star:int;
      
      public var heros:Array;
      
      public var ispass:int;
      
      public var monsters:Array;
      
      public var rewards:Array;
      
      public var star:int;
      
      private var isReset:Object;
      
      public function TrialLevelData(param1:Object)
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super();
         this.berfore_star = param1.before_star;
         this.isReset = param1.isreset;
         this.heros = [];
         for each(_loc2_ in param1.hero)
         {
            this.heros.push(_loc2_);
         }
         this.ispass = param1.ispass;
         this.monsters = [];
         for each(_loc3_ in param1.monster)
         {
            this.monsters.push(_loc3_);
         }
         this.rewards = [];
         for each(_loc4_ in param1.reward)
         {
            this.rewards.push(_loc4_);
         }
         this.star = param1.star;
      }
      
      public function isHaveReward() : Boolean
      {
         var _loc1_:Boolean = true;
         if(this.ispass == 1)
         {
            if(this.isReset != 1)
            {
               _loc1_ = this.star == this.rewards.length;
            }
            else
            {
               _loc1_ = this.berfore_star == this.rewards.length;
            }
            return _loc1_;
         }
         return _loc1_;
      }
   }
}

