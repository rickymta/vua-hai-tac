package ordeal.mvc.data
{
   public class PertnerInfo
   {
      
      public var star:int;
      
      public var dailyFetch:int;
      
      public var goldReset:int;
      
      public var maxPass:int;
      
      public var passtime:int;
      
      public var resetTimes:int;
      
      public var trialnum:int;
      
      public var trialLevels:Vector.<TrialLevelData>;
      
      public var dailyGoldReset:int;
      
      public function PertnerInfo(param1:Object)
      {
         var _loc3_:Object = null;
         var _loc4_:TrialLevelData = null;
         super();
         this.dailyFetch = param1.dailyfetch;
         this.goldReset = param1.goldreset;
         this.maxPass = param1.maxpass;
         this.passtime = param1.passtime;
         this.resetTimes = param1.resettimes;
         this.star = param1.star;
         this.trialnum = param1.trialnum;
         this.dailyGoldReset = param1.goldfetch;
         this.trialLevels = new Vector.<TrialLevelData>();
         var _loc2_:Object = param1.va_trial_info.checkpoint_info;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new TrialLevelData(_loc3_);
            this.trialLevels.push(_loc4_);
         }
      }
   }
}

