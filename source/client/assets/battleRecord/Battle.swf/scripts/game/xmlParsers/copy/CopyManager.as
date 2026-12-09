package game.xmlParsers.copy
{
   import flash.utils.Dictionary;
   
   public class CopyManager
   {
      
      public static var skipMovie:Boolean = true;
      
      public function CopyManager()
      {
         super();
      }
      
      public static function initCopy(param1:XML) : void
      {
         Copy.init(param1);
      }
      
      public static function initArmy(param1:Dictionary) : void
      {
         Army.init(param1);
      }
      
      public static function initTeam(param1:XML) : void
      {
         Monstersquad.init(param1);
      }
      
      public static function initCopyTeam(param1:XML) : void
      {
         CopyTeam.init(param1);
      }
      
      public static function initEliteCopy(param1:XML) : void
      {
         EliteCopy.init(param1);
      }
      
      public static function initHeroCopy(param1:XML) : void
      {
         HeroCopy.init(param1);
      }
      
      public static function isEliteCopy(param1:int) : Boolean
      {
         return param1 > 200000 && param1 < 299999;
      }
      
      public static function isHeroCopy(param1:int) : Boolean
      {
         return param1 > 300000;
      }
      
      public static function getAbstractCopy(param1:int) : AbstractCopy
      {
         if(isHeroCopy(param1))
         {
            return getHeroCopy(param1) as HeroCopy;
         }
         if(isEliteCopy(param1))
         {
            return getEliteCopy(param1) as EliteCopy;
         }
         return getCopy(param1) as Copy;
      }
      
      public static function getCopyArmyIdsByNumLimitType(param1:int) : Array
      {
         return CopyTeam.getCopyArmyIdsByNumLimitType(param1);
      }
      
      public static function getCopyTeamByAttackKeyArmyId(param1:int) : CopyTeam
      {
         return CopyTeam.getCopyTeamByAttackKeyArmyId(param1);
      }
      
      public static function getCopyTeamByAttackKeyArmyIdAndNumLimitType(param1:int, param2:int) : CopyTeam
      {
         return CopyTeam.getCopyTeamByAttackKeyArmyIdAndNumLimitType(param1,param2);
      }
      
      public static function getCopy(param1:int) : Copy
      {
         return Copy.getCopy(param1);
      }
      
      public static function getEliteCopy(param1:int) : EliteCopy
      {
         return EliteCopy.getEliteCopy(param1);
      }
      
      public static function getHeroCopy(param1:int) : HeroCopy
      {
         return HeroCopy.getHeroCopy(param1);
      }
      
      public static function getNormalArmies(param1:int) : Array
      {
         return Copy.getCopy(param1).armies;
      }
      
      public static function getKeyArmyOpenCopyID(param1:int) : int
      {
         return Copy.getKeyArmyOpenCopyID(param1);
      }
      
      public static function isKeyArmy(param1:int) : Boolean
      {
         return Copy.getKeyArmies().indexOf(param1) != -1;
      }
      
      public static function getCopyByArmy(param1:int) : int
      {
         return Army.getArmy(param1).copyID;
      }
      
      public static function getArmy(param1:int) : Army
      {
         return Army.getArmy(param1);
      }
      
      public static function getMonstersquad(param1:int) : Monstersquad
      {
         return Monstersquad.getMonstersquad(param1);
      }
      
      public static function getCopyTeam(param1:int) : CopyTeam
      {
         return CopyTeam.getCopyTeam(param1);
      }
   }
}

