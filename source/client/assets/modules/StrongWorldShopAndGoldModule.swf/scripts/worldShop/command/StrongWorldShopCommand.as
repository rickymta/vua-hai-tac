package worldShop.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import worldShop.proxy.StrongWorldShopProxy;
   
   public class StrongWorldShopCommand extends SimpleCommand
   {
      
      public function StrongWorldShopCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc2_ = param1.getBody();
         var _loc3_:StrongWorldShopProxy = this.facade.retrieveProxy(StrongWorldShopProxy.NAME) as StrongWorldShopProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_STRONG_WORLD_SHOP_GETINGO:
               _loc3_.getStrongShopInfo();
               break;
            case NoticeConst.CS_STRONG_WORLD_SHOP_REFRESH:
               _loc4_ = int(_loc2_.type);
               _loc5_ = int(_loc2_.gold);
               _loc3_.refreshStrongShopInfo(_loc4_,_loc5_);
               break;
            case NoticeConst.CS_STRONG_WORLD_SHOP_BUYITEM:
               _loc6_ = _loc2_.itNum * _loc2_.singleP;
               _loc3_.buyStrongShopItem(_loc2_.itid,_loc2_.itNum,_loc6_);
         }
      }
   }
}

