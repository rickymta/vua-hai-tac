package union.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import union.proxy.UnionShopProxy;
   
   public class UnionShopCommand extends SimpleCommand
   {
      
      public function UnionShopCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         _loc2_ = param1.getBody();
         var _loc3_:UnionShopProxy = this.facade.retrieveProxy(UnionShopProxy.NAME) as UnionShopProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_UNION_SHOP_BUY_ITEM:
               _loc3_.buyUnionItem(_loc2_.itid,_loc2_.itNum,_loc2_.itType);
               break;
            case NoticeConst.CS_GET_UNIONSHOPINFO:
               _loc3_.getUnionShopInfo();
               break;
            case NoticeConst.CS_MYSTERY_SHOPINFO:
               _loc3_.getMysteryShopInfo();
               break;
            case NoticeConst.CS_BUILD_UNIONSHOP:
               _loc4_ = _loc2_.dt;
               _loc5_ = int(_loc2_.curLv);
               _loc3_.buildShopBlleyGold(_loc4_.type,_loc4_.num,_loc4_.cost,_loc4_.addNum,_loc5_);
               break;
            case NoticeConst.CS_REFRESH_MYSTERY_SHOP:
               _loc3_.resetMysteryShopInfo();
               break;
            case NoticeConst.CS_BUILD_UNIONSHOP_BYITEM:
               _loc6_ = _loc2_.dt;
               _loc7_ = int(_loc2_.perValue);
               _loc8_ = int(_loc2_.ulevel);
               _loc3_.buildShopByItem(_loc6_,_loc7_,_loc8_);
         }
      }
   }
}

