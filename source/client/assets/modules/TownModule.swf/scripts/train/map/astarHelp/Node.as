package train.map.astarHelp
{
   public class Node
   {
      
      public var x:int;
      
      public var y:int;
      
      public var f:Number;
      
      public var g:Number;
      
      public var h:Number;
      
      public var walkable:Boolean = true;
      
      public var parent:Node;
      
      public var costMultiplier:Number = 1;
      
      public function Node(param1:int, param2:int)
      {
         super();
         this.x = param1;
         this.y = param2;
      }
      
      public function toString() : String
      {
         return this.x + "_" + this.y;
      }
   }
}

