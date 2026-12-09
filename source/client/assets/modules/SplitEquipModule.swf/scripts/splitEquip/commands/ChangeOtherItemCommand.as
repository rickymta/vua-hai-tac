package splitEquip.commands
{
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.DirectUse;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.MountsItem;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import splitEquip.proxy.SplitEquipProxy;
   
   public class ChangeOtherItemCommand extends SimpleCommand
   {
      
      public function ChangeOtherItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SplitEquipProxy = facade.retrieveProxy(SplitEquipProxy.NAME) as SplitEquipProxy;
         var _loc3_:Item = param1.getBody() as Item;
         if(_loc3_ is TreasureItem)
         {
            _loc2_.exchangeTreasureItem(_loc3_.item_id);
         }
         else if(_loc3_ is FashionDress)
         {
            _loc2_.exchangeFashion(_loc3_.item_id);
         }
         else if(_loc3_ is MountsItem || _loc3_ is DirectUse)
         {
            _loc2_.exchangeMountsItem(_loc3_);
         }
         else if(_loc3_ is DevilFruit)
         {
            _loc2_.exchangeDevilFruit(_loc3_);
         }
         else if(_loc3_ is PartnerDress)
         {
            _loc2_.exchangePartnerDress(_loc3_.item_id);
         }
         else
         {
            _loc2_.exchangeItem(_loc3_.item_id);
         }
      }
   }
}

