package copy.config
{
   public class CopyConfig
   {
      
      public static var isElite:Boolean;
      
      public static const ELITE_ATTACK_NUM_MAX:int = 5;
      
      public static const ELITE_FAIL_NUM_MAX:int = 3;
      
      public static const ELITE_BY_COIN_GOLD_BASE_NUM:int = 10;
      
      public static const ELITE_BY_COIN_GOLD_STEP_NUM:int = 5;
      
      public static const NORMAL:int = 0;
      
      public static const ELITE:int = 1;
      
      public static const HERO:int = 2;
      
      public static var copyType:int = 0;
      
      public function CopyConfig()
      {
         super();
      }
   }
}

