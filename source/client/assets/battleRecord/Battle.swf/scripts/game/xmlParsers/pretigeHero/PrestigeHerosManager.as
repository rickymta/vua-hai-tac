package game.xmlParsers.pretigeHero
{
   import flash.utils.Dictionary;
   
   public class PrestigeHerosManager
   {
      
      private static var data:Array;
      
      private static var instanceMap:Dictionary;
      
      public function PrestigeHerosManager()
      {
         super();
      }
      
      public static function initXML(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:RecruitHeroData = null;
         data = new Array();
         instanceMap = new Dictionary();
         for each(_loc2_ in param1.children())
         {
            _loc3_ = new RecruitHeroData({
               "htid":_loc2_.@htid,
               "needPretige":_loc2_.@needPrestige,
               "camp":_loc2_.@camp,
               "dialog":_loc2_.@dialog,
               "openLevel":_loc2_.@level
            });
            data.push(_loc3_);
            instanceMap[_loc3_.htid] = _loc3_;
         }
         data = data.sortOn("needPretige",Array.NUMERIC);
      }
      
      public static function getHerosByCamp(param1:int, param2:int) : Array
      {
         var _loc5_:RecruitHeroData = null;
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         for each(_loc5_ in data)
         {
            if(int(_loc5_.camp) == param1)
            {
               if(int(_loc5_.needPretige) <= param2 || _loc4_ < 4)
               {
                  _loc4_++;
                  _loc3_.push(_loc5_);
               }
            }
         }
         return _loc3_;
      }
      
      public static function getHerosByHeroTempID(param1:int) : RecruitHeroData
      {
         return instanceMap[param1];
      }
      
      public static function getHeros() : Array
      {
         return data;
      }
   }
}

