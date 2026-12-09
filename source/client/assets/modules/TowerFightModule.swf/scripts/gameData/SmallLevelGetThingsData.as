package gameData
{
   import mmo.ui.control.slot.SlotTemplete;
   
   public class SmallLevelGetThingsData
   {
      
      public var items:Vector.<SlotTemplete>;
      
      public var belly:uint;
      
      public var exp:uint;
      
      public var rewardEnergyStone:uint;
      
      public var rewardElementStone:uint;
      
      public var rewardDemonKernel:uint;
      
      public function SmallLevelGetThingsData()
      {
         super();
      }
      
      public function add(param1:SmallLevelGetThingsData) : SmallLevelGetThingsData
      {
         var _loc2_:SmallLevelGetThingsData = new SmallLevelGetThingsData();
         _loc2_.belly = this.belly + param1.belly;
         _loc2_.exp = this.exp + param1.exp;
         _loc2_.rewardEnergyStone = this.rewardEnergyStone + param1.rewardEnergyStone;
         _loc2_.rewardElementStone = this.rewardElementStone + param1.rewardElementStone;
         _loc2_.rewardDemonKernel = this.rewardDemonKernel + param1.rewardDemonKernel;
         _loc2_.items = new Vector.<SlotTemplete>();
         if(Boolean(param1.items) && Boolean(param1.items.length))
         {
            _loc2_.items = _loc2_.items.concat(param1.items);
         }
         if(Boolean(this.items) && Boolean(this.items.length))
         {
            _loc2_.items = _loc2_.items.concat(this.items);
         }
         return _loc2_;
      }
   }
}

