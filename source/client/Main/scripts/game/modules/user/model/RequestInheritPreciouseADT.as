package game.modules.user.model
{
   public class RequestInheritPreciouseADT
   {
      
      public var from:uint;
      
      public var to:uint;
      
      public var type:uint;
      
      public var inheritExp:Number;
      
      public var itemGid:int;
      
      public var canInheritNum:uint;
      
      public var goldCost:uint;
      
      public function RequestInheritPreciouseADT()
      {
         super();
      }
      
      public function getHeroesList() : Vector.<uint>
      {
         var _loc1_:Vector.<uint> = new Vector.<uint>();
         _loc1_.push(this.from);
         _loc1_.push(this.to);
         return _loc1_;
      }
   }
}

