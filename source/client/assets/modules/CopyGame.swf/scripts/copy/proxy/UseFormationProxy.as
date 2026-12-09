package copy.proxy
{
   import game.data.MainData;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class UseFormationProxy extends Proxy
   {
      
      public static const NAME:String = "UseFormationProxy";
      
      public function UseFormationProxy()
      {
         super(NAME);
      }
      
      public function curFormationHasHero() : Boolean
      {
         return MainData.getInstance().ownFormationsData.curFormationHasHero();
      }
      
      public function getFormationHeroListByFid(param1:int) : Array
      {
         return MainData.getInstance().ownFormationsData.getFormationDataByID(param1).heroList.slice();
      }
      
      public function isHeroInFormation(param1:int) : Boolean
      {
         var _loc7_:int = 0;
         var _loc2_:int = int(MainData.getInstance().userData.cur_formation);
         var _loc3_:Array = new Array();
         _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList;
         var _loc4_:Array = new Array();
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            if(_loc3_[_loc5_] != 0)
            {
               _loc4_.push(_loc3_[_loc5_]);
            }
            _loc5_++;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_ = int(MainData.getInstance().groupData.indexHeroByid(_loc4_[_loc6_]).htid);
            if(param1 == _loc7_)
            {
               return true;
            }
            _loc6_++;
         }
         return false;
      }
      
      private function removeNull(param1:*) : Boolean
      {
         return param1 != 0;
      }
   }
}

