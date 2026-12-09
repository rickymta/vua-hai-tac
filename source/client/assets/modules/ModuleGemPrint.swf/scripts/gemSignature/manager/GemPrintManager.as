package gemSignature.manager
{
   import game.data.MainData;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   
   public class GemPrintManager
   {
      
      public static const SELECT_HERO:String = "SelectHero";
      
      public static const OPEN_BAG_DATA:String = "OPEN_BAG_DATA";
      
      public static const START_PRINT:String = "START_PRINT";
      
      public static const PRINT_COMPLETE_TIPS:String = "PRINT_COMPLETE_TIPS";
      
      public function GemPrintManager()
      {
         super();
      }
      
      public static function getCurPrintMaxLv(param1:Template_Gem) : int
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         if(!param1)
         {
            return 0;
         }
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc3_:Array = param1.imprintLevel.split(",");
         for each(_loc4_ in _loc3_)
         {
            _loc6_ = _loc4_.split("|");
            if(_loc2_ < int(_loc6_[1]))
            {
               return int(_loc6_[0]) - 1;
            }
         }
         _loc5_ = int(_loc3_.length);
         return String(_loc3_[_loc5_ - 1]).split("|")[0];
      }
      
      public static function getPrintMaxLv(param1:Template_Gem) : int
      {
         if(!param1)
         {
            return 0;
         }
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc3_:Array = param1.imprintLevel.split(",");
         var _loc4_:int = int(_loc3_.length);
         if(_loc4_ == 0)
         {
            return 0;
         }
         return String(_loc3_[_loc4_ - 1]).split("|")[0];
      }
      
      public static function getPrintCost(param1:Gem) : int
      {
         var _loc2_:Template_Gem = param1.template as Template_Gem;
         return _loc2_.imprintcost[param1.printLv];
      }
   }
}

