package game.items.framework.items
{
   import game.clientTrace;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.ICardItemInterface;
   import game.items.framework.interfaces.IDemonInterface;
   import game.items.framework.interfaces.IDevilFruitInterface;
   import game.items.framework.interfaces.IDirectUseInterface;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IElementInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.IFishInterface;
   import game.items.framework.interfaces.IFragmentInterface;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.interfaces.IGiftInterface;
   import game.items.framework.interfaces.IMissionInterface;
   import game.items.framework.interfaces.IMountsInterface;
   import game.items.framework.interfaces.IPartnerDress;
   import game.items.framework.interfaces.IPetEggInterface;
   import game.items.framework.interfaces.IRandomPacksInterface;
   import game.items.framework.interfaces.IShipEquipmentInterface;
   import game.items.framework.interfaces.ITimeLimitInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   
   public final class ItemFactory
   {
      
      public function ItemFactory()
      {
         super();
      }
      
      public static function creatItem(param1:Object, param2:Boolean = true, param3:Boolean = true) : game.items.framework.items.Item
      {
         var _loc7_:game.items.framework.items.Item = null;
         if(!param1)
         {
            return null;
         }
         if(param1 is Array && param1.length == 0)
         {
            return null;
         }
         var _loc4_:game.items.framework.items.Item = _creatItem(param1);
         var _loc5_:ItemManager = ItemManager.getInstance();
         var _loc6_:Boolean = _loc5_.itemExist(_loc4_.item_id);
         if(_loc6_)
         {
            clientTrace("重复创建同一id的物品");
         }
         if(param2)
         {
            if(_loc6_)
            {
               _loc7_ = _loc5_.getItemInstanceByID(_loc4_.item_id);
               _loc7_.data = param1;
               _loc5_.regItemInstance(_loc7_,param3);
               return _loc7_;
            }
            _loc5_.regItemInstance(_loc4_,param3);
            return _loc4_;
         }
         return _loc4_;
      }
      
      private static function _creatItem(param1:Object) : game.items.framework.items.Item
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.item_template_id);
         if(_loc2_ is IEquipmentInterface)
         {
            return new Equipment(param1);
         }
         if(_loc2_ is IGemInterface)
         {
            return new Gem(param1);
         }
         if(_loc2_ is IShipEquipmentInterface)
         {
            return new ShipEquipment(param1);
         }
         if(_loc2_ is IGiftInterface)
         {
            return new Gift(param1);
         }
         if(_loc2_ is IDevilFruitInterface)
         {
            return new DevilFruit(param1);
         }
         if(_loc2_ is IDirectUseInterface)
         {
            return new DirectUse(param1);
         }
         if(_loc2_ is IRandomPacksInterface)
         {
            return new RandomPacks(param1);
         }
         if(_loc2_ is IPetEggInterface)
         {
            return new PetEgg(param1);
         }
         if(_loc2_ is IMissionInterface)
         {
            return new Mission(param1);
         }
         if(_loc2_ is IFragmentInterface)
         {
            return new Fragment(param1);
         }
         if(_loc2_ is IFishInterface)
         {
            return new Fish(param1);
         }
         if(_loc2_ is IDressInterface)
         {
            return new FashionDress(param1);
         }
         if(_loc2_ is ITreasureInterface)
         {
            return new TreasureItem(param1);
         }
         if(_loc2_ is ICardItemInterface)
         {
            return new CardItem(param1);
         }
         if(_loc2_ is IMountsInterface)
         {
            return new MountsItem(param1);
         }
         if(_loc2_ is ITimeLimitInterface)
         {
            return new TimeLimitItem(param1);
         }
         if(_loc2_ is IElementInterface)
         {
            return new ElementItem(param1);
         }
         if(_loc2_ is IDemonInterface)
         {
            return new DemonItem(param1);
         }
         if(_loc2_ is IPartnerDress)
         {
            return new PartnerDress(param1);
         }
         return new game.items.framework.items.Item(param1);
      }
   }
}

