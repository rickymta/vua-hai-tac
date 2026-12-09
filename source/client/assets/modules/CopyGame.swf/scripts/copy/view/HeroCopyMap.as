package copy.view
{
   import copy.proxy.HeroCopyInfoProxy;
   import game.data.copy.HeroCopyInfo;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class HeroCopyMap extends AbstractCopyMap
   {
      
      public function HeroCopyMap(param1:XML = null)
      {
         super(param1);
      }
      
      override protected function retriveBornList() : Array
      {
         var _loc1_:HeroCopyInfoProxy = Facade.getInstance().retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
         var _loc2_:HeroCopyInfo = _loc1_.copyInfo as HeroCopyInfo;
         return _loc2_.getBornList();
      }
   }
}

