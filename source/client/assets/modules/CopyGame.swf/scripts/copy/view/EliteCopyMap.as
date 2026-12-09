package copy.view
{
   import copy.proxy.EliteCopyInfoProxy;
   import game.data.copy.EliteCopyInfo;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class EliteCopyMap extends AbstractCopyMap
   {
      
      public function EliteCopyMap(param1:XML = null)
      {
         super(param1);
      }
      
      override protected function retriveBornList() : Array
      {
         var _loc1_:EliteCopyInfoProxy = Facade.getInstance().retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
         var _loc2_:EliteCopyInfo = _loc1_.copyInfo as EliteCopyInfo;
         return _loc2_.getBornList();
      }
   }
}

