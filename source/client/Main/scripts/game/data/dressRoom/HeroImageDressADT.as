package game.data.dressRoom
{
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Dress;
   
   public class HeroImageDressADT
   {
      
      public function HeroImageDressADT()
      {
         super();
      }
      
      public static function getImageDressMaterial(param1:int, param2:int) : String
      {
         var _loc8_:Array = null;
         var _loc3_:String = "";
         if(param1 == 0)
         {
            return _loc3_;
         }
         var _loc4_:Template_Dress = ItemManager.getInstance().getItemTemplate(String(param1)) as Template_Dress;
         var _loc5_:Array = _loc4_.canDressHero.split(",");
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = _loc5_[_loc7_].split("|");
            if(param2 == int(_loc8_[0]))
            {
               _loc3_ = _loc8_[1];
               break;
            }
            _loc7_++;
         }
         return _loc3_;
      }
   }
}

